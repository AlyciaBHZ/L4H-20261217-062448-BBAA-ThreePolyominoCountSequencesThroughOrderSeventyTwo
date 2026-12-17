# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fixed, one-sided and free square polyomino counts through order 72

## Original statement

    Prove that $((t(n),c(n),f(n)))_{1\le n\le72}$ equals the full list published37. For example, row 12 is $(505861,126759,63600)$ and row 67 uses the corrected fixed count $288146737936083547752609866746184117544$.

## Source or original work

    Shirakawa, Kase and Uehara extend all three counts through order 72. The combined list incorporates earlier OEIS entries and the correction by Barequet and Ben-Shachar.

## Definitions and assumptions

    Use $n=k+1$ distinct unit square cells of the integer lattice, connected across full edges. Holes are allowed. Count up to translation, up to translation and rotation, or up to all lattice isometries, respectively. Write $t(n),c(n),f(n)$ for these fixed, one-sided and free counts. The 72 triples in the Lean list published37 are in increasing order of $n$ starting at one, in column order fixed, one-sided, free.
