---
name: Antichain weights against time ordering
does: Pay for the number of time orderings with the simultaneous weight budget on incomparable events.
use_when: Repeated use of one resource is possible along a chain but incomparable operations have disjoint resources.
kind: counting
field: Kinetic theory
status: proved
checked: CHECKED by Codex by induction on the remaining poset and a counterexample to separate suprema.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hard-sphere-fluctuations-on-the-regular-Boltzmann-lifespan-September-23-2026/paper.pdf §7.6, joint time and velocity estimate (05-cutoff.tex, lines 935–986)
found: 2026-12-22
---

## Statement

PROVED in the proof. Let $Q$ be a finite poset with $q>0$ elements and $\mathcal T$ the order-preserving assignments in $[0,\tau]^Q$. For each feasible parameter $z$ suppose $a_v(z)\ge0$ and $\sum_{v\in H}a_v(z)\le A$ for every antichain $H$. Then
$$
 |\mathcal T|\ \sup_z\prod_v a_v(z)\le (\tau A)^q/q!.
$$
The empty case has value one. In the paper $a_v$ is relative speed at an ordinary contact and $A=\sqrt{2qP}$ for total squared birth speed $\le P$, with elastic scattering or unchanged velocities and the order induced through **all** contacts.

## Why it works

If $e(Q)$ counts linear extensions, $|\mathcal T|=e(Q)\tau^q/q!$. Fix $z$. Splitting extensions by the first vertex gives a sum of $a_v$ times the corresponding weighted counts on $Q\setminus\{v\}$. Induct from the empty set. Minima form an antichain, giving at most $A^q$. Only now take the supremum. In the application, put the strict ancestors of an antichain first. The incoming pairs coexist on one slice, with disjoint coordinates, so Cauchy–Schwarz gives the stated budget.

## Limits

CHECKED. On two unrelated vertices with possible weight vectors $(1,0),(0,1)$ one has $A=1$ but the product of individual suprema is 1 and would require $1\le1/2$ at $\tau=1$. Erasing an exceptional vertex must preserve order between its predecessors and successors.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. In a time-ordered expansion of a blocked transfer operator, try a quadratic budget for outgoing insertions at a common cut. Kill it with mutually disjoint translates if each has fixed positive weight and the proposed sum is volume independent. A common energy or normalization estimate must precede the counting.
