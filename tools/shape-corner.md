---
name: A strict barrier at a corner of an isoperimetric profile
does: Force a positive extra minimax cost when two separated families of minimizers exchange optimality.
use_when: A path must pass a change of geometry and optimizing each volume separately may underestimate its cost.
kind: bound
field: Geometric measure theory and metastability
status: proved
checked: CHECKED by Codex by the volume correction, signs and compact separation argument.
source: https://doi.org/10.5281/zenodo.25645788 §7.2, Lemma 7.1 and the following argument, pp. 12–13.
found: 2026-12-28
---

## Statement

**PROVED** in the flat unit cubic three-torus given the minimizer classification. Here is the local version **CHECKED** with its geometric assumptions explicit. Use finite-perimeter sets modulo null sets, distance \(|E\triangle F|\), \(I(u)=\inf_{|E|=u}P(E)\), and \(G(E)=P(E)-k|E|\). At \(0<t<1\) assume the entire volume-\(t\) minimizing set is a disjoint union \(L\cup R\) of two nonempty compact families with smooth boundaries. Assume their constant sums of outward principal curvatures (positive on spheres) are \(a_L>k>a_R\), respectively. For any \(t<q\le1\) there exist \(\eta,\rho>0\) such that every finite chain from the empty set to volume at least \(q\) with steps below \(\rho\) has a member with \(G>I(t)-kt+\eta\).

## Why it works

**CHECKED.** Put \(M=I(t)-kt\). If \(E_j\) in the \(M\)-sublevel converge to \(E\in L\) from volume \(t+h_j>t\), lower semicontinuity and \(P(E_j)\le I(t)+kh_j\) force perimeter convergence. Extend the outer normal of \(E\) to a smooth field \(V\) of norm at most one. The flux identity bounds \(\int|\nu_j-V|^2\,dP_j\) by \(2(P(E_j)-\int_{E_j}\operatorname{div} V)\to0\). Perimeter measures converge by local lower semicontinuity and convergence of total mass. The smooth flow thus has volume derivative \(P(E)+o(1)\) and perimeter derivative \(a_LP(E)+o(1)\). The second-order errors are uniform by bounded perimeter.

Correct volume by time \(-h_j/(P(E)+o(1))\). The corrected perimeter is at most \(I(t)+(k-a_L)h_j+o(|h_j|)<I(t)\). For \(R\) use \(h_j<0\) and \(a_R<k\). Thus the two halves of the sublevel, assigning the tie families to their own sides, are disjoint compact sets. Take separated neighborhoods keeping the first below \(q\) and the second away from the empty set. Compactness in bounded perimeter puts a slightly larger sublevel inside their union.

## Limits

The corner alone does not classify minimizers. **CITED** torus classification and BV compactness are not re-proved. Strict slope inequalities matter. This gives no numerical height difference and becomes an excess over the full one-variable barrier only if the latter peaks at \(t\).

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct implication. A geometric obstruction to a local dynamics may slow it down, while the desired transfer estimate is an upper bound on excited weight.
- Isoperimetry in higher-dimensional flat tori (2026-12-28), ARGUED. Look for an extra nucleation cost at candidate cylinder transitions. A third interpolating minimizing family defeats this argument.
