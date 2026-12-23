---
name: Hartman–Watson dilution with a partition function tilt
does: Bound a circle Wilson loop by averaging a constant-coupling Villain loop over independent frozen faces.
use_when: A positive heat mixture has arbitrarily large couplings after conditioning on the other faces.
kind: comparison
field: Lattice gauge theory
status: proved
checked: Dec 1 scan read the argument, no replay of the reported formalization
source: [arXiv 2611.38488](https://arxiv.org/abs/2611.38488) §2.2, Thm 2.5 and App E, [2026-12-01 L23–27](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-01-luna.md#L23-L27)
found: 2026-12-01
---

## Statement

On a finite 2-complex take edge angles with Haar reference and density proportional to $\prod_p e^{\beta\cos\theta_p}$, $\theta_p$ the oriented boundary sum, $\beta>0$. Let $\omega$ have Laplace transform $\int e^{-s^2u/2}d\omega=I_s(\beta)/I_0(\beta)$ for real $s\ge0$. For $\epsilon>0$ mark faces independently with probability $\min(1,\int_0^\epsilon\sum_{n\in\mathbb Z} e^{-n^2u/2}d\omega)$ (open interval). For every integral cycle $C$, $0\le E_W\cos\theta_C\le E_D E_{V,D}\cos\theta_C$. Use Villain face factors $\sum_n e^{-n^2u/2+in\theta_p}$ with $u=\epsilon$ off marks and the limit $u\downarrow0$ on marks.

## Why it works

Fourier inversion gives the mixture. Its mixing law acquires a factor $Z(u)$. Removing one face bounds $Z/Z_{\rm removed}$ between 1 and the theta sum since every normalized Fourier coefficient lies in $[0,1]$. Thus even conditional mark probabilities obey the bound. Couple sequentially and use Villain monotonicity.

## Limits

Ignoring the tilt gives the wrong mark law. Bounded couplings alone cannot dominate all harmonics since the Bessel coefficients decay more slowly than a Gaussian in the index.

## Tried on

- Yang–Mills mass gap (2026-12-01): Open. The scan found a 3D abelian area law after regularizing defects. Test character positivity and uniform wall costs first. The infinite adjoint Higgs reduction leaves U(1) and gives no pure 4D SU(2) transfer gap.
