---
name: Sharp Fourier energy comparisons from a single density limit
does: Extends contact certificates to irregular configurations and singular positive mixtures.
use_when: There is no separation bound or uniform control over translated windows.
kind: local-to-global
field: Discrete energy
status: proved
checked: CHECKED by Codex · the cutoff scaling, a shrinking-frequency variant and the order of limits.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-atomic-certificate-for-triangular-lattice-universal-optimality-September-26-2026/paper.pdf §2, reciprocal parameters, low frequencies and positive mixtures | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf §§6–7, area comparison and shifted moments
found: 2026-12-22
---

## Statement

**PROVED.** Let $X$ be locally finite in the plane with $N_R=|X\cap B_R|\sim\pi R^2$ for disks centered at zero. For real even Schwartz $f$ with $\widehat f\ge0$ (phase $-2\pi i x\cdot\xi$) and $\Phi\ge f$ off zero,
$$\liminf_R N_R^{-1}\sum_{x\ne y\in X\cap B_R}\Phi(x-y)\ \ge\ \widehat f(0)-f(0).$$
Count ordered pairs. For a covolume-one lattice $\Lambda$, equality in the limiting lattice comparison holds if $f=\Phi$ on $\Lambda\setminus0$ and $\widehat f=0$ on $\Lambda^*\setminus0$. For nonnegative Gaussian kernels $k_\alpha=e^{-\pi\alpha |x|^2}$ with such certificates, the resulting energy comparison transfers to any positive mixture finite at nonzero separations, allowing infinite lattice energy. A constant positive component makes both energies infinite.

## Why it works

**CHECKED.** Put $M_R=\sum_{x\in X\cap B_R}e^{2\pi i x\cdot\xi}$. Take smooth $0\le\phi\le1$ equal to one on $B_1$ and supported on $B_{1+d}$ with $d>0$. Pair $M_R$ with $R^2\widehat\phi(R\xi)$ to get $N_R$. Outside $|\xi|\le h_R$ the lost pairing is $o(N_R)$ whenever $Rh_R\to\infty$. Cauchy–Schwarz inside costs $R^2\|\phi\|_2^2\le R^2\pi(1+d)^2$, giving at least $(1+d)^{-2}$ in the lower limit of the normalized squared mass. Send $d$ to zero. Taking $h_R\to0$ proves the stronger shrinking-window form here. Weight by $\widehat f$, subtract the diagonal and apply Poisson at the lattice. For lattice attainment each fixed displacement has asymptotic pair fraction one, with absolute summability by Schwartz decay on the contacts.

**PROVED.** Alternatively pair the point measure with area on $B_{(1+d)R}$ in the positive kernel form of $f$. The cross term is $N_R(\widehat f(0)+o(1))$ by the $L^1$ tail. The area self-pair per area tends to $\widehat f(0)$ by overlap convergence. Cauchy–Schwarz gives the same bound when this is positive, and positivity suffices at zero.

For an isodual lattice and radial certificates, $\alpha<1$ is covered by $f_\alpha=k_\alpha-\alpha^{-1}\widehat f_{1/\alpha}$. Its transform is $\alpha^{-1}(k_{1/\alpha}-f_{1/\alpha})$. Apply Fatou to the actual nonnegative Gaussian pair sums along radii realizing the lower limit and Tonelli to the lattice series. No measurable choice of minorants is needed. For a completely monotone $g$ on $(0,\infty)$ one may first use the finite Laplace measure for $g(t+\varepsilon)$ and then let $\varepsilon\downarrow0$, using $g\ge g(\cdot+\varepsilon)$ before passing to limits.

## Limits

**CHECKED.** $Rh_R\to0$ cannot work since $|M_R|\le N_R$. Signed mixtures have no such Fatou argument. The reduction does not certify a specific Fourier pair or uniqueness of minimizers.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use. The argument gives a zero-frequency lower bound. A spectral gap needs control over the entire excited subspace.
- ARGUED (2026-12-22) · Untested. Crystallization for positive mixtures. This removes density regularity from the list of prerequisites once a sharp auxiliary pair is found.
