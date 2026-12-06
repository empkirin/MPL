#!/usr/bin/env python3
"""Original 96-bar structural fixture; no artist score content. 4/4 only."""
from pathlib import Path
from fractions import Fraction as F
import json, mido
from texture_analysis import read, analyze
E=Path(__file__).resolve().parents[1]/'examples'; P=960; B=4*P; END=96*B
p,_,g=read(E/'original-191-v3.mid'); assert p==P
src=[[ (s-i*B,e-i*B,n,v) for s,e,n,v in g[1,0] if i*B<=s<(i+1)*B] for i in range(16)]
voicings=[sorted(n for s,e,n,v in g[2,1] if s==i*B) for i in range(16)]
roots=[next(n for s,e,n,v in g[3,2] if s==i*B) for i in range(16)]
# Each cell: four source bars, chromatic shift (whole musical cell), melody operation, rhythmic state.
CELLS=[([0,8,0,9],0,'fragment','withdraw'),([4,1,10,3],0,'fragment','stable'),
([0,1,2,3],0,'full','stable'),([4,5,6,7],0,'full','stable'),([8,9,10,11],0,'full','withdraw'),([12,13,14,15],0,'full','moving'),
([0,5,4,7],0,'shift','moving'),([2,3,6,7],0,'full','fracture'),([4,4,5,7],0,'fragment','fracture'),([12,13,14,15],0,'fragment','fracture'),
([8,9,8,10],0,'sparse','withdraw'),([8,9,10,11],0,'fragment','withdraw'),
([0,1,2,3],2,'full','stable'),([4,5,6,7],2,'full','moving'),([8,10,4,11],2,'shift','moving'),([12,13,14,15],2,'full','moving'),
([0,1,2,3],0,'full','moving'),([4,5,6,7],0,'full','fracture'),([8,9,10,11],0,'full','stable'),([0,5,6,7],0,'shift','moving'),([12,13,6,7],0,'full','fracture'),([12,13,14,15],0,'full','stable'),
([0,8,9,10],0,'fragment','withdraw'),([8,9,14,15],0,'sparse','withdraw')]
# ordered scenes, six independent intended axes: identity,tension,density,roughness,stability,space.
SPECS=[('S1','残影',1,8,[.25,.3,.2,.1,.8,.8],'fragment appears before explanation'),('S2','辨认',9,24,[.9,.45,.45,.15,.85,.5],'complete V3 theme'),('S3','折裂',25,40,[.4,.85,.85,.9,.35,.4],'shift / fragmentation / drum interruption'),('S4','失重',41,48,[.2,.7,.15,.25,.4,.9],'quartal suspension and withdrawal'),('S5','重组',49,64,[.8,.65,.65,.45,.65,.6],'whole cells up 2 semitones'),('S6','汇合',65,88,[1,.9,.85,.65,.8,.65],'return to F center; convergence and release'),('S7','余像',89,96,[.35,.25,.1,.1,.9,.9],'fragment, cadence, silence')]
roles={k:[] for k in ('lead','foundation','answer','motion','sub','midbass','disruption','atmosphere','drums')}; bars=[]
def add(role,i,t,d,n,v):
    t=F(t)*P+i*B; d=F(d)*P
    assert t.denominator==d.denominator==1 and i*B<=t<t+d<=(i+1)*B and 0<=n<=127 and 1<=v<=127
    roles[role].append((int(t),int(t+d),n,v))
for i in range(96):
    cell,shift,op,groove=CELLS[i//4]; j=cell[i%4]; root=roots[j]+shift; ps=[n+shift for n in voicings[j]]; melody=src[j][:]
    if op=='fragment': melody=melody[:2]
    if op=='sparse': melody=melody[:1]
    if op=='shift': melody=[(s+P//4,e+P//4,n,v) for s,e,n,v in melody if e+P//4<=B]
    if 40<=i<48:
        root=41; ps=[53,58,63,68] if i<44 else [55,60,65,70] # fourths, F pedal
        if i in (41,45,47): melody=[]
    if i==95: root=41; ps=[56,60,65]; melody=[(0,2*P,65,70)]
    for s,e,n,v in melody: add('lead',i,F(s,P),F(e-s,P),n+shift,v)
    active=[(s,e) for s,e,n,v in melody]
    def free(t,d): return not any(s<F(t+d)*P and F(t)*P<e for s,e in active)
    dense=groove in ('moving','fracture'); dur=3 if i in (39,47,95) else 4
    for n in ps if not dense else ps[:2]: add('foundation',i,0,dur,n,49 if dense else 45)
    if i%4 in (1,3) and i!=95:
        for t in [F(5,2),F(3),F(7,2)]:
            if free(t,F(1,4)): add('answer',i,t,F(1,4),ps[-1]+12,54)
    if dense:
        for k,t in enumerate([0,F(3,4),F(3,2),F(9,4),F(13,4)]):
            if not any(s==t*P for s,e in active): add('motion',i,t,F(1,4),ps[k%len(ps)]+(12 if k==3 else 0),61 if k==0 else 53)
        for t in [F(1,4),F(5,4),F(11,4),F(7,2)]: add('sub',i,t,F(1,4) if t==F(7,2) else F(1,2),root-12,76)
        for t in [F(3,4),F(9,4),F(13,4)]: add('midbass',i,t,F(1,4),root,65)
    elif i!=95: add('sub',i,0,dur,root-12,54)
    if groove!='withdraw':
        kicks=[0,2] if groove=='stable' else [0,F(3,2),2] if groove=='moving' else [0,F(7,4),2,F(15,4)]
        snares=[1,3] if groove!='fracture' else [1,F(11,4),F(13,4)]
        hats=[F(k,2) for k in range(8)] if groove!='fracture' else [F(k,4) for k in (2,3,6,7,12,13,14,15)]
        for t in kicks: add('drums',i,t,F(1,8),36,99 if t in (0,2) else 84)
        for t in snares: add('drums',i,t,F(1,8),38,91)
        for t in hats: add('drums',i,t,F(1,12),42,65 if t%1==0 else 51)
    elif i%4==3 and i not in (47,95): add('drums',i,0,F(1,8),36,70)
    if groove=='fracture' and i%4 in (1,3):
        for t in [F(10,3),F(11,3),F(23,6)]: add('disruption',i,t,F(1,12),ps[-1]+12,55)
    if i%4 in (0,3) and not dense: add('atmosphere',i,0,dur,ps[-1]+12,37)
    if i in (64,80,84) and dense: add('atmosphere',i,0,4,ps[-1]+12,47)
    bars.append({'bar':i+1,'source_bar':j+1,'transpose':shift,'operation':op if i!=95 else 'new cadence','groove':groove,'bass_midi':root,'voicing_midi':ps,'quartal_override':40<=i<48})
m=mido.MidiFile(type=1,ticks_per_beat=P); meta=m.add_track('Tempo / scenes'); meta.append(mido.MetaMessage('set_tempo',tempo=mido.bpm2tempo(191))); meta.append(mido.MetaMessage('time_signature',numerator=4,denominator=4)); prev=0
for sid,name,a,b,axes,why in SPECS:
    tick=(a-1)*B; meta.append(mido.MetaMessage('marker',text=sid,time=tick-prev)); prev=tick
meta.append(mido.MetaMessage('end_of_track',time=END-prev)); selectors={}
for ch,(role,program) in enumerate(zip(roles,[0,0,48,0,38,39,10,89,0])):
    ch=9 if role=='drums' else ch; tr=m.add_track(role); ti=len(m.tracks)-1; prev=0
    if ch!=9: tr.append(mido.Message('program_change',channel=ch,program=program))
    ev=[]
    for s,e,n,v in roles[role]: ev += [(s,1,n,v),(e,0,n,0)]
    for t,on,n,v in sorted(ev): tr.append(mido.Message('note_on' if on else 'note_off',channel=ch,note=n,velocity=v,time=t-prev)); prev=t
    tr.append(mido.MetaMessage('end_of_track',time=END-prev))
    if role=='drums':
        for k,n in [('kick',36),('snare',38),('hat',42)]: selectors[k]={'track':ti,'channel':ch,'pitches':[n]}
    else: selectors[role]={'track':ti,'channel':ch}
plan={'provenance':'original structural fixture based on V3; planned axes not measurements','axis_names':['identity','tension','density','roughness','stability','space'],'bpm':191,'meter':[4,4],'bars':96,'roles':selectors,'sections':[{'id':sid,'name':name,'start_bar':a,'end_bar':b,'target':dict(zip(['identity','tension','density','roughness','stability','space'],axes)),'intent':why} for sid,name,a,b,axes,why in SPECS],'bar_recipes':bars}
plan['premise']='一段记忆被反复折射，失去完整性后以改变的上下文重获身份。'
plan['contradiction']='主题身份 vs 节奏及和声环境的破裂'
plan['irreversible_change']='完整主题被切断，在低音踏板与四度和声中失去原先的和声语境'
plan['final_state']='F中心恢复，但只留下片段和单音终止'
plan['alternatives']=[{'type':'linear-with-return','chosen':True,'reason':'明确展示动机从完整到破碎再回归的可验证变化'},{'type':'cyclic-open','chosen':False,'reason':'开放循环可保留悬念，但不适合本轮验证明确的终止与密度回落'}]
transitions=[('S1','S2','原始音程核','片段扩为完整四音主题','bar 9 完整动机'),('S2','S3','音程与和声细胞','起音错位与打击增加','bar 25 延后四分之一拍'),('S3','S4','F中心与钢琴音源','打击/运动层抽离，四度和声','bar 41 F踏板与四度堆叠'),('S4','S5','原始音程指纹','恢复主题并整体上移全音','bar 49 G区域的移调主题'),('S5','S6','核心音程与相对节奏','回到F区域并恢复运动','bar 65 F区域主题'),('S6','S7','F中心与主题片段','减法编曲','bar 89 主题片段，bar 96 F终止')]
plan['transitions']=[dict(zip(['from','to','invariant','change','cue'],t)) for t in transitions]
path=E/'original-191-v5.mid'; m.save(path); (E/'original-191-v5-plan.json').write_text(json.dumps(plan,ensure_ascii=False,indent=2)+'\n'); print(path)
