#!/usr/bin/env python3
"""Analyze symbolic MIDI events; no inferred original voicing or style claim."""
import argparse, json, hashlib
from collections import Counter, defaultdict, deque
from fractions import Fraction as F
from pathlib import Path
import mido

def analyze(path):
    path=Path(path); midi=mido.MidiFile(path)
    if midi.type==2 or midi.ticks_per_beat<=0: raise ValueError('Type 2/SMPTE timing unsupported')
    ppq=midi.ticks_per_beat; groups=defaultdict(list); issues=[]; tempos=[]; meters=[]
    for ti, track in enumerate(midi.tracks):
        tick=0; active=defaultdict(deque)
        for msg in track:
            tick+=msg.time
            if msg.type=='set_tempo': tempos.append((tick,msg.tempo))
            if msg.type=='time_signature': meters.append((tick,msg.numerator,msg.denominator))
            if msg.type=='control_change' and msg.control in (64,66,69) and msg.value>=64:
                issues.append(f'track {ti}: pedal present; durations are key-held, not sounding durations')
            if msg.type=='note_on' and msg.velocity:
                k=(msg.channel,msg.note)
                if active[k]: issues.append(f'track {ti}: overlapping same-pitch note, FIFO pairing')
                active[k].append((tick,msg.velocity))
            elif msg.type in ('note_off','note_on'):
                k=(msg.channel,msg.note)
                if not active[k]: issues.append(f'track {ti}: unmatched note-off {k} at {tick}'); continue
                start,vel=active[k].popleft()
                if tick<=start: issues.append(f'track {ti}: non-positive duration'); continue
                groups[(ti,msg.channel)].append((start,tick,msg.note,vel))
        if any(active.values()): issues.append(f'track {ti}: unmatched note-on; excluded')
    result={'source':path.name,'sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'ppq':ppq,'time_unit':'quarter note','tempo_events':[{'beat':str(F(t,ppq)),'us_per_quarter':v} for t,v in sorted(set(tempos))] or [{'beat':'0','us_per_quarter':500000,'default':True}],'meter_events':[{'beat':str(F(t,ppq)),'numerator':n,'denominator':d} for t,n,d in sorted(set(meters))] or [{'beat':'0','numerator':4,'denominator':4,'default':True}],'issues':sorted(set(issues)),'groups':[]}
    for (ti,ch), notes in sorted(groups.items()):
        notes.sort(); onset_counts=Counter(str(F(n[0]%ppq,ppq)) for n in notes); durations=Counter(str(F(n[1]-n[0],ppq)) for n in notes)
        mono=all(a[1]<=b[0] for a,b in zip(notes,notes[1:])); span=F(max(n[1] for n in notes)-notes[0][0],ppq)
        g={'track':ti,'channel':ch,'drum':ch==9,'note_count':len(notes),'monophonic_key_held':mono,'span_quarters':str(span),'onsets_per_quarter_of_span':round(len(notes)/float(span),5),'onset_fraction_of_quarter':dict(onset_counts),'duration_histogram':dict(durations)}
        if ch!=9: g['pitch_range']=[min(n[2] for n in notes),max(n[2] for n in notes)]
        if mono and ch!=9:
            intervals=[b[2]-a[2] for a,b in zip(notes,notes[1:])]; iois=[str(F(b[0]-a[0],ppq)) for a,b in zip(notes,notes[1:])]
            g['interval_histogram_semitones']=dict(Counter(map(str,intervals))); g['interval_count']=len(intervals)
            g['step_ratio_1_or_2_semitones']=sum(abs(x) in (1,2) for x in intervals)/len(intervals) if intervals else None
            for size,label in ((3,'three'),(4,'four')):
                grams=Counter(tuple(zip(intervals[i:i+size-1],iois[i:i+size-1])) for i in range(len(intervals)-size+2))
                g[f'repeated_{label}_note_fingerprints']=[{'intervals':[x[0] for x in k],'ioi_quarters':[x[1] for x in k],'count':v} for k,v in grams.most_common(10) if v>1]
        else: g['melody_metrics']='not computed: drum or overlapping/polyphonic notes'
        result['groups'].append(g)
    return result

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('midi'); ap.add_argument('--out',required=True); a=ap.parse_args()
    Path(a.out).write_text(json.dumps(analyze(a.midi),ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
