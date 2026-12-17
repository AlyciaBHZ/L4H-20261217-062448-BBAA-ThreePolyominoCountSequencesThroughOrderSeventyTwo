# Fixed, one-sided and free square polyomino counts through order 72

## Original statement

Prove that $((t(n),c(n),f(n)))_{1\le n\le72}$ equals the full list published37. For example, row 12 is $(505861,126759,63600)$ and row 67 uses the corrected fixed count $288146737936083547752609866746184117544$.

## Source or original work

Shirakawa, Kase and Uehara extend all three counts through order 72. The combined list incorporates earlier OEIS entries and the correction by Barequet and Ben-Shachar.

## Definitions and assumptions

Use $n=k+1$ distinct unit square cells of the integer lattice, connected across full edges. Holes are allowed. Count up to translation, up to translation and rotation, or up to all lattice isometries, respectively. Write $t(n),c(n),f(n)$ for these fixed, one-sided and free counts. The 72 triples in the Lean list published37 are in increasing order of $n$ starting at one, in column order fixed, one-sided, free.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Counting Polyominoes

https://raw.githubusercontent.com/edemaine/topp/a60f0f12450cbb508a86c6608fe88c4dc8774553/Problems/P.000037

File SHA-256: 2adc145af6f3aa6d52bb409ae407edd5dd87185fa923755bccac5a376225549a

Problem 37, Partial and Related Results, all three counts through 72

Most recently, Shirakawa, Kase, and Uehara~\cite{sku-cp72-26} extended the
exact counts of fixed, chiral (one-sided), and free polyominoes to $n \le 72$.
