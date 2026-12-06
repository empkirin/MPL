import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent

d = json.load(open(str(ROOT / "build" / "analysis" / "analysis.json")))
print("integrated", d["integratedLufs"], "tp", d["truePeakDbtp"],
      "peak", d["samplePeakDbfs"], "crest", d["crestDb"], "rms", d["rmsDbfs"])
for s in d["sections"]:
    b = s["bands"]
    print("%-8s %6.1f-%6.1f LUFS %6.2f crest %5.2f sub %.3f low %.3f "
          "lowmid %.3f mid %.3f hi %.3f top %.4f SM %.2f" % (
              s["name"], s["startSeconds"], s["endSeconds"], s["lufs"],
              s["crestDb"], b["sub"], b["low"], b["lowmid"], b["mid"],
              b["himid"], b["high"], s["sideToMid"]))
