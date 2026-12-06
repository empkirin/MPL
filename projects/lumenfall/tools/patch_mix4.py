"""Fourth pass: pull the cluster rolls back so the Build sits under the drop."""
import io
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

P = str(ROOT / "lumenfall.mpl")
s = io.open(P, encoding="utf-8").read()

def rep(old, new):
    global s
    if old not in s:
        raise SystemExit("pattern not found:\n" + old[:160])
    s = s.replace(old, new, 1)

rep("processor ClusterHp = biquad { mode = highpass; frequency = 100 Hz; q = 0.7; };",
    """processor ClusterHp = biquad { mode = highpass; frequency = 100 Hz; q = 0.7; };
processor ClusterTone = biquad { mode = peaking; frequency = 230 Hz; q = 1.1; gain = -2.6 dB; };""")
rep("  insert ClusterHp;\n  insert ClusterLp;", "  insert ClusterHp;\n  insert ClusterTone;\n  insert ClusterLp;")

rep("  repeat(cycle(R8A, [F#3], 74), 2),\n  repeat(cycle(R8A, [F#3], 82), 2),\n  repeat(cycle(R16A, [F#3], 90), 2)",
    "  repeat(cycle(R8A, [F#3], 60), 2),\n  repeat(cycle(R8A, [F#3], 68), 2),\n  repeat(cycle(R16A, [F#3], 76), 2)")
rep("  repeat(cycle(R8A, [G#3], 66), 2),\n  repeat(cycle(R8A, [G#3], 74), 2),\n  repeat(cycle(R16A, [G#3], 82), 2)",
    "  repeat(cycle(R8A, [G#3], 54), 2),\n  repeat(cycle(R8A, [G#3], 62), 2),\n  repeat(cycle(R16A, [G#3], 70), 2)")
rep("  repeat(cycle(R8A, [F#3], 78), 2),\n  repeat(cycle(R16A, [F#3], 88), 2),\n  repeat(cycle(R16A, [F#3], 100), 2),\n  cycle(R8A, [F#3], 112)",
    "  repeat(cycle(R8A, [F#3], 62), 2),\n  repeat(cycle(R16A, [F#3], 72), 2),\n  repeat(cycle(R16A, [F#3], 84), 2),\n  cycle(R8A, [F#3], 96)")
rep("  repeat(cycle(R8A, [G#3], 70), 2),\n  repeat(cycle(R16A, [G#3], 80), 2),\n  repeat(cycle(R16A, [G#3], 94), 2),\n  cycle(R8A, [G#3], 104)",
    "  repeat(cycle(R8A, [G#3], 56), 2),\n  repeat(cycle(R16A, [G#3], 66), 2),\n  repeat(cycle(R16A, [G#3], 80), 2),\n  cycle(R8A, [G#3], 92)")

io.open(P, "w", encoding="utf-8", newline="\n").write(s)
print("patched 4")
