---
name: "Excise two unit bridges and forget the exterior sources"
does: "A trapped middle component of a sourceless Ising current gives a lower bound on a local two-source weight independent of the exterior volume."
use_when: "Two bottlenecks trap a connected region but a prescribed connection must survive after the boundary condition changes."
kind: comparison
field: "Random currents in disordered Ising systems"
status: proved
checked: "CHECKED by Codex. Checked weight ratios, fixation of the component, and a negative cube sign in the proposed gauge application. Switching is an input."
source: "https://hexagonmath.org/2612.07432v1 §3, two selected bridges, plus-current estimate and Case 3"
found: 2026-12-28
---

## Statement

**PROVED.** Let \(G\) be finite with nonnegative finite Ising couplings \(J_f\) including the inverse temperature. A current \(n\) has integer multiplicities \(\ge0\), weight \(w(n)=\prod_f J_f^{n_f}/n_f!\) with \(0^0=1\), and source set \(\partial n\) of odd-degree vertices. Write \(Z_0\) for the sourceless weight sum and \(P_0\) for its normalized law. A boundary ghost, if used, is a vertex outside \(B\subseteq V(G)\). Take edges \(e=xx',f=yy'\) with four distinct endpoints, \(0<J_e,J_f\le K\).

Suppose with \(P_0\)-probability at least \(c\), both multiplicities are one and upon deleting them the component \(W\) of \(x\) lies in \(B\), contains \(y\) and excludes \(x',y'\). Then
\[
 Z_0^{-1}\sum_{\partial n=\{x,y\}} w(n)\,1_{\{x\leftrightarrow y\ {\rm in}\ B\}}
 \ \ge\ c/(J_eJ_f)\ \ge\ c/K^2 .
\]

## Why it works

**CHECKED.** Deletion is injective with weight ratio \(J_eJ_f\) from deleted to original. The four-source image has no edge leaving \(W\). Freeze \(W\) and every internal current. In the complement, summing with the two outside sources gives the sourceless sum times the Ising spin correlation, at most one by the spin expansion. Replace by the larger sourceless sum. The new currents still determine their own \(W\), so summing over \(W\) introduces no multiplicity.

**CITED / PROVED.** For a second, free replica on the same interior with identical couplings, suppose its analogous restricted two-source ratio is at least \(a\). Multiplication produces two paths in the sum, counting distinct edge copies. The random-current switching lemma on the common interior converts this to probability at least \(ac/K^2\) under the two independent sourceless laws. The paper first localizes with a factor \(1/2\) in each replica.

## Limits

**CHECKED.** Unit multiplicity fixes the weight ratio. The proof needs positivity of the measure and factorization after excision. A prescribed positive path \(\gamma\) can compare a two-source escape to sourceless escape by flipping all its parities and forcing positive currents there. Even, odd, and positive even weight sums give cost \(\prod_{f\in\gamma}\coth(J_f/2)\), potentially large with distance.

## Tried on

- **Yang–Mills (2026-12-28)** **CHECKED, failed for a direct ferromagnetic reduction.** Fix SU(2) link representatives on a cube. Set two parallel edges on one face, oriented alike, to \(u=(1+i+j+k)/2\) and \(u^{-1}\) in unit quaternions. Set the others to identity. The common face has half-trace \(\Re u^2=-1/2\). Each other affected face has half-trace \(1/2\). Flipping any link by the center changes an even number of face signs. Their product stays negative. Thus the conditional center plaquette couplings cannot all be made positive by choosing lifts. Even positive plaquettes would need a switching theorem for higher-body interactions. This test leaves other representations open.
