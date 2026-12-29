---
name: Strict improvement by antipodal edge merging
does: Reduce an odd polygon Rayleigh quotient to a triangle without losing the weight denominator.
use_when: The energy lives on a cycle and the numerator couples the two most distant vertices.
kind: bound
field: Convex geometry
status: proved
checked: CHECKED by Codex by pairing the normalized gains and tracing equality in the velocity equations.
source: https://doi.org/10.5281/zenodo.25650988 Thms 1.3–1.4, §§3–4, pp. 8–13
found: 2026-12-26
---

## Statement

**PROVED.** On an odd cycle $m=2r+1$ give edge $a\to a+1$ weight $p_a>0$, $\sum p_a=1$. Write $[z,w]=\operatorname{Im}(\bar z w)$. For nonconstant $P\in\mathbb C^m$ put
$$
E=\sum_a |P_{a+1}-P_a|^2/p_a,\qquad F=2\sum_a[P_a,P_{a+r}],\qquad \lambda(p)=\max_P F/E .
$$
For $m\ge5$ some deletion of vertices $k,j=k+r$, adding the two incident weights at each deletion, strictly increases $\lambda$. At $m=3$ it is $\sqrt{p_0p_1p_2}$. Hence for weights in $\mathbb Z_{>0}/N$ the maximum over all odd lengths is $\sqrt{abc/N^3}$ with $a+b+c=N$ as balanced as possible.

## Why it works

**PROVED.** At an optimizer set $u_a=(P_{a+1}-P_a)/p_a$, $H_a=p_{a-1}p_a/(p_{a-1}+p_a)$. Stationarity gives $u_{k-1}-u_k=i p_j u_j/\lambda$. The new polygon has gain
$$
F'-\lambda E'=2p_{k-1}p_j[u_{k-1},u_j]+
(H_j p_{k-1}^2 |u_{k-1}|^2+H_k p_j^2|u_j|^2)/\lambda.
$$
The area difference replaces three chords by one. The energy saved at $a$ is $H_a|u_{a-1}-u_a|^2$.

**CHECKED.** Divide each gain by $p_{k-1}p_j$. In the sum of determinants, taking half the sum over pairs $k,j+1$ gives $-\sum p_j|u_j|^2/\lambda$. The two square terms give its opposite since their coefficients at $p_b|u_b|^2/\lambda$ are complementary fractions of the same adjacent weight sum. Choose a nonnegative gain. Equality of maxima would force stationarity downstairs. For $k=0$, subtract the two stationarity equations at $2r$. The merged velocity then forces $u_{2r}=u_0$, so $u_r=0$. Zero gain gives $u_{2r}=0$, and alternating backward substitution kills every velocity. A constant contracted polygon would also satisfy the downstairs equation and give zero gain, so the same contradiction excludes it.

## Limits

Positive weights and the odd antipodal indexing are essential. The improving pair depends on the top mode. No quantitative improvement per merge is promised. I did not verify the full projection-volume reduction or all equality cases in the simplex application.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a direct blocking rule. The Wilson transfer trace has no bilinear alternating area numerator. Already a single constant path makes this energy zero while the trace still counts the vacuum.
- Higher-codimension simplex projections (2026-12-26) · ARGUED, open. Test whether the change of a Gale determinant under deletion splits into exactly cancelling signed terms after weighting.
