import unittest,json,copy
from pathlib import Path
from narrative_analysis import report
from texture_analysis import read
E=Path(__file__).resolve().parents[1]/'examples'; M=E/'original-191-v5.mid'; T=E/'original-191-v3.mid'; PLAN=json.loads((E/'original-191-v5-plan.json').read_text())
class NarrativeTests(unittest.TestCase):
    def test_all_gates(self): self.assertTrue(all(report(M,PLAN,T)['checks'].values()))
    def test_exact_v3_theme_preserved(self):
        p,_,g=read(M); _,_,t=read(T); a=32*p; b=96*p
        self.assertEqual(sorted((s-a,e-a,n,v) for s,e,n,v in g[1,0] if a<=s<b),sorted(t[1,0]))
    def test_invalid_axis(self):
        c=copy.deepcopy(PLAN); c['sections'][0]['target']['identity']=1.2
        with self.assertRaises(ValueError):report(M,c,T)
    def test_invalid_extent(self):
        c=copy.deepcopy(PLAN);c['bars']=95
        with self.assertRaises(ValueError):report(M,c,T)
    def test_duplicate_id(self):
        c=copy.deepcopy(PLAN);c['sections'][1]['id']=c['sections'][0]['id']
        with self.assertRaises(ValueError):report(M,c,T)
    def test_withdrawal_has_no_kernel(self):self.assertEqual(report(M,PLAN,T)['sections'][3]['exact_kernel_start_bars'],[])
    def test_quartal_voicings(self):
        for b in PLAN['bar_recipes'][40:48]:self.assertEqual([y-x for x,y in zip(b['voicing_midi'],b['voicing_midi'][1:])],[5,5,5])
