---
name: Successive image pricing on earlier kernels
does: Evaluate the joint cost of tests with unequal precisions or several concurrent layers.
use_when: Rows share inputs and a new request can already be partly determined.
kind: counting
field: Arithmetic geometry
status: proved
checked: Codex checked both kernel arguments, including a nondiscrete valuation and a repeated row. The global height comparison was not audited.
source: "[Local rows and image sizes](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L316-L361) · [Ordered archimedean comparison](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L471-L508) · [Simultaneous layers lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L13871-L13890)"
found: 2026-12-26
---

## Statement

PROVED. For homomorphisms $A_i$ from an abelian group $G$ with finite images put $K_0=G$ and $K_i=K_{i-1}\cap\ker A_i$. The size of the joint image is $\prod_i|A_i(K_{i-1})|$. On a finite free lattice over a discrete valuation ring with residue size $q$, use integral linear rows $\ell_i$ reduced modulo $\pi^{a_i}$, $a_i\ge0$ integral. If $b_i$ is the least $\pi$-valuation of $\ell_i$ on $K_{i-1}$ (infinity for zero image), the log size is
$$\log q\sum_i(a_i-b_i)_+.$$

PROVED. Here is the layer version when the valuation need not be discrete. On the current kernel suppose $m$ new exact coordinate readings have joint image $M\mathcal O^m$ for a valuation ring $\mathcal O$ in a valued field, $M$ invertible over the field. After each reading impose its exact vanishing. The sum of the successive least valuations is $v(\det M)$ in any row order. For simultaneous layers discounted by the same $p^{-s}$ this gives $p^{-s}v(\det M)$. The manuscript uses $\mathbb C_p$.

## Why it works

CHECKED. Project to the first $i-1$ outputs. The kernel on the image is precisely $A_i(K_{i-1})$. In the discrete case taking the minimum over a basis suffices. The same row requested to precisions 3 and 5 with a unit entry costs $3+2=5$ digits. In the layer version choose a first-row entry of least valuation and move its column first. All quotients needed to clear that row are integral. After clearing, the exact kernel sets the first coefficient to zero. Delete that row and column and iterate. The pivots multiply to the determinant up to a unit.

## Limits

An arbitrary image need not be a free full lattice, especially over a nondiscrete valuation ring. Modular kernels and exact kernels give different pivots. Unequal layer discounts can make the order matter. The archimedean argument in the paper keeps quotient determinants along an order filtration. Replacing a vector of $k$ unit conjugates by its Euclidean length can cost $\tfrac12\log k$.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open. Try successive seam readings on a shared finite quotient and charge the second reading on the first kernel. If the readings are continuous, noncommuting transports with no such kernel filtration, this particular count fails. Digit counts alone give no Gibbs weights.
