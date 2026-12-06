"""Validate a Standard MIDI File exported by mplc and print its structure.

Usage: python midi_check.py <file.mid>
"""
import sys


def read_vlq(buf, pos):
    value = 0
    while True:
        b = buf[pos]
        pos += 1
        value = (value << 7) | (b & 0x7F)
        if not (b & 0x80):
            return value, pos


def parse(path):
    buf = open(path, "rb").read()
    assert buf[0:4] == b"MThd", "not a MIDI file"
    hlen = int.from_bytes(buf[4:8], "big")
    fmt = int.from_bytes(buf[8:10], "big")
    ntrks = int.from_bytes(buf[10:12], "big")
    division = int.from_bytes(buf[12:14], "big")
    pos = 8 + hlen
    tracks = []
    while pos < len(buf):
        cid = buf[pos:pos + 4]
        clen = int.from_bytes(buf[pos + 4:pos + 8], "big")
        body = buf[pos + 8:pos + 8 + clen]
        pos += 8 + clen
        if cid != b"MTrk":
            continue
        p = 0
        tick = 0
        running = None
        name = ""
        notes = offs = 0
        vels = []
        pitches = []
        chans = set()
        programs = []
        metas = []
        while p < len(body):
            delta, p = read_vlq(body, p)
            tick += delta
            status = body[p]
            if status < 0x80:
                status = running
            else:
                p += 1
                running = status
            if status == 0xFF:
                mtype = body[p]
                p += 1
                mlen, p = read_vlq(body, p)
                data = body[p:p + mlen]
                p += mlen
                if mtype == 0x03:
                    name = data.decode("latin-1", "replace")
                elif mtype == 0x51:
                    us = int.from_bytes(data, "big")
                    metas.append(("tempo", tick, round(60_000_000 / us, 3)))
                elif mtype == 0x58:
                    metas.append(("timesig", tick, f"{data[0]}/{2 ** data[1]}"))
                elif mtype == 0x59:
                    sf = data[0] - 256 if data[0] > 127 else data[0]
                    metas.append(("keysig", tick, f"{sf},{data[1]}"))
            elif status in (0xF0, 0xF7):
                mlen, p = read_vlq(body, p)
                p += mlen
            else:
                hi = status & 0xF0
                ch = status & 0x0F
                chans.add(ch)
                if hi in (0xC0, 0xD0):
                    if hi == 0xC0:
                        programs.append(body[p])
                    p += 1
                else:
                    d1 = body[p]
                    d2 = body[p + 1]
                    p += 2
                    if hi == 0x90 and d2 > 0:
                        notes += 1
                        vels.append(d2)
                        pitches.append(d1)
                    elif hi == 0x80 or (hi == 0x90 and d2 == 0):
                        offs += 1
        tracks.append({
            "name": name, "notes": notes, "offs": offs, "endTick": tick,
            "low": min(pitches) if pitches else None,
            "high": max(pitches) if pitches else None,
            "programs": sorted(set(programs)), "channels": sorted(chans),
            "velMin": min(vels) if vels else None,
            "velMax": max(vels) if vels else None,
            "metas": metas,
        })
    return fmt, ntrks, division, tracks


def main():
    path = sys.argv[1]
    fmt, ntrks, division, tracks = parse(path)
    print(f"format {fmt}  declared tracks {ntrks}  division {division} "
          f"ticks/quarter")
    total = sum(t["notes"] for t in tracks)
    offs = sum(t["offs"] for t in tracks)
    last = max(t["endTick"] for t in tracks)
    quarters = last / division
    print(f"total note-ons {total}  note-offs {offs}  last tick {last}  = "
          f"{quarters:.3f} quarters = {quarters / 4:.3f} whole notes")
    global_meta = [(m, tk, v) for t in tracks for m, tk, v in t["metas"]
                   if m in ("tempo", "timesig", "keysig")]
    for m, tk, v in sorted(global_meta, key=lambda x: (x[1], x[0])):
        print(f"  {m:8} at tick {tk:6d}  (whole {tk / division / 4:7.3f})  {v}")
    print(f"{'track':22} {'notes':>6} {'offs':>5} {'low':>4} {'high':>5} "
          f"{'ch':>4} {'prog':>6} {'vel':>7} {'endWhole':>9}")
    for i, t in enumerate(tracks):
        print(f"{i:2d} {t['name'][:20]:20} {t['notes']:6d} {t['offs']:5d} "
              f"{str(t['low']):>4} {str(t['high']):>5} "
              f"{','.join(map(str, t['channels'])):>4} "
              f"{','.join(map(str, t['programs'])):>6} "
              f"{str(t['velMin']) + '-' + str(t['velMax']):>7} "
              f"{t['endTick'] / division / 4:9.3f}")


if __name__ == "__main__":
    main()
