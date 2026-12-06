import unittest,tempfile
from pathlib import Path
from fractions import Fraction as F
import mido
from melodic_grammar import fingerprint,analyze,read_voice
ROOT=Path(__file__).resolve().parents[1]
def notes(ps,starts): return [(F(t),F(t)+F(1,4),p,80) for p,t in zip(ps,starts)]
class GrammarTests(unittest.TestCase):
    def test_transposition(self): self.assertEqual(fingerprint(notes([60,67,65],[0,1,2])),fingerprint(notes([63,70,68],[2,3,4])))
    def test_scaled(self):
        a=notes([60,67,65],[0,1,2]); b=notes([60,67,65],[0,'1/2',1]); self.assertEqual(fingerprint(a,'scaled'),fingerprint(b,'scaled')); self.assertNotEqual(fingerprint(a),fingerprint(b))
    def test_contour_not_exact(self):
        a=notes([60,67,65],[0,1,2]); b=notes([60,64,63],[0,1,2]); self.assertEqual(fingerprint(a,'contour'),fingerprint(b,'contour')); self.assertNotEqual(fingerprint(a),fingerprint(b))
    def test_fixture(self):
        r=analyze(ROOT/'examples/original-191-v3.mid',1,0); self.assertEqual(r['note_count'],49); self.assertEqual(r['pitch_range'],[65,84]); self.assertTrue(r['motif_candidates']['4_joint']); self.assertTrue(r['motif_candidates']['4_scaled'])
    def test_polyphony_rejected(self):
        with self.assertRaisesRegex(ValueError,'Polyphonic'): read_voice(ROOT/'examples/original-191-v3.mid',2,1)
    def test_drum_rejected(self):
        with self.assertRaises(ValueError): read_voice(ROOT/'examples/original-191-v3.mid',1,9)
    def test_no_cross_phrase(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'x.mid'; m=mido.MidiFile(ticks_per_beat=480); t=m.add_track()
            for i,pitch in enumerate([60,62,64,60,62,64]):
                t.append(mido.Message('note_on',note=pitch,velocity=80,time=0 if i==0 else 480)); t.append(mido.Message('note_off',note=pitch,time=120))
            m.save(p); r=analyze(p,0,0,F(1)); self.assertEqual(len(r['phrases']),6); self.assertFalse(r['motif_candidates']['3_joint']); r=analyze(p,0,0,F(2)); self.assertTrue(r['motif_candidates']['3_joint'])
    def test_nonoverlap(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'x.mid'; m=mido.MidiFile(ticks_per_beat=480); t=m.add_track()
            for i in range(4):
                t.append(mido.Message('note_on',note=60,velocity=80,time=0)); t.append(mido.Message('note_off',note=60,time=120))
            m.save(p); r=analyze(p,0,0); self.assertFalse(r['motif_candidates']['3_joint'])
if __name__=='__main__': unittest.main()
