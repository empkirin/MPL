import tempfile, unittest
from pathlib import Path
import mido
from analyze_midi import analyze
BASE=Path(__file__).resolve().parents[1]
class Tests(unittest.TestCase):
    def test_example(self):
        d=analyze(BASE/'examples/original-191-v2.mid'); self.assertEqual(d['ppq'],960); self.assertEqual(len(d['groups']),3); self.assertEqual(d['issues'],[])
        melody,inner,bass=d['groups']; self.assertEqual(melody['note_count'],36); self.assertTrue(melody['monophonic_key_held']); self.assertFalse(inner['monophonic_key_held']); self.assertEqual(bass['note_count'],8)
    def test_fraction_and_drum(self):
        with tempfile.TemporaryDirectory() as td:
            p=Path(td)/'test.mid'; m=mido.MidiFile(ticks_per_beat=960); t=m.add_track(); t.append(mido.Message('note_on',channel=9,note=36,velocity=100,time=320)); t.append(mido.Message('note_off',channel=9,note=36,time=160)); m.save(p)
            g=analyze(p)['groups'][0]; self.assertEqual(g['onset_fraction_of_quarter'],{'1/3':1}); self.assertEqual(g['duration_histogram'],{'1/6':1}); self.assertNotIn('interval_histogram_semitones',g)
    def test_unmatched(self):
        with tempfile.TemporaryDirectory() as td:
            p=Path(td)/'test.mid'; m=mido.MidiFile(); t=m.add_track(); t.append(mido.Message('note_on',note=60,velocity=80)); m.save(p); self.assertTrue(analyze(p)['issues'])
if __name__=='__main__': unittest.main()
