---
name: Collective force under squared slow modes
does: Bounds the mass of a directional force event by a local heat-bath form and a Gaussian tail.
use_when: A metastable density may be singularly concentrated but one can raise the score by a fixed translation.
kind: concentration
field: Statistical mechanics
status: proved
checked: Codex checked the positive-first order, cost of sign patterns and geometric sum and specialized to Wilson.
source: https://doi.org/10.5281/zenodo.25553215 Theorems 1–2
found: 2027-01-01
---

## Statement

PROVED. On a finite product of a compact Lie group take Haar probability tilted by $e^{\beta S}$, $\beta>0$. Assume $S$ is $C^2$ and
$|\partial_t^2 S(\exp(ty)U)|\le\Lambda |y|^2$
for all product Lie algebra vectors $y$, all $t,U$, $\Lambda>0$, using the sum of squared invariant norms. For a fixed unit direction $x$ and a partition into $m$ classes let $K$ sum $I$ minus the conditional redraw of each class intersected with the support of $x$. As quadratic forms, for $r>0$,
\[
 {\bf1}_{|\partial_xS|\ge r}\le
 2^{m+4}m e^{\Lambda/2}(1-e^{-\Lambda})^{-2}K+
 \max(4,e^{2\Lambda}) e^{-\beta r^2/(8\Lambda)}I .
\]

## Why it works

CHECKED. Write $D=\sqrt\beta r$. Below $4\Lambda$ the scalar term suffices. On $\partial_x S\ge r$ take $\lfloor D/(2\Lambda)\rfloor$ steps of length $\beta^{-1/2}$ along $x$. The derivative stays at least $r/2$. Within each step translate the classes of nonnegative derivative first, then the others. Every partial derivative sum is nonnegative. The total exponent gain at any point of step $j$ starting at zero is at least $jD/2-\Lambda/2$. For each of the at most $2^m$ sign patterns each intermediate translation is fixed and preserves Haar.

Across an individual class move the conditional projection cancels. Bound the difference by the residual at both ends and sum by Cauchy. Each step therefore costs at most $2^{m+2}m e^{\Lambda/2-jD/2}K$ in squared norm. Sum the norms geometrically. The final translated squared norm is at most $e^{-D^2/(8\Lambda)}$ times the full squared norm. Square the two norm terms and add the estimate for $-x$.

## Limits

The cost grows rapidly in $m,\Lambda$. Adaptive choice of direction is not free. The paper also treats gauge fixing on a tree for invariant tests, using a separate Haar-preserving map.

## Tried on

- 4D Wilson (2027-01-01), CHECKED. On even periods $\ge4$ use the eight direction and parity classes. Each face contributes at most $(\sum_{e\in p}|y_e|)^2$ by differentiating its quaternion word twice. Cauchy and six incidences give $\Lambda=24$. Within classes the redraws are conditionally independent, hence $K\le\mathcal H$. A unit mode of energy at most $R/V$ pays $O(R/V)$ plus the scalar term for **one** direction. Circle Wilson theory also passes.
