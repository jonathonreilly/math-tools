---
name: Pinned Gram tests for independent-source models
does: Strengthen moment constraints by allowing a third redraw to choose a square on two other copies.
use_when: A block is conditionally iid but entries within one block can be strongly dependent.
kind: computation-to-proof
field: Causal networks
status: proved
checked: CHECKED by Codex by disintegration and a strict separation example for the moment test
source: https://hexagonmath.org/2612.09570v1 pp. 2–4, Lemmas 2.1 and 3.1, Proposition 3.2
found: 2026-12-28
---

## Statement

**PROVED.** Let \(R\) be measurable with respect to \(\mathcal H\), and \(V_0,V_1,V_2\) conditionally iid on a finite set given \(\mathcal H\). For finite-valued \(R\), each matrix
\[
 M_{r,c}(u,v)=\Pr(R=r,V_0=c,V_1=u,V_2=v)
\]
is positive semidefinite. Thus arbitrary real vector tables \(f_{r,c}\) give nonnegative expectation for \(\langle f_{R,V_0}(V_1),f_{R,V_0}(V_2)\rangle\).

For a triangle of independent sources \(X,Y,Z\) and pair responses \(A(X,Y),B(X,Z),C(Y,Z)\), draw three copies of each source. Freeze the \(X,Y\) copies and all independent coins used for the \(A\) plane \(R\). Take column \(V_j\) to consist of all \(B,C\) responses using the \(j\)-th \(Z\), with fresh private coins per cell.

## Why it works

**CHECKED.** With \(q\) the conditional column law, the matrix averages \(1_{R=r}q(c)qq^\top\). To see strict gain over testing its sum, use three exchangeable bits uniform on even parity strings, \(R\) constant. Every pair is independent, yet pinning the first bit to one gives the off-diagonal matrix with entries \(1/4\) off diagonal, negative on \((1,-1)\).

**PROVED** (score form). For each term take an observable \(S_i\) independent of the tested output \(O_i\) under the proposed mechanism, by using disjoint source draws. Let \(Q_i\) be the target law of that output, with \({\rm TV}(\mathcal L(O_i),Q_i)\le\epsilon\). Use tables \(T_i(S_i,O_i)-\sum_o Q_i(o)T_i(S_i,o)\), absorbing any numerical coefficients and all relabelings in the tables. Put \(B=\sum_i\max_s(\max_o T_i(s,o)-\min_o T_i(s,o))\). By conditioning the mean of the sum is at least \(-B\epsilon\). Add any nonnegative combination of the pinned inner products. If the resulting score is everywhere \(\le-m<0\), then \(B\epsilon\ge m\). In the triangle application \(\epsilon\) can be the distance of the three-output law from the permutation-symmetric target, since marginals only decrease that distance.

## Limits

Exchangeability alone fails. The paper symmetrizes tests on arrays, avoiding any extra shared seed. Its integer optimization and enumeration of 123,744 orbits were not replayed.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Open. Conditional on a boundary, draw three independent interiors. Use the first to choose gauge-invariant features of the other two. Reject if all additional tests are implied by the unpinned ones on the retained moments. The [Wilson redraw test](hidden-slice-redraws.md) also rules out relying on small errors in bounded scores after hiding the shared slice.
- **ARGUED** Exact classical noisy W threshold (2026-12-28) — worked for a one-sided exclusion in the source. More pins need a stronger separating score.
