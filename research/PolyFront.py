"""Count fixed polyominoes by distinct sets of unprocessed neighbors.

The stop decision is made only on an occupied transition. A state represents
continuations selecting at least one more cell.
"""
from collections import defaultdict
from sys import argv


def advance(masks, occupied, new, dedup=True):
    joined = new
    missed = []
    for s in masks:
        if occupied and s & 1:
            joined |= s
        elif s >> 1:
            missed.append(s >> 1)
        else:
            return None, False
    stop = occupied and not missed
    if occupied:
        if not (joined >> 1):
            return None, stop
        missed.append(joined >> 1)
    return tuple(sorted(set(missed) if dedup else missed)), stop


def count(limit, dedup=True):
    if not 1 <= limit:
        raise ValueError("positive order required")
    counts = [0]*(limit+1)
    visits = 0
    for w in range(1, (limit+1)//2+1):
        height = limit+1-w
        bits = w*height+1
        keep = (1 << (bits*(limit+1)))-1
        dp = {((), 0): 1}
        for row in range(height):
            for col in range(w):
                nxt = defaultdict(int)
                visits += len(dp)
                add = (1 if col == 0 else 0) | (2 if col == w-1 else 0)
                new = (2 if col < w-1 else 0) | ((1 << w) if row < height-1 else 0)
                for (masks, flags), poly in dp.items():
                    skipped, _ = advance(masks, False, 0, dedup)
                    if skipped is not None and (skipped or col < w-1):
                        nxt[skipped, flags] += poly
                    selected, final = advance(masks, True, new, dedup)
                    grown = (poly << bits) & keep
                    if final and flags | add == 3 and row+1 >= w:
                        t = grown
                        while t:
                            i = (t & -t).bit_length()-1
                            k = i//bits
                            c = (t >> (k*bits)) & ((1 << bits)-1)
                            counts[k] += c*(1 if row+1 == w else 2)
                            t -= c << (k*bits)
                    if selected is not None and grown:
                        nxt[selected, flags | add] += grown
                dp = nxt
    return counts[1:], visits


if __name__ == "__main__":
    # Two components sharing their only remaining neighbor are still
    # disconnected until that cell is selected.
    for masks in ((1,), (1, 1)):
        assert advance(masks, False, 0) == (None, False)
        assert advance(masks, True, 0) == (None, True)
    orders, states = count(int(argv[1]), "--multiset" not in argv)
    print("states", states)
    for n, total in enumerate(orders, 1):
        print(n, total)
