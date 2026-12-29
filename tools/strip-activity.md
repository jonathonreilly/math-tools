---
name: Counting changing memberships by three strips and boundary flow
does: Bound all distinct participants in a moving threshold cut by local strip populations and transfers across a boundary.
use_when: Rank stays fixed but elements can disappear and return between the two endpoint states.
kind: counting
field: Discrete geometry
status: proved
checked: Codex separated incoming and outgoing transfers to sharpen the factor two to one and checked the packing exponent.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-halving-lines-September-25-2026/main.pdf (Boundary activity, three-strip lemma) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-halving-lines-September-25-2026/build/sections/boundary.tex#L11-L155
found: 2026-12-28
---

## Statement

PROVED with \(2C_B\). CHECKED below with \(C_B\). For finite \(P\subset\mathbb R^2\), bounded open \(B\subseteq\{|x|\le D\}\), \(D\ge1\), let \(M_i=\{x\in P:\nu_i\cdot x<c_i\}\), \(0\le i\le m\), have constant cardinality and no ties. Unit normals satisfy \(|\nu_i-\nu_0|\le\theta\). Match losses to gains bijectively at each step. Let \(C_B\) count matched transfers with exactly one endpoint inside \(B\), \(A=\bigcup_{i=1}^m(M_i\triangle M_{i-1})\), and \(\rho=D\theta\). Then
\[
 |A\cap B|\le C_B+\sum_{q\in\{c_0,\min c_i,\max c_i\}}
 \#\{x\in P\cap B:|\nu_0\cdot x-q|\le3\rho\}.
\]

## Why it works

At every state the local projection differs from \(t=\nu_0\cdot x\) by at most \(\rho\). An initially marked participant outside all strips has \(t<c_0-3\rho\), yet at some loss \(t>\min c_i-\rho\), hence \(t>\min c_i+3\rho\). At the minimum threshold all such points are lost. If there is even one, the threshold gap exceeds \(6\rho\), so no initially unmarked point anywhere in \(B\) can be gained then. Thus their number is at most the net token outflow up to that time and hence at most **all exits**. The opposite class costs at most **all entries** by using the maximum. These two directed counts sum to \(C_B\). No fixed participant needs to carry its own token across the boundary.

PROVED use. A disk mass bound \(O(r^d)\) in a bounded region gives strip cost \(O(r^{d-1})\). For dyadic windows of width \(\delta\) with bounded total angle and boundary flux, summing the cube-root endpoint estimate costs \(O(\delta^{-1/4}(\delta+\delta^{d-1})^{1/3})\) outside the unusually active windows. This tends to zero for \(d>7/4\). At \(d=32/17\) the slower exponent is \(3/68\).

## Limits

No bound on repeated switches follows from the finite lemma by itself. In the paper, uniform little-oh packing for all ranks permits one fixed large subdivision factor \(q\). At most \(q^{4/3}/2\) subproblems on at most \(N/q\) active points give a saving \(\log 2/(2\log q)\) by induction. I did not verify the full measure compactness argument.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. A spectral cut through a moving transfer matrix lacks fixed labels with controlled projection error. A rotating two-dimensional eigenspace already tests this obstacle.
- Planar halving lines (2026-12-28) — PROVED use for power saving. To iterate further, check the angular and boundary budgets for subwindows before counting returns.
