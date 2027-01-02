---
name: Certifying amortized bounds on an unbounded credit parameter
does: Reduces inequalities for a continuum of credit policies to affine endpoint and slope checks on a finite transition table.
use_when: One real reserve survives between steps and discrete decisions change at affine thresholds.
kind: computation-to-proof
field: Online scheduling
status: proved
checked: Codex checked the symbolic strip reduction and the final envelope, without replaying the scheduling tables
source: https://arxiv.org/pdf/2612.36838v1 Lemma 8, §5.4, pp. 8–10 and Online Resource 1 p. S6
found: 2026-12-28
---

## Statement

PROVED as the verification rule. Let \(c\ge c_*\) be fixed during a run. Partition each finite state's allowed credit \(z\) into graphs of affine functions of \(c\) and open strips \(l(c)<z<u(c)\) with strict order on the ray. Split all update branches, including equality cases, so that on each cell the next discrete state is fixed for each allowed input and all slacks are affine in \((c,z)\). Include successor-domain tests and the potential slack \(F'-F-\mathrm{cost}\) in that list.

For a weak nonnegative slack, substitute each endpoint and check its value at \(c_*\) and slope are nonnegative. For strict positivity inside a strip require in addition that at least one endpoint value at \(c_*\) is positive. On a graph require positivity of its own value for a strict test. These tests are necessary and sufficient. If all transitions pass and terminal potential is at most initial potential, every such complete path has total cost at most zero.

## Why it works

CHECKED. At fixed parameter use affine interpolation, including limits from the open strip. The endpoint functions are affine on the whole ray. Sum the one-step inequalities. In the paper \(P=2,3\), \(c_*=6,4\) respectively, with cuts \(0,1,c-1,c,c+1\). The hinge \((z-c)_+\) after a unit increment explains the extra cut at \(c-1\). Two bounds on cost \(J\), in terms of a benchmark lower bound \(S>0\) and delay count \(M\), are
\[
 J\le\min\{(2P+1)S/(P+1)-2PM,\quad
 3S/2+[(P-1)c/2-(P+1)]M\}.
\]
Their intersection at \(M/S=1/((P+1)(c+2))\) gives \(J/S\le1+Pc/((P+1)(c+2))\).

## Limits

A collapsing strip at the endpoint needs a separate case. Products of moving coefficients and credit need not be affine. The scheduling result depends on complete tables and a benchmark estimate. I did not run their ancillary code or verify those tables.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Untested. Look for a finite block certificate with one carried real error and piecewise affine bounds valid for all later couplings. Kill this version as soon as a successor requires a second uncontrolled quantity or the cuts change order infinitely often. No Wilson state closure is known here.
