#!/usr/bin/env python3
"""Check a role-annotated, 4/4 narrative plan against actual MIDI events. No style or emotion scoring."""
import argparse,json,mido
from pathlib import Path
from fractions import Fraction as F
from texture_analysis import analyze,read
from collections import Counter
AXES=('identity','tension','density','roughness','stability','space')
def fingerprint(notes):
    return tuple((b[2]-a[2],b[0]-a[0]) for a,b in zip(notes,notes[1:]))
def report(path,plan,theme):
    p,end,groups=read(path); pp,_,tg=read(theme)
    if p!=pp: raise ValueError('theme and composition must use same PPQ')
    if plan['meter']!=[4,4] or end!=plan['bars']*4*p: raise ValueError('extent or meter mismatch')
    if len(plan['sections'])!=7: raise ValueError('seven-scene fixture required')
    tempos=[x.tempo for tr in mido.MidiFile(path).tracks for x in tr if x.type=='set_tempo']
    if tempos!=[mido.bpm2tempo(plan['bpm'])]: raise ValueError('constant tempo mismatch')
    if [s['id'] for s in plan['sections']]!=list(dict.fromkeys(s['id'] for s in plan['sections'])): raise ValueError('duplicate scene IDs')
    for s in plan['sections']:
        if set(s['target'])!=set(AXES) or not all(isinstance(v,(float,int)) and not isinstance(v,bool) and 0<=v<=1 for v in s['target'].values()): raise ValueError('invalid target axes')
    r=analyze(path,plan); sel=plan['roles']['lead']; lead=sorted(groups[sel['track'],sel['channel']]); kernel=sorted(n for n in tg[1,0] if n[0]<4*p); fp=fingerprint(kernel)
    if len(kernel)!=4: raise ValueError('expected four-note fixture kernel')
    def scaled(f):
        return tuple((n,F(t,f[0][1])) for n,t in f)
    for s,raw in zip(plan['sections'],r['sections']):
        a=(s['start_bar']-1)*4*p; b=s['end_bar']*4*p; notes=[n for n in lead if a<=n[0]<b]; hits=[]; compressed=[]
        for i in range(len(notes)-3):
            seq=notes[i:i+4]; f=fingerprint(seq)
            if f==fp: hits.append(1+seq[0][0]//(4*p))
            elif f[0][1]>0 and scaled(f)==scaled(fp): compressed.append(1+seq[0][0]//(4*p))
        n=sum(raw['note_counts'].values()); raw.update({'id':s['id'],'target':s['target'],'events_per_bar':round(n/(s['end_bar']-s['start_bar']+1),3),'total_events':n,'exact_kernel_start_bars':hits,'scaled_only_kernel_start_bars':compressed,'note':'targets are authored, counts are symbolic measurements; matches may overlap'})
    r['logical_duration_seconds']=end/p*60/plan['bpm']; r['checks']={'complete_role_assignment':r['unassigned_notes']==0,'scene_extent_exact':True,'kernel_returns_after_withdrawal':bool(r['sections'][4]['exact_kernel_start_bars'] and r['sections'][5]['exact_kernel_start_bars']),'withdrawal_reduces_density':r['sections'][3]['events_per_bar']<r['sections'][2]['events_per_bar'],'coda_reduces_density':r['sections'][-1]['events_per_bar']<r['sections'][-2]['events_per_bar']}
    return r
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('midi');a.add_argument('--plan',required=True);a.add_argument('--theme',required=True);a.add_argument('--out',required=True);x=a.parse_args(); r=report(x.midi,json.loads(Path(x.plan).read_text()),x.theme); Path(x.out).write_text(json.dumps(r,ensure_ascii=False,indent=2)+'\n'); print([(s['id'],s['total_events'],s['events_per_bar'],s['exact_kernel_start_bars'],s['scaled_only_kernel_start_bars']) for s in r['sections']]); print(r['checks'])
