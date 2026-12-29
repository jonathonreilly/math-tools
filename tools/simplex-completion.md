---
name: Completing a two-row certificate with simplex directions
does: Converts pairwise upper bounds with row-dependent slack into a trace bound with an explicit negative square.
use_when: A positive slack product spoils Gram summation and the number of rows is fixed.
kind: bound
field: Matrix inequalities and quantum optics
status: proved
checked: Codex derived the general simplex formula and verified the four-row diagonal cancellation by hand.
source: https://doi.org/10.5281/zenodo.25646943 §3, Theorem 6, p. 6 for four rows. General form derived here.
found: 2026-12-26
---

## Statement

PROVED for four rows with \(c=3\) in the source. CHECKED generalization. For \(m\ge2\), symmetric real \(A,B\) with \(A_{ii}=c>0,\ B_{ii}=0\), take real Hilbert vectors \(K_i\) of squared norm at most \(c\). Put \(d_i=\sqrt{c-\|K_i\|^2}\). Suppose for \(i\ne j\)
\[
 B_{ij}\le A_{ij}-\langle K_i,K_j\rangle+d_i d_j/(m-1).
\]
Then for nonnegative weights \(x_i\),
\[
 x^T Bx\le x^T Ax-\|\sum x_iK_i\|^2
 -\frac{m\sum(x_i d_i)^2-(\sum x_i d_i)^2}{m-1}.
\]

## Why it works

CHECKED. Append \(d_i e_i\) to \(K_i\), where \(e_i\) are the normalized projections of the coordinate axes off the constant vector. The diagonal completes to \(c\) and off-diagonal scalar products change by exactly \(-d_id_j/(m-1)\). Sum, including the now exact diagonal. In the paper \(A_{ij}=1+2|u_i^*u_j|^2\) for unit rows. Thus \(x^TAx=(\operatorname{tr}T)^2+2\operatorname{tr}(T^2)\) for \(T=\sum x_i u_i u_i^*\).

## Limits

The pair certificate remains a real obligation. I did not replay the optical interval cover. The coefficient \(1/(m-1)\) is sharp for common unit directions with all pair products equally negative, by squaring their sum.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. On a bounded-valence block try using the unused diagonal of a reflected Gram bound to absorb positive cross terms before summing. If the number of rows grows with the representation cutoff, the available payment shrinks. Check whether four fixed orientations already violate the pair inequality.
- Bell generation with more vacuum modes (2026-12-26) — ARGUED, open. A four-row certificate cannot simply be repeated with more rows since the admissible slack decreases.
