---
name: An exact product inequality for three marked distances
does: Bound a mixed moment by three marginal second moments under any bias on the order of three independent uniform positions.
use_when: Pair tests ignore the choice of arc and the positions are random order statistics with reassigned labels.
kind: bound
field: Probability and stable polynomials
status: proved
checked: One-positive-direction argument and the mixture inequality (Codex, by hand)
source: https://hexagonmath.org/2612.08285v1 §3 Lemma 4 p. 3
found: 2026-12-26
---

## Statement

PROVED. Sort three independent uniforms on $(0,1)$ and assign labels $a,b,c$ to the order statistics by any independent law on their six orders. Put $d_i$ equal to the absolute distance between the two labels other than $i$. For bounded measurable nonnegative $f_i$ with $f_i(t)=f_i(1-t)$,
$$\mathbb E\prod_i f_i(d_i)\le\prod_i\big(\mathbb E f_i(d_i)^2\big)^{1/2}.$$

## Why it works

Fix the middle label and rotate it to zero. The two other positions $u<v$ have density $6(v-u)$ by integrating the old middle position over its allowed interval. Symmetry replaces this by $3|u-v|$ on the square. CHECKED. The associated bilinear form $B$ is nonpositive on functions $k$ with zero Lebesgue integral since $B(k,k)=-6\int_0^1(\int_0^t k)^2dt$. Hence $B(k,k)\le B(k,1)^2$ as $B(1,1)=1$ and a positive two-plane would meet that hyperplane. For equal endpoint tests use Cauchy with the distance test and this inequality on their square. For different tests of marginal norm one symmetrize their product and bound by $q(u)q(v)$ where $q^2=(f^2+g^2)/2$.

Normalize each inner-distance second moment to one, with zero cases trivial by equivalence of the densities. Let $A_i$ be its outer-distance norm and $\alpha_i$ the probability of middle label $i$. The remaining inequality is $(\sum\alpha_i A_i)^2\le\prod(1-\alpha_i+\alpha_iA_i^2)$. Merge weights $\alpha,\beta$ of sum $s>0$ and replace $A,B$ by their weighted mean. The product decreases by $\alpha\beta[(1-AB)^2+(1-s)(A-B)^2/s]$. Repeat.

## Limits

The label permutation must be independent of spacings. The paper uses the inequality to keep a Rayleigh discriminant nonpositive on averaging. I did not replay the stability formalization.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Three plaquette class angles do not have the required spacing law.
