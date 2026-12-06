#!/usr/bin/env python3
"""Original symbolic 16-bar example; not transcribed from a reference."""
import json
from fractions import Fraction as F
from pathlib import Path
import mido
from melodic_grammar import fingerprint,analyze
ROOT=Path(__file__).resolve().parents[1]; PPQ=960
# one bar at a time: onset, pitch, duration, velocity; beats are quarters
A=[('1/2',65,'1/2',76),(1,72,'1/4',83),('5/4',70,'3/4',73),(2,68,1,88)]
def transpose(seq,n): return [(t,p+n,d,v) for t,p,d,v in seq]
def scale_time(seq,s,anchor=F(1,2)):
    return [(anchor+(F(t)-anchor)*s,p,F(d)*s,v) for t,p,d,v in seq]
lines=[A,[(0,67,'3/4',77),(1,68,'1/2',79),(2,72,'3/2',84)],transpose(A,3),[(0,73,1,85),('3/2',72,'1/2',77),(2,70,1,75)],
       scale_time(A,F(1,2)),[(0,65,'1/2',76),('3/4',68,'1/4',74),(1,72,'1/2',85),(2,75,1,90)],transpose(A,7),[(0,76,'1/2',82),('1/2',77,'3/2',93)],
       [(0,68,2,76)],[(1,70,1,73),(2,67,'1/2',69)],A,[(0,72,'3/2',85),(2,73,'1/2',81),('5/2',72,'1/2',73)],
       [(0,77,'1/2',87),('1/2',84,'1/4',93),('3/4',82,'3/4',85),('3/2',80,'3/2',92)],[(0,79,1,82),('3/2',77,'1/2',76),(2,75,1,80)],[(0,72,'1/2',77),('1/2',76,'1/2',86),(1,77,2,91)],[(0,77,2,78)]]
harmony=[(41,[56,60,63]),(37,[56,60,65]),(44,[54,59,63]),(46,[53,56,61]),(41,[56,60,63]),(37,[56,60,65]),(39,[55,58,62]),(36,[58,64,67]),(41,[56,60,63]),(41,[56,60,63]),(41,[56,60,63]),(37,[56,60,65]),(46,[53,56,61]),(44,[55,60,63]),(36,[58,64,67]),(41,[56,60,65])]
m=mido.MidiFile(type=1,ticks_per_beat=PPQ); t=m.add_track('Tempo'); t.append(mido.MetaMessage('set_tempo',tempo=mido.bpm2tempo(191))); t.append(mido.MetaMessage('time_signature',numerator=4,denominator=4))
def write_track(name,ch,bars):
    t=m.add_track(name); ev=[]
    for i,bar in enumerate(bars):
        for onset,p,d,v in bar:
            onset=F(onset); d=F(d); assert 0<=onset<4 and 0<d<=4-onset and 0<=p<=127
            st=(i*4+onset)*PPQ; en=st+d*PPQ; assert st.denominator==en.denominator==1
            ev.extend([(int(st),1,p,v),(int(en),0,p,0)])
    prev=0
    for tick,on,p,v in sorted(ev):
        t.append(mido.Message('note_on' if on else 'note_off',channel=ch,note=p,velocity=v,time=tick-prev)); prev=tick
    t.append(mido.MetaMessage('end_of_track',time=64*PPQ-prev))
write_track('Melody',0,lines); write_track('Inner voices',1,[[(0,p,4,55) for p in ps] for _,ps in harmony]); write_track('Bass',2,[[(0,p,4,70)] for p,_ in harmony]); path=ROOT/'examples/original-191-v3.mid'; m.save(path)
def fp(bar,mode): return fingerprint([(F(t),F(t)+F(d),p,v) for t,p,d,v in lines[bar-1]],mode)
checks={'bar3_transposition':fp(1,'joint')==fp(3,'joint'),'bar5_diminution':fp(1,'scaled')==fp(5,'scaled') and fp(1,'joint')!=fp(5,'joint'),'bar7_transposition':fp(1,'joint')==fp(7,'joint'),'bar11_reprise':fp(1,'joint')==fp(11,'joint'),'bar13_reanchoring':fp(1,'joint')==fp(13,'joint')}
assert all(checks.values()); report=analyze(path,1,0); report['declared_transform_checks']=checks; report['provenance']='original synthetic fixture; not reference artist data'; (ROOT/'examples/original-191-v3-analysis.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
print('Checks:',checks,'notes',report['note_count'])
