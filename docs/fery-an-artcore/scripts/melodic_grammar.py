#!/usr/bin/env python3
"""Explicit single-voice MIDI analysis; normalized fingerprints, not style classification."""
import argparse, json, hashlib
from collections import Counter, defaultdict, deque
from fractions import Fraction as F
from pathlib import Path
import mido


def read_voice(path, track, channel):
    m=mido.MidiFile(path)
    if m.type==2 or m.ticks_per_beat<=0: raise ValueError('Unsupported asynchronous/SMPTE MIDI')
    if not 0<=track<len(m.tracks) or not 0<=channel<=15 or channel==9: raise ValueError('Select a valid pitched track/channel (not percussion)')
    active=defaultdict(deque); notes=[]; tick=0; warnings=[]
    for msg in m.tracks[track]:
        tick+=msg.time
        if getattr(msg,'channel',None)!=channel: continue
        if msg.type=='control_change' and msg.control in (64,66,69) and msg.value>=64: warnings.append('Pedal present: key-held durations only')
        if msg.type=='note_on' and msg.velocity:
            active[msg.note].append((tick,msg.velocity))
        elif msg.type in ('note_on','note_off'):
            if not active[msg.note]: raise ValueError('Unmatched note-off')
            st,vel=active[msg.note].popleft()
            if tick<=st: raise ValueError('Non-positive note duration')
            notes.append((F(st,m.ticks_per_beat),F(tick,m.ticks_per_beat),msg.note,vel))
    if any(active.values()): raise ValueError('Unmatched note-on')
    notes.sort()
    if not notes: raise ValueError('Empty voice')
    if any(a[1]>b[0] for a,b in zip(notes,notes[1:])): raise ValueError('Polyphonic/overlapping voice; isolate or manually annotate melody first')
    return notes,sorted(set(warnings))


def fingerprint(notes, mode='joint'):
    if len(notes)<2: raise ValueError('Need at least two notes')
    iv=tuple(b[2]-a[2] for a,b in zip(notes,notes[1:])); io=tuple(b[0]-a[0] for a,b in zip(notes,notes[1:]))
    if any(x<=0 for x in io): raise ValueError('Onsets must increase')
    if mode=='pitch': return iv
    if mode=='rhythm': return tuple(str(x) for x in io)
    if mode=='joint': return iv,tuple(str(x) for x in io)
    if mode=='scaled': return iv,tuple(str(x/io[0]) for x in io)
    if mode=='contour': return tuple((x>0)-(x<0) for x in iv)
    raise ValueError('Unknown fingerprint mode')


def analyze(path,track,channel,gap=F(1),max_hits=12):
    if gap<=0: raise ValueError('Gap threshold must be positive')
    notes,warnings=read_voice(path,track,channel)
    phrases=[[notes[0]]]
    for a,b in zip(notes,notes[1:]):
        if b[0]-a[1]>=gap: phrases.append([])
        phrases[-1].append(b)
    intervals=[b[2]-a[2] for phrase in phrases for a,b in zip(phrase,phrase[1:])]
    hits={}
    for size in (3,4,5):
        for mode in ('joint','scaled','pitch','rhythm','contour'):
            groups=defaultdict(list)
            for pi,phrase in enumerate(phrases):
                for i in range(len(phrase)-size+1):
                    window=phrase[i:i+size]; key=fingerprint(window,mode)
                    groups[key].append((pi,i,window[0][0]))
            repeated=[]
            for key,locations in groups.items():
                chosen=[]
                for pi,i,st in locations:
                    if not chosen or pi!=chosen[-1][0] or i>=chosen[-1][1]+size: chosen.append((pi,i,st))
                if len(chosen)>1:
                    repeated.append({'fingerprint':key,'raw_count':len(locations),'nonoverlap_count':len(chosen),'starts_quarters':[str(x[2]) for x in chosen]})
            repeated.sort(key=lambda x:(-x['nonoverlap_count'],-x['raw_count'],str(x['fingerprint'])))
            hits[f'{size}_{mode}']=repeated[:max_hits]
    return {'source':Path(path).name,'sha256':hashlib.sha256(Path(path).read_bytes()).hexdigest(),'track':track,'channel':channel,'time_unit':'quarter note','gap_threshold':str(gap),'phrase_method':'key-held rest >= threshold; heuristic, not annotated musical phrases','warnings':warnings,'note_count':len(notes),'pitch_range':[min(n[2] for n in notes),max(n[2] for n in notes)],'within_phrase_interval_histogram':dict(Counter(map(str,intervals))),'within_phrase_step_ratio':sum(abs(i) in (1,2) for i in intervals)/len(intervals) if intervals else None,'phrases':[{'start':str(p[0][0]),'end':str(p[-1][1]),'note_count':len(p),'peak_starts':[str(n[0]) for n in p if n[2]==max(x[2] for x in p)],'range_semitones':max(n[2] for n in p)-min(n[2] for n in p)} for p in phrases],'motif_candidates':hits,'limitations':['No automatic melody extraction, harmony roles, expressive accent or style attribution.','Fingerprints use onset intervals, not note lengths; repeated patterns are candidates, not semantic motifs.','No windows cross heuristic phrase boundaries; contour and rhythm matches can be coincidental.']}

if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('midi'); p.add_argument('--track',required=True,type=int); p.add_argument('--channel',required=True,type=int); p.add_argument('--gap',default='1',type=F); p.add_argument('--out',required=True); a=p.parse_args()
    Path(a.out).write_text(json.dumps(analyze(a.midi,a.track,a.channel,a.gap),ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
