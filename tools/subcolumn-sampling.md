---
name: Sampling all columns through one subprojection
does: Preserve linear traces and squared commutator energy proportionally in an almost scalar matrix corner.
use_when: One has a small projection in a multiplicity space and must add errors over many blocks.
kind: comparison
field: Operator algebras
status: proved
checked: CHECKED by Codex by recomputing both error constants using the unnormalized matrix trace.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tracial-projection-methods-and-uniform-property-Gamma-September-23-2026/paper.pdf — §5, sampling and packing (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Tracial-projection-methods-and-uniform-property-Gamma-September-23-2026/build/sections/05_rr_packing.tex#L9-L97)
found: 2026-12-26
---

## Statement

PROVED. In a unital $C^*$-algebra $D$ with tracial state $\tau$, let $U\in M_{1,k}(D)$, $k\ge1$, $U^*U=I_k\otimes q$ for a nonzero projection $q$, and $p=UU^*$. Suppose $x$ is unitary and $\operatorname{dist}(U^*xU,M_k(\mathbb C)\otimes q)<\eta<1$ in operator norm. For **any** projection $e\le q$ put $y=U(I_k\otimes e)U^*$. For $0\le c\le1$ write $\delta=|\tau(y)-c\tau(p)|$, $B=\tau(y)+c\tau(p)$, $E(f)=\tau([x,f]^*[x,f])$. Then
$$
 |\tau(yx)-c\tau(px)|\le\eta B+2\delta,\qquad
 |E(y)-c E(p)|\le6\eta B+10\delta.
$$
For mutually orthogonal projections $y_i$, $E(\sum_i y_i)\le\sum_i E(y_i)$.

## Why it works

Approximate the compression by $T_0\otimes q$, with $\|T_0\|\le2$. Compressing further to $I\otimes e$ keeps the same scalar matrix. Under the unnormalized matrix trace the linear and squared-modulus terms for this model scale exactly with $\tau(e)$. The per-unit-mass costs are $\eta$ and $(1+2)\eta$ respectively. Mismatch of masses costs at most $2\delta$ and $4\delta$ by the two scalar norms. CHECKED $E(f)=2\tau(f)-2\tau(|fxf|^2)$ for a projection, giving $2\delta+2(3\eta B+4\delta)$ in the second estimate. For a sum each off-diagonal rectangle $y_i x y_j$ adds a nonnegative squared norm to the compression.

## Limits

The hypothesis is operator-norm approximation of the **entire** compression. Small diagonal errors alone do not control off-diagonal rectangles. The same $e$ must be repeated. The estimate supplies no subprojection with small $\delta$.

## Tried on

- Yang–Mills (2026-12-26). ARGUED sample multiplicity coordinates inside a fixed electric-flux sector. Test the compression of the first plaquette unitary on that sector against the scalar matrix algebra. An order-one distance, or a thermal weight lacking cyclicity, defeats a direct use. Untested.
