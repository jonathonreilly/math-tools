---
name: Preserving endpoint parity through a quadratic path weight
does: Recover a small factor for every odd endpoint index before bounding a sum of weighted paths.
use_when: A common family of fair signs appears both at the endpoints and in a positive quadratic exponential.
kind: bound
field: Random signs and tensor methods
status: proved
checked: Derived the tilted Gaussian bound and checked the shared-coordinate moment comparison (Codex, by hand)
source: OpenAI 238 [§8, sum defect on injections and Gaussian path estimate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Routing-densities-and-representation-contraction-for-Thorp-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED for exchange paths. CHECKED general form. Let $s_i$ be independent fair signs, $H$ a real positive semidefinite matrix with $\|H\|<1$, $O$ a fixed subset of size $h$, and $V=H(I-H)^{-1}$. Then

$$
 \left|\mathbb E_s \prod_{i\in O}s_i\,e^{s^\top Hs/2}\right|
 \le\det(I-H)^{-1/2}\, \mathbb E|N(0,1)|^h\prod_{i\in O}\sqrt{V_{ii}} .
$$

The left side is zero for odd $h$. Empty products are one. For $H=(2/n)\int_0^t b(u)b(u)^\top du$, $b_i\in\{0,1,2\},\sum b_i=k,\ 4kt/n\le1/2$, the bound is at most $e^{1/2}(4\sqrt{th/n})^h$ for positive even $h$.

## Why it works

CHECKED. Linearize the exponential with $Z\sim N(0,H)$. Averaging signs produces a hyperbolic sine on each odd index and a hyperbolic cosine elsewhere. Bound these by $|Z_i|e^{Z_i^2/2}$ and $e^{Z_i^2/2}$. Completing squares changes the covariance to $V$ with the displayed determinant cost. Apply Hölder to the $h$ absolute coordinates. In the path case $\operatorname{Tr}H\le4kt/n,\ H_{ii}\le8t/n,\ V\preceq2H$. Diagonalization works for singular $H$ as well.

PROVED reuse. To sum an entrywise positive tensor expansion with endpoint cost $(C\sqrt{th/n})^h$, use independent standard normals $g_i$ plus **one common** independent normal $Y$ of variance $C_*t/n$. In any monomial of coordinates $g_i+Y$, take one occurrence of each odd index from $Y$. Remaining exponents are even. Every other expected term is nonnegative. The chosen term contributes at least $(C_*t/n)^{h/2}(h-1)!!$, sufficient for $C_*\ge e^2 C^2$ by the elementary factorial bound.

## Limits

ARGUED. The matrix or path must be fixed before the signs are integrated. The determinant cost may itself grow. A signed expansion needs a separate domination argument. I did not check the entire reduction to the exchange graph.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. Test center signs in a two-copy SU(2) expansion after conditioning on the remaining variables. Require independent signs under the reference and a small positive quadratic path action. A genuine four-link parity interaction without such a representation blocks the estimate. A center-only argument leaves centerless groups open.
