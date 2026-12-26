---
name: A kinetic minimum from a formal potential and a weighted gap
does: Certify a constrained fermionic minimum even when the auxiliary potential is outside the usual global class.
use_when: A density splits into two orbitals and one has a positive ground-state transform.
kind: bound
field: Density functional theory
status: proved
checked: CHECKED here by extending the form inequality and counting allowed spin occupations
source: [Family 278, §5, ensemble kinetic certificate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Coulomb-Ground-State-Density-without-Kohn-Sham-Ensemble-Representation-September-25-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED in this sufficient form. Take real $g,h\in H^1(\mathbb R^3)\cap H^2_{\rm loc}$, $g>0$ continuous, $\|g\|^2=2$, $\|h\|^2=1$, $g\perp h$. Put $n=g^2+h^2$ and $\hat g=g/\sqrt2$. Assume real $V\in L^2_{\rm loc}$, $\int n|V|<\infty$ and distributional equations for $-\Delta/2+V$ with eigenfunctions $g,h$ of energies $0,d>0$ respectively. Assume
\[
 \tfrac12\int g^2|\nabla w|^2\ge
 d\left(\int g^2|w|^2-\tfrac12|\int g^2w|^2\right)
\]
for compactly supported $H^1$ tests. Among all three-electron spin-$1/2$ fermionic ensembles of spatial density $n$, the minimum kinetic energy is $d-\int Vn$. Occupy $\hat g$ with both spins and $h$ with one.

## Why it works

CHECKED. Test the first equation by $|f|^2/g$ locally. For smooth compact $f$ the resulting form equals $\frac12\int g^2|\nabla(f/g)|^2$. Hence it dominates $d(\|f\|^2-|\langle\hat g,f\rangle|^2)$. Extend first on compacts by $H^1\to L^4$ and then by cutoffs where $\int|V||f|^2<\infty$. Absolute summability follows from the density. In the one-body density matrix $0\le\gamma\le I$, $\operatorname{Tr}\gamma=3$, the spin extension of the exceptional projection has rank two. At least one unit of occupation pays $d$. Testing both equations against cutoffs times the orbitals gives equality.

## Limits

This certifies the constrained minimum without constructing a global Hamiltonian with potential $V$. It relies on an independent gap estimate. I did not rederive the constrained angle minimization or its exterior spectral bound.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, no direct use seen. A Wilson transfer trace has no Pauli occupation cap on its low eigenspaces. Treating a known vacuum as a bound on excited multiplicity would reverse the argument.
