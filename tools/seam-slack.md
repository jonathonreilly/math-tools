---
name: Charging joint endpoint slack on a cycle
does: Lower-bound a fractional top-gap sum from endpoint margins even when neither side separately has spare room.
use_when: Hidden positions can move unused length between two adjacent gaps.
kind: bound
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex the shared-slack inequality and the threshold-set envelope.
source: https://arxiv.org/abs/2612.40001 §4 Theorem 3, §6 Proposition 5 and §9.1 Theorem 10
found: 2026-12-26
---

## Statement

PROVED. For a cyclic list of gaps \(g\), suppose distinct designated gaps have lengths \(b_i+R_i+L_{i+1}\), with \(L_i\ge l_i,\ R_i\ge r_i,\ L_i+R_i\ge c_i\), all margins nonnegative. Let \(T_q\) sum the largest \(q\) entries using a fractional last entry, \(0\le q\le m\) for \(m\) designated gaps. Put \(a_i=b_i+r_i+l_{i+1}\), \(d_i=(c_i-l_i-r_i)_+\). Then
\[
 T_q(g)\ge\max_{0\le y_i\le1,\ \sum y_i=q}
 \left[\sum_i a_i y_i+\sum_i d_i\min(y_{i-1},y_i)\right].
\]
The maximum equals the upper concave envelope at \(q\) of the best binary values at integer quotas.

## Why it works

CHECKED. Assign weight zero elsewhere. Surplus at block \(i\) may all move to the cheaper incident edge, so credit it at the lesser weight. Integrating the binary selections \(y_i\ge t\) over \(0<t\le1\) recovers both objective and quota. Jensen gives the envelope upper bound. Interpolating the two bracketing optimal binary selections gives the reverse by concavity. For a fixed price per edge the binary problem is nearest-neighbor dynamic programming with the first bit held fixed until closure.

## Limits

This is a lower certificate and need not be attained by real positions. For a converse certificate with known occupied anchors spaced \(s_i\) and possibly missing points, \(T_q(g)\le qh+\sum(s_i-h)_+\) for \(h>0\), since splitting decreases positive excess. Certifying emptiness of each spacing above \(h\) makes the excess exact. The quota must still lie between the counts strictly above and at least \(h\) for equality.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Untested for allocating a known combined error **lower** bound across adjacent scales. Reject for the upper-bound side of the Wilson estimate unless there is a compensating negative term. The sign is crucial.
