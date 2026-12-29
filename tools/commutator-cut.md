---
name: One-sided polynomial removal of a commutator zero
does: Approximate unity from below by a nonnegative multiple of a vanishing SU(2) determinant and charge only marginal small-ball probabilities.
use_when: A singular density defeats uniform inversion and the tested pairs overlap.
kind: bound
field: Compact group harmonic analysis, local derivation
status: conditional
checked: CHECKED by Codex for the Haar small-ball law, matching order of loss and box arithmetic, including Lean checks of the constants.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Rationality-of-the-Canonical-Unramified-Arthur-Filtration-September-24-2026/paper.pdf §6, cancellation of the universal density (nonsingular case only). Singular extension below and ../work/Filtered.lean
found: 2026-12-26
---

## Statement

**CHECKED here.** For SU(2) pairs $(U_i,V_i)$, $1\le i\le M$, put $C_i=U_iV_iU_i^{-1}V_i^{-1}$, $p_i=\det(I-C_i)$, and write the eigenvalues of $C_i$ as $e^{\pm i\theta_i}$ with $0\le\theta_i\le\pi$. Assume the **joint law of each pair separately** has density at most $B$ relative to two independent Haar probabilities. No joint bound among pairs is necessary. For any integer $m\ge2$ put
$$r_m(\theta)=\left(\frac{\sin(m\theta/2)}{m\sin(\theta/2)}\right)^4,\quad r_m(0)=1,\qquad A_m(C)=1-r_m(\theta).$$
Then $0\le A_m\le1$, $A_m=p\,h_m(\cos\theta)$ with $h_m$ a nonnegative polynomial on $[-1,1]$ of degree at most $2m-3$, and
$$0\le1-\mathbb E\prod_i A_m(C_i)\le 8BM/m^2.$$
The expectation refers to the probability law **before** insertion. At independent Haar input the one-pair error is at least $1/(8m^2)$.

## Why it works

**CHECKED.** The residual is the fourth power of the modulus of the average of the first $m$ complex exponentials. It is an even trigonometric polynomial of degree at most $2m-2$. Since $p=2(1-\cos\theta)$, polynomial division is exact. Continuity gives nonnegativity at the missing endpoint.

For independent Haar quaternions write their vector lengths as $\sin\alpha,\sin\beta$ and the angle between their vector directions as $\phi$. Then
$$Q=\sin^2(\theta/2)=p/4=\sin^2\alpha\sin^2\beta\sin^2\phi.$$
The two radial angles have density $2\sin^2\alpha/\pi$ and the independent $\cos\phi$ is uniform on $[-1,1]$. Thus $\mathbb E\csc^2\alpha=2$ and $\mathbb P(\sin^2\phi\le t)=1-\sqrt{1-t}$ on $[0,1]$. It follows for $0\le t\le1$ that $t/2\le\mathbb P(Q\le t)\le4t$. The upper bound conditions on both lengths and remains valid for $t>1$. Since $r_m\le\min(1,m^{-4}Q^{-2})$, integrating $\mathbb P(r_m>u)$ from zero to one costs at most $\int_0^1 4/(m^2\sqrt u)\,du=8/m^2$. Multiply by $B$ and use $1-\prod(1-r_i)\le\sum r_i$ pointwise.

On $Q\le1/m^2$, $m\theta/2\le m\arcsin(1/m)\le\pi/3$. Therefore the sine ratio is at least $\sin(\pi/3)/(\pi/3)>3/4$, so its fourth power exceeds $1/4$. This proves the lower bound.

## Limits

The density hypothesis is essential. A commuting pair has error one for every $m$. Coefficients and degrees can grow. A one-sided test avoids division by a noisy number near zero, yet demands control of the resulting high-degree observable. For disjoint nonneighboring pairs [commuting-pairs](commuting-pairs.md) avoids this cost. For overlapping lines with good conditional laws [edge-harmonics](edge-harmonics.md) also has fixed degree on bounded-degree graphs. Those products may exceed one.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED implication, ARGUED use open. Take one pair per spatial site on a side-$D$ torus, using a parallel temporal line two sites away and a spatial transporter. Assume $D\ge4$ and each pair density bound $B\le4$. CITED library line-holonomy, part 1, suffices if each line’s conditional density is at most two. For the Wilson law at $\beta\ge0$ put $K=4+6\beta$. The cited sufficient condition on each line is $(3\pi e/4)^2K^3(1-3/(2K))^{D-4}\le1$. Within a pair the two lines are independent given their exterior. Across pairs reuse is allowed. For $m^2\ge512^2 D^3$ the relative loss is at most $1/8192$. Write $\Phi=16\log Z(D)-\log Z(2D)$. If both cubes have these insertions and $\widetilde Z$ denotes the new integral, then $\Phi\le\widetilde\Phi+16/8191$ using only $\widetilde Z(2D)\le Z(2D)$ on the larger cube. A modified defect $\le8/1000$ suffices. [Filtered.lean](../work/Filtered.lean) checks the cleared scalar implications. Reject if the cost of the modes grows beyond the uniform budget or the measured pairs share an atom at commutation. A U(1) pair is always commuting.
