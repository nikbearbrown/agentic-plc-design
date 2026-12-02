"""Straight-line analog scaling: raw counts -> engineering units. Arithmetic only; reads no device."""
from __future__ import annotations

import argparse


def scale(raw: float, raw_lo: float, raw_hi: float, eng_lo: float, eng_hi: float) -> float:
    if raw_hi == raw_lo:
        raise ValueError("raw range must have two different ends")
    return eng_lo + (raw - raw_lo) * (eng_hi - eng_lo) / (raw_hi - raw_lo)


def unscale(eng: float, raw_lo: float, raw_hi: float, eng_lo: float, eng_hi: float) -> float:
    return scale(eng, eng_lo, eng_hi, raw_lo, raw_hi)


def main(argv=None):
    p = argparse.ArgumentParser(prog="apd.py scale", description=__doc__)
    p.add_argument("value", type=float, help="raw counts (or engineering units with --reverse)")
    p.add_argument("--raw", nargs=2, type=float, required=True, metavar=("AT_4MA", "AT_20MA"),
                   help="raw counts at the bottom and top of the signal; read these from YOUR card's manual")
    p.add_argument("--eng", nargs=2, type=float, required=True, metavar=("LOW", "HIGH"),
                   help="engineering units at the bottom and top, e.g. 0 15 for a 0-15 ft transducer")
    p.add_argument("--reverse", action="store_true", help="engineering units in, raw counts out")
    a = p.parse_args(argv)
    if a.reverse:
        print(f"{a.value:g} units -> {unscale(a.value, *a.raw, *a.eng):.1f} raw counts")
        return 0
    out = scale(a.value, *a.raw, *a.eng)
    print(f"{a.value:g} raw counts -> {out:.3f} units")
    lo, hi = sorted(a.raw)
    if not lo <= a.value <= hi:
        print("OUT OF RANGE: the signal is outside 4-20 mA. That usually means a wiring or transmitter "
              "fault, not a real level. What the station does next is a human decision.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
