from pathlib import Path
from fractions import Fraction as F
import mido
P=Path(__file__).resolve().parents[1]/'examples'; PPQ=960
m=mido.MidiFile(type=1,ticks_per_beat=PPQ)
t=m.add_track('Tempo'); t.append(mido.MetaMessage('set_tempo',tempo=mido.bpm2tempo(191))); t.append(mido.MetaMessage('time_signature',numerator=4,denominator=4))
def track(name,ch,notes,program=0):
    t=m.add_track(name); t.append(mido.Message('program_change',channel=ch,program=program)); ev=[]
    for bar,b,p,d,v in notes:
        st=(F((bar-1)*4)+F(b))*PPQ; en=st+F(d)*PPQ
        assert st.denominator==en.denominator==1 and F(b)+F(d)<=4
        ev.extend([(int(st),1,p,v),(int(en),0,p,0)])
    last=0
    for tick,on,p,v in sorted(ev):
        t.append(mido.Message('note_on' if on else 'note_off',channel=ch,note=p,velocity=v,time=tick-last)); last=tick
# Original first four bars from v0.1; then a static zone and a chromatic approach.
lines=[[(0,72,'3/4',86),('3/4',79,'1/4',75),(1,80,'3/2',91),(3,77,'1/2',77),('7/2',79,'1/2',72)],[(0,77,'3/4',83),('3/4',84,'1/4',75),(1,85,'3/2',94),(3,80,'1/2',78),('7/2',77,'1/2',69)],[(0,73,'3/2',79),('7/4',77,'1/4',75),(2,80,'1/2',87),('5/2',84,'1/2',81),(3,82,'3/4',84)],[(0,79,'3/4',82),('3/4',85,'1/4',76),(1,84,1,92),('5/2',82,'1/2',79),(3,76,'3/4',84)],[(0,77,'3/2',91),(2,72,'3/4',80),('11/4',79,'1/4',73),(3,80,1,85)],[(0,84,'3/4',86),('3/4',79,'1/4',74),(1,77,'3/2',86),(3,75,'1/2',71)],[(0,80,1,85),('3/2',77,'1/2',77),(2,79,'3/4',82),('11/4',76,'1/4',76),(3,80,'3/4',86)],[(0,77,2,90),(2,72,1,73),(3,77,1,70)]]
track('Original melody',0,[(i,*x) for i,bar in enumerate(lines,1) for x in bar])
harmony=[(41,[56,60,67]),(37,[56,60,65]),(46,[56,61,65]),(36,[58,61,64,67]),(41,[56,60,67]),(41,[56,60,67]),(40,[56,60]),(41,[56,60,65])]
track('Piano inner voices',1,[(i,0,p,4,56) for i,(_,ps) in enumerate(harmony,1) for p in ps]); track('Bass foundation',2,[(i,0,p,4,72) for i,(p,_) in enumerate(harmony,1)])
m.save(P/'original-191-v2.mid')
