import io, re, sys
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

path = str(ROOT / "faultline.mpl")
src = io.open(path, encoding="utf-8").read()

repl = [
    ("track Kick   { asset = KickSample;    role = percussion; gain = -2 dB;",
     "track Kick   { asset = KickSample;    role = percussion; gain = -3 dB;"),
    ("track Lead   { asset = LeadInst;   role = melodic; gain = -6 dB;",
     "track Lead   { asset = LeadInst;   role = melodic; gain = -5 dB;"),
    ("track Lead2  { asset = DoubleInst; role = melodic; gain = -10 dB;",
     "track Lead2  { asset = DoubleInst; role = melodic; gain = -9 dB;"),
    ("track Colour { asset = ColourInst; role = bass;     gain = -9 dB;",
     "track Colour { asset = ColourInst; role = bass;     gain = -8 dB;"),
    ("track Arp    { asset = ArpInst;    role = melodic; gain = -14 dB;",
     "track Arp    { asset = ArpInst;    role = melodic; gain = -12 dB;"),
    ("track Pad    { asset = PadInst;    role = harmony; gain = -13 dB;",
     "track Pad    { asset = PadInst;    role = harmony; gain = -12 dB;"),
    ("track Choir  { asset = ChoirInst;  role = harmony; gain = -12 dB;",
     "track Choir  { asset = ChoirInst;  role = harmony; gain = -10 dB;"),
    ("track Bell   { asset = BellInst;   role = melodic; gain = -14 dB;",
     "track Bell   { asset = BellInst;   role = melodic; gain = -12 dB;"),
    ("track Strings{ asset = StringInst; role = harmony; gain = -12 dB;",
     "track Strings{ asset = StringInst; role = harmony; gain = -10 dB;"),
    ("track Cello  { asset = CelloInst;  role = harmony; gain = -13 dB;",
     "track Cello  { asset = CelloInst;  role = harmony; gain = -12 dB;"),
    ("track Drone  { asset = PadInst;    role = texture; gain = -18 dB;",
     "track Drone  { asset = PadInst;    role = texture; gain = -14 dB;"),
    ("track Piano  { asset = PianoInst;  role = melodic; gain = -9 dB;",
     "track Piano  { asset = PianoInst;  role = melodic; gain = -8 dB;"),
    ("track Felt   { asset = FeltInst;   role = harmony; gain = -13 dB;",
     "track Felt   { asset = FeltInst;   role = harmony; gain = -11 dB;"),
    ("track Stab   { asset = StabInst;   role = harmony; gain = -16 dB;",
     "track Stab   { asset = StabInst;   role = harmony; gain = -13 dB;"),
    ("track Sub    { asset = SubInst;    role = bass; gain = -4 dB;",
     "track Sub    { asset = SubInst;    role = bass; gain = -7 dB;"),
    ("track Growl  { asset = GrowlInst;  role = bass; gain = -9 dB;",
     "track Growl  { asset = GrowlInst;  role = bass; gain = -8 dB;"),
    ("track Snare  { asset = SnareSample;   role = percussion; gain = -5 dB;",
     "track Snare  { asset = SnareSample;   role = percussion; gain = -4 dB;"),
    ("track Clap   { asset = ClapSample;    role = percussion; gain = -12 dB;",
     "track Clap   { asset = ClapSample;    role = percussion; gain = -10 dB;"),
    ("track Hats   { asset = HatSample;     role = percussion; gain = -16 dB;",
     "track Hats   { asset = HatSample;     role = percussion; gain = -12 dB;"),
    ("track Open   { asset = OpenHatSample; role = percussion; gain = -19 dB;",
     "track Open   { asset = OpenHatSample; role = percussion; gain = -15 dB;"),
    ("track Ride   { asset = RideSample;    role = percussion; gain = -18 dB;",
     "track Ride   { asset = RideSample;    role = percussion; gain = -15 dB;"),
    ("processor MasterTone = biquad { mode = highshelf; frequency = 8200 Hz; q = 0.7; gain = -1.0 dB; };",
     "processor MasterTone = biquad { mode = highshelf; frequency = 8500 Hz; q = 0.7; gain = 1.0 dB; };"),
    ("processor MasterWarm = biquad { mode = lowshelf; frequency = 190 Hz; q = 0.7; gain = 1.2 dB; };",
     "processor MasterWarm = biquad { mode = lowshelf; frequency = 190 Hz; q = 0.7; gain = 0.6 dB; };"),
    ("processor MasterGlue = compressor { threshold = -18 dB; ratio = 3.0; attack = 14 ms; release = 160 ms; makeup = 5 dB; };",
     "processor MasterGlue = compressor { threshold = -24 dB; ratio = 3.2; attack = 12 ms; release = 180 ms; makeup = 9 dB; };"),
    ("processor MasterLimit= limiter { ceiling = -1.0 dB; attack = 4 ms; release = 90 ms; };",
     "processor MasterLimit= limiter { ceiling = -1.5 dB; attack = 4 ms; release = 90 ms; };"),
    ("  gain = 1.5 dB;", "  gain = 0.0 dB;"),
    ('  clip Felt   "I Felt"  at 4 bars { play ThemeQ; }',
     '  clip Sub    "I Sub"   at 4 bars { play Sub4; }\n  clip Felt   "I Felt"  at 4 bars { play ThemeQ; }'),
]

errors = []
for old, new in repl:
    n = src.count(old)
    if n != 1:
        errors.append((n, old[:70]))
        continue
    src = src.replace(old, new)

if errors:
    print("FAILED replacements:")
    for n, o in errors:
        print(" count=%d %s" % (n, o))
    sys.exit(1)

io.open(path, "w", encoding="utf-8", newline="\n").write(src)
print("ok, %d replacements" % len(repl))
