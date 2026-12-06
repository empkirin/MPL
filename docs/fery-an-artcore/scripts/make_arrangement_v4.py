#!/usr/bin/env python3
"""Preserve V3 melody, build original 16-bar role-annotated arrangement."""
from pathlib import Path
from fractions import Fraction as F
import json,mido
from texture_analysis import read,analyze
ROOT=Path(__file__).resolve().parents[1]; E=ROOT/'examples'; P=960
p,end,g=read(E/'original-191-v3.mid'); assert p==P and end==64*P
m=mido.MidiFile(type=1,ticks_per_beat=P); meta=m.add_track('Tempo'); meta.append(mido.MetaMessage('set_tempo',tempo=mido.bpm2tempo(191))); meta.append(mido.MetaMessage('time_signature',numerator=4,denominator=4)); meta.append(mido.MetaMessage('end_of_track',time=end))
lead=g[1,0]; inner=g[2,1]; bass=g[3,2]; tracks={}; config={'provenance':'original arrangement of V3 fixture, not reference corpus','roles':{},'sections':[{'name':n,'start_bar':a,'end_bar':b} for n,a,b in [('A / identity',1,4),('A-prime / motion',5,8),('B / withdrawal',9,12),('A-double-prime / convergence',13,16)]]}
def write(name,ch,program,events):
    tr=m.add_track(name); ti=len(m.tracks)-1
    if ch!=9: tr.append(mido.Message('program_change',channel=ch,program=program,time=0))
    ev=[]
    for s,e,n,v in events:
        assert 0<=s<e<=end and 0<=n<=127 and 1<=v<=127
        ev.extend([(s,1,n,v),(e,0,n,0)])
    prev=0
    for t,on,n,v in sorted(ev):
        tr.append(mido.Message('note_on' if on else 'note_off',channel=ch,note=n,velocity=v,time=t-prev)); prev=t
    tr.append(mido.MetaMessage('end_of_track',time=end-prev)); return {'track':ti,'channel':ch}
def note(bar,t,d,n,v):
    a=(bar*4+F(t))*P; b=a+F(d)*P; assert a.denominator==b.denominator==1 and b<=(bar+1)*4*P
    return int(a),int(b),n,v
config['roles']['lead']=write('Piano - identity',0,0,lead)
# Keep original chord voicings as sustained foundation, with deliberate withdrawal.
foundation=[]; motion=[]; answer=[]; sub=[]; mid=[]; drums=[]; texture=[]; pad=[]
for i in range(16):
    start=i*4*P; stop=start+4*P; ps=sorted(n[2] for n in inner if n[0]==start); root=next(n[2] for n in bass if n[0]==start)
    active=[(s,e) for s,e,*_ in lead if s<stop and e>start];
    def free(t,d):
        s,e,*_=note(i,t,d,60,64); return not any(s<b and a<e for a,b in active)
    # avoid repeating chord blocks under the dense foreground: sustain only a subset.
    for n in (ps if i<4 or 8<=i<12 else ps[:2]): foundation.append(note(i,0,4 if i!=15 else 3,n,48 if i<12 else 52))
    if i in (0,2,8,9,10,11,15):
        # actual response fits between melody notes; no unannotated crossing.
        for t in [F(5,2),F(3),F(7,2)]:
            if free(t,F(1,4)): answer.append(note(i,t,F(1,4),ps[(-1 if t==3 else 1)]+12,59 if t==3 else 54))
    if 4<=i<8 or 12<=i<15:
        pattern=[F(0),F(3,4),F(3,2),F(9,4),F(5,2),F(13,4)]
        for j,t in enumerate(pattern):
            if not any(s==start+t*P for s,e in active): motion.append(note(i,t,F(1,4),ps[j%len(ps)]+(12 if j%3==2 else 0),57+(j%3)*4))
        for t,d in [(F(1,4),F(1,2)),(F(5,4),F(1,2)),(F(11,4),F(1,2)),(F(7,2),F(1,4))]: sub.append(note(i,t,d,root-12,79))
        for t in [F(3,4),F(9,4),F(13,4)]: mid.append(note(i,t,F(1,4),root,69))
        kicks=[0,F(1,2),2,F(3)] if i>=12 else [0,F(3,2),2]
        for t in kicks: drums.append(note(i,t,F(1,8),36,103 if t in (0,2) else 85))
        for t in (1,3): drums.append(note(i,t,F(1,8),38,100))
        for j in range(8): drums.append(note(i,F(j,2),F(1,12),42,56 if j%2 else 72))
        if i in (7,14):
            for t in [F(10,3),F(11,3),F(23,6)]: texture.append(note(i,t,F(1,12),ps[-1]+12,60))
    else:
        sub.append(note(i,0,3 if i==15 else 4,root-12,58))
        if i in (2,3,11,15): drums.append(note(i,0,F(1,8),36,76))
    if i in (0,3,8,11,12,15): pad.append(note(i,0,3 if i==15 else 4,ps[-1]+12,39))
for role,name,ch,pr,events in [('foundation','Piano - inner voicing',1,0,foundation),('answer','Strings - response',2,48,answer),('motion','Piano - broken voicing',3,0,motion),('sub','Sub proxy',4,38,sub),('midbass','Midbass proxy',5,39,mid),('disruption','Glitch trigger proxy',6,10,texture),('atmosphere','Pad proxy',7,89,pad)]: config['roles'][role]=write(name,ch,pr,events)
sel=write('Drum kit GM',9,0,drums)
for role,n in [('kick',36),('snare',38),('hat',42)]: config['roles'][role]={**sel,'pitches':[n]}
path=E/'original-191-v4.mid'; m.save(path); (E/'original-191-v4-roles.json').write_text(json.dumps(config,indent=2)+'\n'); r=analyze(path,config); assert r['unassigned_notes']==0 and read(path)[2][1,0]==lead; r['checks']={'v3_lead_events_unchanged':True,'role_coverage_complete':True}; (E/'original-191-v4-analysis.json').write_text(json.dumps(r,indent=2)+'\n'); print(json.dumps(r['overall'],indent=2)); print([(s['name'],sum(s['note_counts'].values())) for s in r['sections']])
