---
name: Compactness and contact for neutral Coulomb fields
does: Obtain compactness from a one-sided cap despite diverging neutral masses, then identify the singular profile without radial symmetry.
use_when: A signed potential has a controlled positive part and a nonnegative spherical mean.
kind: rigidity
field: Atomic radii and nonlinear potential theory
status: proved
checked: Codex checked the mean identity, scaling, two contact inequalities and radial mass integral. Transfer of the positive barrier not checked.
source: OpenAI math, [§4, compactness and rigidity](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-outer-electron-radii-of-neutral-Coulomb-atoms-September-24-2026/build/sections/04-profile.tex), [§5, removing smoothing](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-outer-electron-radii-of-neutral-Coulomb-atoms-September-24-2026/build/sections/05-tails.tex#L85-L167), [§5, positive-price variant](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-ionization-energies-for-full-Coulomb-atoms-September-24-2026/build/sections/05-limit.tex#L235-L306)
found: 2026-12-22
---

## Statement

**PROVED · Combined deterministic criteria.** In $\mathbb R^3$, take continuous fields off the origin
$$
 F_j(x)=m_j/|x|-\int|x-y|^{-1}\sigma_j(y)\,dy,\qquad
 0\le\sigma_j,\quad \int\sigma_j=m_j<\infty .
$$
The $m_j$ may diverge. On every compact annulus assume eventually $F_j(x)\le C|x|^{-4}$ with common $C$ and $\sigma_j-k(F_j)_+^{3/2}\to0$ uniformly, $k>0$. Then the fields are locally uniformly precompact off zero. Each limit solves $\Delta F=4\pi kF_+^{3/2}$ and has $|F|\le C'|x|^{-4}$. If in addition every limit has $F\ge B|x|^{-4}$ for a fixed $B>0$, the full sequence converges there to $A|x|^{-4}$, $A=(12/(4\pi k))^2$, and the densities to $kA^{3/2}|x|^{-6}$.

## Why it works

**CHECKED.** Newton averaging gives $\overline F_j(r)=\int_{|y|>r}(1/r-1/|y|)\sigma_j(y)\,dy\ge0$. Thus $\overline{|F_j|}\le2\overline{(F_j)_+}$. This supplies annular $L^1$ control. In a ball off zero add back the potential of the bounded local density. The remainder is harmonic with controlled $L^1$, hence bounded with bounded gradient on a smaller ball. The local kernel and its gradient are integrable. The limit inherits the cap and mean sign, so the same argument applies to every $D^4F(Dx)$ on the unit annulus.

Dilate along a maximizing sequence for $|x|^4 F(x)$. A subsequential limit touches $b|x|^{-4}$ from below on the unit sphere, where $b$ is the supremum. Thus $4\pi k b^{3/2}\le12b$. Contact at the infimum $h$ gives $4\pi k h^{3/2}\ge12h$. A strict reverse sign would give a strictly subharmonic difference at a local maximum. Since $h>0$, $b\le A\le h$.

## Limits

**CHECKED.** The zero field survives the upper assumptions alone. The limiting exterior mass is $4\pi kA^{3/2}r^{-3}/3=4Ar^{-3}$. Convergence of raw expected tails additionally requires uniform integrability, vanishing packet widths and tightness at infinity. **CITED** in the ionization-energy paper are earlier Sommerfeld comparisons. The reusable addition here is compactness before positivity.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** A mean sign could control a signed scalar response. There is no supplied scalar elliptic equation or lower barrier fixing a scale. A homogeneous limit alone supplies no mass.
- **ARGUED · Molecular ionization asymptotics (2026-12-22), untested.** Check neutrality on spheres centered at an individual cluster. Another unscreened cluster can destroy that sign.
