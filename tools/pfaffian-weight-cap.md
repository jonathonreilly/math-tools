---
name: Bounding adjunction by a capped weight product
does: Make the numerical search for codimension-three Pfaffian presentations finite.
use_when: A Hilbert numerator bounds a weight product while adjunction fixes the sum.
kind: bound
field: Algebraic geometry
status: proved
checked: Codex checked the cubic expansion and product minimizer by hand, without rerunning the classification.
source: https://arxiv.org/pdf/2612.36518v1 §2.3 pp. 5–8, Lemmas 2.6–2.7 and Proposition 2.8
found: 2026-12-28
---

## Statement

PROVED. For a smooth projective \(n\)-fold, \(n\ge1\), in well-formed codimension-three weighted \(\mathrm{Gr}(2,5)\) format, let \(a_0,\ldots,a_{n+3}\) be the positive integral ambient weights. The skew matrix has entry degrees \(w_i+w_j>0\) for \(i\ne j\), \(1\le i,j\le5\), and Pfaffian degrees \(p_i=q/2-w_i\) with \(q=2\sum_iw_i\). With canonical weight \(\alpha=q-\sum a_i\),
\[
 q\le 6n+11+6\max(\alpha,-1).
\]
In particular for Fano presentations \(q\le6n+5\).

## Why it works

CITED avoidance of the singular ambient locus in this setting gives integral positive hyperplane degree and forces a pure power at each heavy coordinate point. Thus \(2a\le p_i<2q/3\) for \(a>1\), since \(w_i>-q/6\). A weight above \(q/4\) forces the unique negative \(w_i\) and \(p_i=2a\). Two such coordinates would leave only one binary quadratic on a forbidden line. CHECKED the cubic coefficient at \(t=1\) in \(1-\sum t^{p_i}+\sum t^{q-p_i}-t^q\) in powers of \(1-t\) is \(q^3/24-\sum w_i^3/3\), so \(\prod a_i<q^3/24\) since the sum of cubes is positive. A violation forces \(q\ge12\) and \(\sum a_i\ge5q/6+n+2\). Relax to reals with floor one and caps \(q/3,q/4,\ldots\). Moving mass toward a larger unsaturated coordinate decreases the product. The minimizer \(q/3,q/4,q/4,2,1,\ldots,1\) has product exactly \(q^3/24\).

## Limits

Use the avoidance and degree hypotheses before applying the numerical step. A rational degree below one or a presentation with linear cancellations can invalidate the bound.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. No analogue of an integral lower degree is available for transfer weights.
