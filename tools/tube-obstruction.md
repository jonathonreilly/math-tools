---
name: Detect a family of cobordisms by thickening its zero level
does: Rule out a one-critical-point family by detecting a stable tube class invisible to the spherical fibration.
use_when: A family has individually standard ends and trivial spherical data but no known common smooth trivialization.
kind: counterexample
field: Parametrized Morse theory
status: proved
checked: CHECKED by Codex for the order obstruction, flow signs and dimension ranges. The cited stable equivalences, homotopy groups, product conventions and family classification were not independently verified.
source: [Stable kernel](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-nearby-Lagrangian-conjecture-September-23-2026/build/sections/tubes.tex#L98-L200) · [One-critical-point implication and normalization](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-nearby-Lagrangian-conjecture-September-23-2026/build/sections/morse.tex) · [Band, product complement, recovery and core straightening](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-nearby-Lagrangian-conjecture-September-23-2026/build/sections/obstruction.tex) · [Restriction after transport](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-nearby-Lagrangian-conjecture-September-23-2026/build/sections/transport.tex#L471-L544)
found: 2026-12-22
---

## Statement

PROVED · Put $T_{k,l}$ equal to the path component of $-|x|^2+|y|^2$ on the unit sphere in $\mathbb R^k\oplus\mathbb R^l$ among $C^1$ functions with zero a regular value. Extend by positive degree-two homogeneity. Let $\mathcal T$ be the diagonal telescope adding one positive and one negative square each time. Write $\gamma:\mathcal T\to BG$ for the stable spherical fibration of the nonpositive angular domains, which have homotopy type $S^{k-1}$.

For $p\ge20$ suppose a smooth family $f_b:\mathbb R^{2p}\to\mathbb R$, $b\in S^9$, equals degree-two homogeneous data of type $T_{p,p}$ smooth off zero outside one common ball. If each fiber has exactly one critical point, nondegenerate and smoothly varying, and the stable spherical class vanishes, the stable tube class vanishes. The paper obtains a nonzero class in the kernel of $\gamma_*$, so such data obstruct a one-point family.

## Why it works

CITED · Waldhausen's fiber sequence gives $\pi_{10}BG\to\pi_9 H^s(*)\to\pi_9\mathcal T\to\pi_9BG$, $H^s$ the stable smooth h-cobordism space. The paper uses $(\mathbb Z/2)^3$ for the first group and $\mathbb Z/8\oplus(\mathbb Z/2)^2$ for the two-primary part of the second. CHECKED · Already the exponent two of the first implies the generator of the order-eight summand maps to an element of order at least four in the kernel. This order argument needs no computation of the connecting map.

PROVED · Flow the negative sublevel of the unique Morse point out to the negative domain at infinity. A single handle and contractibility of the small positive sublevel identify the negative sphere bundle up to fiber homotopy. CITED · Injectivity of stable $J$ in degree eight and the Grassmannian stable range allow a fixed local quadratic model. Insert the homotopy over a long log-radius interval so that the added gradient stays small. Add positive squares and smooth as in [homogeneous transport](homogeneous-transport.md) to reach $k=p$, $l>k+9$.

PROVED · In the annulus $Y\times[0,1]$, $Y=S^{k+l-1}$, set $s=f/r^2$. The zero set $C$ has a uniform band $C\times J$ since $df=r^2ds$ there. On either side construct a field increasing $\pm f$ and pointing into the corresponding signed region along its band face. On end collars use $\partial_t+s\nabla_Ys$, whose signed $f$ derivative is $|s|(2rr'+r^2|\nabla_Ys|^2)$. Negative flow embeds the inner negative tube into the outer one, carrying a generator to a generator. Its remainder is $C$, an h-cobordism by excision, simple connectivity and duality.

Adjoin the band to a fixed incoming cylinder on $Y$. This represents interval stabilization of $C$ extended across a collar of $\Sigma=S^{k-1}\times S^{l-1}$, with both band sides outgoing. The two signed fields flow the complement to a fixed top face with smooth hitting times, giving a product over the varying outgoing boundary. Compress this product into a collar. Thus the extended family is trivial relative to its incoming face.

CITED · The paper uses naturality of stabilization, Igusa stability and connectivity of stable extension. CHECKED · The bound for 10-connectivity is $\max(28,35)=35\le\dim\Sigma$. The collar inclusion is at least 19-connected. Both stable comparisons detect $\pi_9$. A product family for $C$ now lets one shrink the whole collar. Shrink the remaining tubes to round neighborhoods of their cores. A homotopy of cores can avoid double points since $10+2(k-1)<k+l-1$, and rank drop since $10+k-1<l+1$. This trivializes the family of domains, hence the defining functions by convexity at fixed domain.

## Limits

Individual product cobordisms do not suffice. The step requiring particular care is compatibility of the two movable sides with the cited stabilization and extension maps. The argument gives a sufficiently large stage, with no explicit representative or minimum dimension. The kernel calculation alone says nothing about Lagrangian embeddings.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. Even a topological obstruction to simplifying critical sets would not bound the weight of near-critical configurations.
- Nearby Lagrangian problem (2026-12-22) · PROVED as a manuscript argument. Combine [branch separation](momentum-separation.md) with [transport](homogeneous-transport.md) and restrict a hypothetical zero graph to the $S^9$ slice. ARGUED · Other parameter dimensions require both a kernel surviving the connecting map and control of the local negative bundle. Test these before any construction.
