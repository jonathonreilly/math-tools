---
name: Successive image pricing on earlier kernels
does: Count the joint image of several tests without repaying outputs already seen.
use_when: Large component norms obscure a small conditional multiplicity.
kind: counting
field: Arithmetic geometry
status: proved
checked: 2511 spot-checked both M2 passages
source: [M2:316–361](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L316-L361) and [M2:471–508](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/build/main.tex#L471-L508), [Methods L210–216](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L210-L216), [check C303–319](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L303-L319)
found: 2026-12-19
---

## Statement

For homomorphisms $A_i$ from an abelian group $G$ with finite images put $K_0=G$, $K_i=\bigcap_{j\le i}\ker A_j$. Then $|\mathrm{im}(A_1,\ldots,A_k)|=\prod_i|A_i(K_{i-1})|$. For rows $\ell_i$ integral on a free lattice over a discrete valuation ring with uniformizer $\pi$ and residue size $q$, prescribe precisions $a_i\in\mathbb Z_{\ge0}$ and set $A_i=\ell_i\bmod \pi^{a_i}$. If $b_i=\min_{x\in K_{i-1}}v_\pi(\ell_i x)$ with $v_\pi(0)=\infty$, then the joint log size is $(\log q)\sum_i(a_i-b_i)_+$. Only a lattice basis of $K_{i-1}$ needs testing for the minimum.

## Why it works

Project the joint image onto the preceding rows. Its kernel is precisely the new image on the old kernel. The new ideal is $\pi^{b_i}$ times the ring, or zero for infinite valuation. For the archimedean comparison keep the flag formed by rows of order at least $j$, using quotient determinants. A crude operator norm bound on $k$ unit conjugates can add $\frac12\log k$ to the height.

## Limits

The discrete identity supplies no archimedean height bound. For coupled inputs the separate image sizes overcharge.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Use the same partition for both bands and subtract internal seam costs before bounding them.
