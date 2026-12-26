---
name: Exterior powers from a single Clifford tensor
does: Split every exterior power of a K3 transcendental space through the same degree-two target and recover geometric supports.
use_when: A known correspondence represents actual multiplication by a vector with a fixed invertible right factor.
kind: algebraic
field: K3 surfaces and algebraic cycles
status: proved
checked: CHECKED by Codex on injection, primitivity, the adjoint inverse, cycle degrees and support dimensions.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Algebraic-Kuga-Satake-correspondences-and-Hodge-conjectures-on-a-K3-quadratic-locus-September-30-2026/paper.pdf §§1.1, 2.1–2.3 and 2.5
found: 2026-12-26
---

## Statement

PROVED implication. Let $S$ be a smooth projective complex K3 surface, $T=\mathrm{NS}(S)_\mathbb Q^\perp\subset H^2(S,\mathbb Q)$ with cup form $q$, $V=T(1)$ and $W=C^+(T,q)=H^1(A,\mathbb Q)$ the full even Kuga–Satake realization. Put $Z=A^2$, $n=\dim Z$. Assume a rational cycle of codimension two on $S\times Z$ realizes, under polarization duality, $j_w(v):a\mapsto vaw$ for one rational $w\in T$ with $q(w,w)\ne0$.

For $1\le k\le\dim T$, cycles $\Gamma_k\in\mathrm{CH}^{k+1}(S^k\times Z)_\mathbb Q$ and $R_k\in\mathrm{CH}^{n+k-1}(Z\times S^k)_\mathbb Q$ give a split injection on cohomology
\[
 \Lambda^k V \xrightarrow{F_k} H^2(Z,\mathbb Q)(1)
 \xrightarrow{R_k} \Lambda^k V .
\]
The composite is identity. Consequently $\Lambda^k T$ is supported in codimension at least $k-1$ in $S^k$, and its rational $(k,k)$ classes are algebraic.

## Why it works

PROVED. Alternate the product of $k$ endomorphisms with normalization $1/k!$. Evaluating at $1$ gives the antisymmetric Clifford product times $w^k$ on the right. CITED Clifford PBW makes the first factor injective, and $w^{-1}=w/q(w,w)$. Implement composition by contracting $k-1$ weight-one pairs with polarization divisors and diagonal pushforwards, tracking Koszul signs. The remaining pair lies in $H^1(A)^{\otimes2}$. Use the algebraic transcendental projector (subtract point and divisor parts of the diagonal) and antisymmetrizer on the source.

CHECKED. With $L$ the sum of the two ample classes, $L^{n-1}$ kills this pair by odd degree on each factor. The primitive polarization given up to sign by $L^{n-2}$ is therefore nondegenerate on the Hodge image by CITED Hodge–Riemann. Compose $L^{n-2}$ with the transpose and exterior projector to get $G$. The pairing identity makes $GF_k$ invertible on the summand, so take $R_k=P(GF_k)G$ using a rational polynomial for its inverse. The degree shift out is $2-2k$ and back $2k-2$. A representative of the return has dimension $k+1$, so its projection in dimension $2k$ has codimension at least $k-1$. Rational Hodge vectors go out as divisor classes by CITED Lefschetz $(1,1)$ and return in codimension $k$.

## Limits

Equality is on cohomology. An arbitrary embedding need not have injective alternated compositions. A commuting image kills the second alternation. There is no uniform bound for the polynomial inverse. I did not check existence of the input outside the stated geometric applications.

## Tried on

- Generalized Hodge conjecture for K3 powers (2026-12-26). PROVED in combination with the exterior-factor count and ordinary Hodge classes on powers. A relative volume tensor is one exterior class, and contracting two copies in all but one index produces a nonzero multiple of the corresponding inverse metric.
- Yang–Mills (2026-12-26). ARGUED no direct use. Even the elementary injection $\operatorname{diag}(1,\epsilon)$ loses $1/\epsilon$ on return. A cutoff-uniform lower singular value would be a new estimate.
