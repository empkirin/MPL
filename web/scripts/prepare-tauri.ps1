$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$repo = Split-Path -Parent $root
$resources = Join-Path $root 'src-tauri\resources'
$bin = Join-Path $resources 'bin'
$stdlib = Join-Path $resources 'stdlib'
$examples = Join-Path $resources 'examples'

# The compiler is bundled into the installer, so it must run on a machine that has
# no Visual C++ redistributable and no debug runtime. Prefer an explicit MPLC_BIN,
# then the Release build. A Debug binary links MSVCP140D / ucrtbased and fails for
# users; refuse it rather than shipping an installer that cannot compile anything.
$compiler = $env:MPLC_BIN
if (-not $compiler) {
    $compiler = Join-Path $repo 'build\Release\mplc.exe'
}
if (-not (Test-Path $compiler)) {
    throw 'Build mplc first: cmake --build build --config Release --target mplc (or set MPLC_BIN)'
}
if ($compiler -match '\\[Dd]ebug\\') {
    throw "Refusing to bundle a Debug compiler ($compiler): it links the debug CRT and will not run on user machines. Build the Release target or set MPLC_BIN."
}

# Guard against a Release binary that still links the debug CRT (for example a
# stale artifact). Only checks dependencies; skipped when the toolchain is not on
# PATH (dumpbin lives under VCToolsInstallDir in a developer environment).
$vctools = $env:VCToolsInstallDir
if ($vctools) {
    $dumpbin = Join-Path $vctools 'bin\Hostx64\x64\dumpbin.exe'
    if (Test-Path $dumpbin) {
        $deps = & $dumpbin /dependents $compiler 2>$null
        if ($deps -match '(?i)(msvcp\d+d|vcruntime\d+d|ucrtbased)\.dll') {
            throw "Refusing to bundle ${compiler}: it depends on the debug CRT ($($Matches[0]))."
        }
    }
}

New-Item -ItemType Directory -Force -Path $bin, $stdlib, $examples | Out-Null
Remove-Item (Join-Path $bin '*') -Force -ErrorAction SilentlyContinue
Remove-Item (Join-Path $stdlib '*') -Force -ErrorAction SilentlyContinue
Remove-Item (Join-Path $examples '*') -Force -ErrorAction SilentlyContinue

Copy-Item $compiler (Join-Path $bin 'mplc.exe') -Force
Copy-Item (Join-Path $repo 'stdlib\*.mpl') $stdlib -Force
Copy-Item (Join-Path $repo 'examples\*.mpl') $examples -Force

Write-Output "prepared Tauri resources:"
Write-Output "  $bin\mplc.exe  (from $compiler)"
Write-Output "  $stdlib ($((Get-ChildItem $stdlib -Filter *.mpl).Count) modules)"
Write-Output "  $examples ($((Get-ChildItem $examples -Filter *.mpl).Count) examples)"
