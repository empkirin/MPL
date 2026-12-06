#!/usr/bin/env python3
"""Role-annotated MIDI texture metrics; key-held events, not audio or style scores."""
import argparse,json,hashlib
from collections import defaultdict,deque
from pathlib import Path
import mido

def read(path):
    m=mido.MidiFile(path); p=m.ticks_per_beat
    if m.type==2 or p<=0: raise ValueError('unsupported timing')
    groups=defaultdict(list); end=0
    for i,tr in enumerate(m.tracks):
        tick=0; active=defaultdict(deque)
        for x in tr:
            tick+=x.time
            if x.type=='time_signature' and (x.numerator,x.denominator)!=(4,4): raise ValueError('only 4/4 supported')
            if x.type=='note_on' and x.velocity:
                k=(x.channel,x.note)
                if active[k]: raise ValueError('ambiguous overlapping same pitch')
                active[k].append((tick,x.velocity))
            elif x.type in ('note_on','note_off'):
                k=(x.channel,x.note)
                if not active[k]: raise ValueError('unmatched note-off')
                s,v=active[k].popleft()
                if tick<=s: raise ValueError('non-positive duration')
                groups[i,x.channel].append((s,tick,x.note,v))
        if any(active.values()): raise ValueError('unmatched note-on')
        end=max(end,tick)
    return p,end,groups

def ratio(a,b): return round(a/b,4) if b else None

def union(intervals):
    out=[]
    for s,e in sorted(intervals):
        if out and s<=out[-1][1]: out[-1]=(out[-1][0],max(e,out[-1][1]))
        else: out.append((s,e))
    return out

def metrics(roles,start,end):
    notes={k:[n for n in v if start<=n[0]<end] for k,v in roles.items()}
    on={k:{n[0] for n in v} for k,v in notes.items()}
    active=union((max(start,s),min(end,e)) for s,e,*_ in roles['lead'] if s<end and e>start)
    leadon=on['lead']; kick=on.get('kick',set()); sub=on.get('sub',set()); ans=on.get('answer',set())
    return {'note_counts':{k:len(v) for k,v in notes.items()},'distinct_onsets':{k:len(v) for k,v in on.items()},'lead_keyheld_coverage':ratio(sum(e-s for s,e in active),end-start),'answer_onsets_in_lead_gaps':ratio(sum(not any(s<=t<e for s,e in active) for t in ans),len(ans)),'motion_onset_coincidence_with_lead':ratio(len(on.get('motion',set())&leadon),len(on.get('motion',set()))),'kick_onset_coincidence_with_sub':ratio(len(kick&sub),len(kick)),'lead_pitch_range':[min(n[2] for n in notes['lead']),max(n[2] for n in notes['lead'])] if notes['lead'] else None}

def analyze(path,config):
    ppq,end,groups=read(path); roles={}; used=set()
    for role,sel in config['roles'].items():
        key=(sel['track'],sel['channel']); pitches=sel.get('pitches');
        if key not in groups: raise ValueError(f'missing MIDI group for {role}: {key}')
        selected=[n for n in groups[key] if pitches is None or n[2] in pitches]
        ids={(key,n) for n in selected}
        if used&ids: raise ValueError('role selectors overlap')
        used|=ids; roles[role]=selected
    if 'lead' not in roles or not roles['lead']: raise ValueError('lead required')
    lead=sorted(roles['lead']);
    if any(a[1]>b[0] for a,b in zip(lead,lead[1:])): raise ValueError('lead must be monophonic')
    sections=[]; prev=1
    for sec in config['sections']:
        a,b=sec['start_bar'],sec['end_bar']
        if a!=prev or b<a or b*4*ppq>end: raise ValueError('sections must be contiguous, within extent')
        sections.append({'name':sec['name'],'start_bar':a,'end_bar':b,**metrics(roles,(a-1)*4*ppq,b*4*ppq)}); prev=b+1
    if not sections or (prev-1)*4*ppq!=end: raise ValueError('sections must cover full bar-aligned MIDI extent')
    return {'source':Path(path).name,'sha256':hashlib.sha256(Path(path).read_bytes()).hexdigest(),'ppq':ppq,'provenance':config.get('provenance','unspecified'),'limitations':['constant 4/4 only','exact-tick coincidence, not groove perception','key-held intervals, not sounding tails or pedal','manual roles; unmatched note events excluded from role counts','no audio, phase or stylistic score'],'unassigned_notes':sum(map(len,groups.values()))-len(used),'overall':metrics(roles,0,end),'sections':sections}

if __name__=='__main__':
    a=argparse.ArgumentParser(); a.add_argument('midi'); a.add_argument('--roles',required=True); a.add_argument('--out',required=True); x=a.parse_args(); Path(x.out).write_text(json.dumps(analyze(x.midi,json.loads(Path(x.roles).read_text())),ensure_ascii=False,indent=2)+'\n')
