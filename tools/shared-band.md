---
name: Shared-modulus discounts in an ordered grid sweep
does: Convert density and predecessor chords into a conditional asymptotic lower bound for sets without collinear triples.
use_when: Assignment of sites to correlated filters can be optimized separately from their order.
kind: construction
field: Extremal combinatorics
status: conditional
checked: CHECKED by Codex the compensation, pair independence and competing small-coefficient exponents only.
source: https://github.com/agolkjaoi/no-three-in-line-lean/blob/d3dd4bab2ef3312d440315794048153f1ee39f7b/docs/research-notes/shared-157802/README.md and https://github.com/agolkjaoi/no-three-in-line-lean/blob/d3dd4bab2ef3312d440315794048153f1ee39f7b/docs/research-notes/shared-157802/FILTER_LEMMA_JA.md §§1–9, https://github.com/agolkjaoi/no-three-in-line-lean/blob/d3dd4bab2ef3312d440315794048153f1ee39f7b/docs/research-notes/shared-157802/PROOF.md §§1–4
found: 2026-12-26
---

## Statement

ARGUED conditional on the filtering estimates and CITED compensated sweep. On the unit square use a bounded nonnegative piecewise constant density \(f\) on a finite polygonal subdivision, zero off it. Assign finitely many roles and a total order with each role and each of its predecessor regions a uniformly bounded union of polygons of bounded complexity, with boundary ties fixed. For example use nonconstant affine clocks on triangles, lexicographic ties and separate stages. For role \(i\) choose group \(C_i\) and fixed \(0<w_i\le a_{C_i}\), \(e_i=w_i+a_{C_i}<1\). For pivot \(p\) of role \(v\), let \(J_i(u)\) integrate \(f(p+tu)\,dt\) over the full line restricted to earlier sites of role \(i\) in the continuum order. With \(d=\min(w_i,w_j)\) set
\[
 \lambda_{vij}=
 \begin{cases}
 \max(d/2,\min(w_v,d)) & C_i=C_j=C_v,\\
 d/2 & C_i=C_j\ne C_v,\\
 \max(d/3,\min(w_v,d)/2)& C_i\ne C_j.
 \end{cases}
\]
Require uniform strict slack in both tests. All primitive integer directions \(D\) and all offsets have \(\int f(p+tD)\,dt<2\). At every positive-density pivot require
\[
 e_v+\frac{3}{\pi^2}\int_0^1\sum_{u=(1,\pm s),(s,\pm1)}
 \sum_{i,j}(1-\lambda_{vij})J_i(u)J_j(u)\,ds<1.
\]
The proposed conclusion for the maximum \(F(n)\) on the \(n\times n\) grid is \(\liminf F(n)/n\ge\int f\).

## Why it works

Use independent primes \(p_c\asymp n^{a_c}\) from disjoint intervals, independent uniform anisotropic binary quadratic forms modulo them, and common uniform affine phase \(U+z\cdot V\) and independent \(\Theta\) modulo the product of primes. Keep a site of group \(c\) within \(n^{-w_i}\) modulo \(p_c\) of \(Q_c(z)+c\Theta+c^2/(2(q+1)^3+1)\), with \(q\) groups. Multiply its weight by \(p_c n^{w_i}/2\). CHECKED. Two distinct affine rows have rank two, hence map the torus onto the two phases. Conditional on primes, forms and offset this gives pair independence and restores the mean. For different predecessor groups §7 offers two exceptional-event estimates \(O(J^3 n^{-d})\) and \(O(J^2(n^{-d}+n^{-w_v}))\). Setting \(J=\lfloor n^{\lambda-\xi}\rfloor\) makes the better bound vanish for small fixed \(\xi>0\). The order changes the chords without changing these widths.

## Limits

Pair independence does not control collinear triples. Four-site pruning, restoration of the large-coefficient average, sweep theorem and the 15-million-leaf verification were not independently checked. The failed original order shows why mass and line loads alone cannot certify the result.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No evident Wilson application.
- No-three-in-line (2026-12-26) · Conditional. Check the largest risk over both sides of clock boundaries first. The revised clock changes only two vertex values.
