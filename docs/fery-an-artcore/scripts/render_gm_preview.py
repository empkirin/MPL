#!/usr/bin/env python3
"""Optional offline Linux FluidSynth GM preview; no commercial sound design."""
import ctypes as C,ctypes.util,wave,argparse,json
from pathlib import Path
from fractions import Fraction
import mido,numpy as np

def render(mid,sf,out):
    lib=C.CDLL(ctypes.util.find_library('fluidsynth') or 'libfluidsynth.so.3'); ptr=C.c_void_p; ci=C.c_int
    def bind(name,ret,args):
        fn=getattr(lib,name); fn.restype=ret; fn.argtypes=args; return fn
    settings=bind('new_fluid_settings',ptr,[])(); synth=None; sr=44100
    try:
        setnum=bind('fluid_settings_setnum',ci,[ptr,C.c_char_p,C.c_double]); setnum(settings,b'synth.sample-rate',sr); setnum(settings,b'synth.gain',.4)
        synth=bind('new_fluid_synth',ptr,[ptr])(settings)
        if not synth: raise RuntimeError('synth failed')
        if bind('fluid_synth_sfload',ci,[ptr,C.c_char_p,ci])(synth,str(sf).encode(),1)<0: raise RuntimeError('soundfont failed')
        on=bind('fluid_synth_noteon',ci,[ptr,ci,ci,ci]); off=bind('fluid_synth_noteoff',ci,[ptr,ci,ci]); prog=bind('fluid_synth_program_change',ci,[ptr,ci,ci]); write=bind('fluid_synth_write_s16',ci,[ptr,ci,ptr,ci,ci,ptr,ci,ci]); chunks=[]; at=0; seconds=Fraction(0); tempo=500000; m=mido.MidiFile(mid)
        def emit(frames):
            if frames<=0:return
            a=np.empty((frames,2),dtype=np.int16); p=a.ctypes.data_as(ptr); assert write(synth,frames,p,0,2,p,1,2)==0; chunks.append(a)
        for msg in mido.merge_tracks(m.tracks):
            seconds+=Fraction(msg.time*tempo,m.ticks_per_beat*1000000); nxt=round(seconds*sr); emit(nxt-at); at=nxt
            if msg.type=='set_tempo':tempo=msg.tempo
            elif msg.type=='program_change':prog(synth,msg.channel,msg.program)
            elif msg.type=='note_on' and msg.velocity:on(synth,msg.channel,msg.note,msg.velocity)
            elif msg.type in ('note_off','note_on'):off(synth,msg.channel,msg.note)
        emit(2*sr); a=np.concatenate(chunks); peak=int(np.abs(a.astype(np.int32)).max()); clipped=int(np.sum((a==32767)|(a==-32768)))
        with wave.open(str(out),'wb') as f:f.setnchannels(2); f.setsampwidth(2); f.setframerate(sr); f.writeframes(a.astype('<i2').tobytes())
        return {'sample_rate':sr,'frames':len(a),'duration_seconds':len(a)/sr,'pcm_peak':peak,'full_scale_samples':clipped,'soundfont':Path(sf).name,'note':'GM audition proxy, no actual resampling or sidechain, no subjective listening verification'}
    finally:
        if synth:bind('delete_fluid_synth',None,[ptr])(synth)
        bind('delete_fluid_settings',None,[ptr])(settings)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('midi');p.add_argument('--sf2',required=True);p.add_argument('--out',required=True);a=p.parse_args(); print(json.dumps(render(a.midi,a.sf2,a.out),indent=2))
