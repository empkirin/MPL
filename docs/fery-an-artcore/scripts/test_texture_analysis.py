import unittest,json,copy
from pathlib import Path
from texture_analysis import analyze,read,metrics,union
E=Path(__file__).resolve().parents[1]/'examples'
class TextureTests(unittest.TestCase):
    def setUp(self):
        self.path=E/'original-191-v4.mid'; self.c=json.loads((E/'original-191-v4-roles.json').read_text())
    def test_fixture(self):
        r=analyze(self.path,self.c); self.assertEqual(r['unassigned_notes'],0); self.assertEqual(r['overall']['note_counts']['lead'],49); self.assertEqual(len(r['sections']),4)
    def test_lead_preserved(self): self.assertEqual(read(self.path)[2][1,0],read(E/'original-191-v3.mid')[2][1,0])
    def test_gap_onset_boundary(self):
        r=metrics({'lead':[(0,4,60,80),(8,10,65,80)],'answer':[(4,5,67,80),(8,9,67,80)]},0,12); self.assertEqual(r['answer_onsets_in_lead_gaps'],.5); self.assertEqual(r['lead_keyheld_coverage'],.5)
    def test_carry_in(self): self.assertEqual(metrics({'lead':[(0,10,60,80)]},5,15)['lead_keyheld_coverage'],.5)
    def test_overlap_role_rejected(self):
        self.c['roles']['duplicate']=self.c['roles']['lead']; self.assertRaises(ValueError,analyze,self.path,self.c)
    def test_sections_coverage(self):
        self.c['sections'].pop(); self.assertRaises(ValueError,analyze,self.path,self.c)
    def test_poly_lead_rejected(self):
        self.c['roles']['lead']=self.c['roles'].pop('foundation'); self.assertRaises(ValueError,analyze,self.path,self.c)
    def test_no_events_undefined(self): self.assertIsNone(metrics({'lead':[]},0,4)['answer_onsets_in_lead_gaps'])
    def test_union(self): self.assertEqual(union([(1,4),(2,6),(6,7),(9,10)]),[(1,7),(9,10)])
if __name__=='__main__': unittest.main()
