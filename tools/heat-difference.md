---
name: Compare singular periodic energies before removing the diagonal
does: Cancels self-energy and background across different periods and reduces the rest to Gaussian comparisons.
use_when: Two configurations have the same density but incompatible period lattices.
kind: comparison
field: Potential theory
status: proved
checked: CHECKED by Codex · the zero mode, heat normalization, short-time cancellation and logarithmic constant.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf §8, heat comparison across period lattices
found: 2026-12-22
---

## Statement

**PROVED.** Let $C$ consist of $N$ distinct translates $a_i+L$ of a planar lattice of covolume $N$. Let $D$ have its own such data. For $0\le s<2$ put $\alpha=1-s/2$, $g_0=-\log|x|$, $g_s=|x|^{-s}$ for $s>0$. Use
$$\kappa_0=q_0=2\pi,\quad
\kappa_s=4\pi,\quad q_s=2^{2-s}\pi\Gamma(1-s/2)/\Gamma(s/2)\quad(s>0).$$
Let $G_L$ be the zero-mean torus Green function with Fourier coefficients $1/[N(2\pi|\xi|)^{2\alpha}]$ for $\xi\ne0$ in $L^*$. Define the periodic field energy per point by
$$V_s(C)=\kappa_s q_s\left[\frac1N\sum_{i\ne j}G_L(a_i-a_j)+\lim_{x\to0}\left(G_L(x)-g_s(x)/q_s\right)\right].$$
Put $\Psi_t(x)=(4\pi t)^{-1}e^{-|x|^2/(4t)}$ and $H_C(t)=N^{-1}\sum_{i,j=1}^N\sum_{\ell\in L}^{*}\Psi_t(a_i-a_j+\ell)$ where $i,j=1,\ldots,N$ and the star deletes only $i=j,\ell=0$. Then
$$V_s(C)-V_s(D)=\frac{\kappa_s q_s}{\Gamma(\alpha)}
\int_0^\infty (H_C(t)-H_D(t))\,t^{\alpha-1}\,dt.$$
Thus pointwise heat ordering implies all these energy comparisons.

## Why it works

**CHECKED.** Insert a common offset $x$ into every displacement before approaching the pole. Integrating the periodized heat kernel minus $1/N$ against $t^{\alpha-1}/\Gamma(\alpha)$ gives the specified nonzero Fourier coefficients. The summed background per point is $N^2/N^2=1$ and the diagonal is exactly $\Psi_t(x)$ in both arrays. Subtract first. Positive minimum image distance bounds the remainder near zero time by $Ct^{-1}e^{-c/t}$ uniformly for small $x$. At large time the remaining nonconstant modes decay exponentially. These dominators justify taking $x\to0$. At $s=0$ the plane kernel integrated from $0$ to $1$ is $-\log |x|/(2\pi)+O(1)$, consistent with the normalization.

## Limits

**CITED.** The heat representation is attributed to Petrache and Serfaty. **PROVED.** The paper derives the full-space field prefactor via flux from both sides of an extension plane. I did not recheck its entire extension argument. The dominators depend on the configurations and periods. Sending a period to infinity or merging points requires a new estimate. The direct Coulomb companion uses a different energy normalization.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. The volume term cancels in the Wilson difference, but this does not make it a positive heat mixture. Test the first interacting connected term for sign and a uniform large-time bound. Free determinants alone keep the abelian obstruction.
- ARGUED (2026-12-22) · Untested. Comparing competing crystal phases with incommensurate periods. A sign change in the heat difference defeats the sufficient pointwise test, leaving open the weighted integrals.
