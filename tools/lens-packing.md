---
name: Conformal boundary samples and feasible simplex packing
does: Convert a lower bound for holomorphic Jacobian mass into a bound for a real polar volume product.
use_when: A symmetric body is an intersection of strips and active constraints label bases of normals.
kind: comparison
field: Convex geometry and several complex variables
status: conditional
checked: Codex derived the boundary law, the limiting inequality and disjointness for distinct normals by hand. Lelong comparison and conformality are inputs.
source: https://arxiv.org/html/2610.17090v1 §8.2.2 on family 087, Lemma 3.1 and Proposition 5.1
found: 2026-12-22
---

## Statement

**CITED** through the survey. **CHECKED** conditional derivation below. Take nonzero spanning vectors $b_1,\ldots,b_n$ in $\mathbb R^d$, distinct up to sign. Let $A=\{X:|b_i\cdot X|\le1\ \forall i\}$ and $A^\circ=\operatorname{conv}\{\pm b_i\}$. Use the input that
\[
 F(z)=\frac8{\pi^2}\sum_{m\ge0}\frac{(-1)^mz^{2m+1}}{(2m+1)^2}
\]
maps the unit disk conformally onto an open convex lens $D$ with boundary $\pm h(y)+iy$, $|y|\le1$. For each independent $d$-subset $I$, set $b_i\cdot z=F(e^{i\theta_i})$ for $i\in I$ with independent uniform angles. Let $P_I$ be the probability that $b_j\cdot z\in\overline D$ for every $j$.

For interior $X$ set $Q_X=\{Y:|b_i\cdot Y|\le h(b_i\cdot X)\}$. For each vertex with signed active basis $\{\epsilon_i b_i:i\in I\}$ include $\operatorname{conv}(0,\epsilon_i b_i:i\in I)$ in $\Sigma_X$. Then
\[
 \sum_I P_I=\frac{d!}{4^d}\int_A|\Sigma_X|\,dX
 \le\frac{d!}{4^d}|A||A^\circ| .
\]
A second analytic input below gives $\sum_I P_I\ge1$.

## Why it works

**CHECKED.** On the right semicircle $dF(e^{it})/dt=(8i/\pi^2)\arctan(e^{it})$ by radial limits. Its imaginary part is $2/\pi$ and real part $-4\operatorname{arctanh}(\sin t)/\pi^2$. Reflection through the imaginary axis handles the other semicircle. Thus height is uniform on $[-1,1]$ with independent fair sign. Changing heights to $X$ costs $|\det b_I|$, giving density $|\det b_I|/4^d$ per sign. Feasibility says precisely that the corresponding vertex lies in $Q_X$.

Almost surely the vertices are simple. Otherwise some minimally dependent subset of signed normals would give the same nontrivial linear dependence among their offsets $h(b_i\cdot X)$. Each such relation is analytic inside $A$ and cannot hold identically. Indeed $h$ is even, analytic there in its scalar argument, and nonpolynomial by its divergent boundary slope. Restrict to a line through zero with distinct nonzero absolute projected normals. Comparing arbitrarily high nonzero Taylor coefficients and dividing by the largest projected magnitude to that power kills its coefficient, then all others. There are finitely many candidate relations. Distinct vertices have normal cones with disjoint interiors, so their simplices add in volume and lie in the polar. Each contributes $|\det b_I|/d!$.

**CITED** analytic input. For a holomorphic vector map with isolated zero at 0, leading degree $k$ with no other common zero in the leading forms, and compact positive closed sublevels of squared norm below 1, the integral of the sum of squared maximal Jacobian minors on the open unit sublevel is at least $(\pi k)^d/d!$.

**CHECKED** passage to samples given this input. On $\{z:b_i\cdot z\in D\}$ take components $F^{-1}(b_i\cdot z)^k$. Spanning gives the zero and compactness conditions, the latter by staying in smaller disks. For minor $I$ change to these $d$ components in the unit complex ball. Each has $k$ inverse branches almost everywhere, with equal weights from the squared Jacobian. Divide by $k^d$ and by the ball volume $\pi^d/d!$. For a uniform ball point, the chosen roots have independent uniform angles, independent of the radii, which tend to one almost surely. Couple all $k$ by the same angles and original radii. Dropping the remaining unit-ball restrictions except lens membership increases the integral. The limsup of the membership indicators is bounded by closed boundary feasibility by continuity. Bounded reverse Fatou gives $1\le\sum P_I$.

## Limits

The holomorphic mass theorem and the conformal bijection are assumed here. No classification of equality, nonsymmetric version or verification of a full primary proof is claimed. Repeated signed normals overcount feasible bases.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no direct use seen.** Gauge constraints give nonlinear matrix products. Even linearized strips cannot distinguish compact abelian fluctuations by this argument.
- Symplectic volume inequalities (2026-12-22) — **ARGUED, untested.** Seek a boundary law whose change of variables is exactly a symplectic volume. Overlapping feasible cones with growing multiplicity would lose the sharp factor.
