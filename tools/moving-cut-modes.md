---
name: Endpoint-adapted Chebyshev modes for coupled saddles
does: Reduce a single-interval matrix saddle to a linear block solve and one scalar consistency equation per node.
use_when: The interaction is quadratic in traces but the support widths move at leading order.
kind: algebraic
field: Planar supersymmetric matrix models
status: conditional
checked: CHECKED by Codex for mode normalization, signs and the free saddle
source: https://arxiv.org/pdf/2612.41340 · Equations (3)–(8), (53)–(67), pp. 2, 10–12
found: 2026-12-26
---

## Statement

**PROVED conditionally** at the level of the planar saddle equations. Take finitely many nodes of sizes $N_I$ with $g_I>0$ and real symmetric coupling matrix $C$. Assume even single-interval densities on $[-2h_I,2h_I]$, $h_I>0$, normalized to probability. Write $x=2h_I\cos\psi$ and the angular law as $\rho_I(\psi)d\psi/\pi$. Use modes $y_{In}=2N_I(\mathbb E\cos n\psi-\cos(n\pi/2))/\sqrt n$, $n\ge2$. Assume logarithmic Vandermonde repulsion (squared determinant), potential $N_I\operatorname{tr}a_I^2/(2g_I^2)$ and log interaction $y^TKy/2$, with
$$K_{In,Jm}=C_{IJ}\frac{\sqrt{nm}}2\cos((n-m)\pi/2)
\int_0^\infty J_n(2h_It)J_m(2h_Jt)\frac{-dt}{t\sinh^2(t/2)}.$$
Here $J_n$ is the Bessel function of the first kind. Assume stationary variation in the modes, vanishing angular densities at both ends, valid series manipulations and a unique resolvent solution below. Put
$$b_{In}=-2N_I[\cos(n\pi/2)+\delta_{n2} h_I^2/(2g_I^2)]/\sqrt n.$$
Solve $z=K(b+z)$, then $y=b+z$ and
$$h_I^2/g_I^2=1+N_I^{-1}\sum_{n\ge2}\sqrt n\,z_{In}.$$

## Why it works

**CHECKED.** The Fourier expansion of $\log|2h(\cos\psi-\cos\theta)|$ has constant $\log h$ and terms $-2\cos n\psi\cos n\theta/n$. Thus in the very basis used for the interaction the free gradient is $b-y$. Fourier inversion cancels the offsets in $b$ and gives
$\rho_I=1-(h_I/g_I)^2\cos2\psi+\sum\sqrt n\,z_{In}\cos(n\psi)/N_I$.
Parity makes the two endpoint conditions coincide. At $K=0$ one recovers $h=g$ and $2\sin^2\psi$.

## Limits

The source $b$ need not be square summable. Use the correction equation and check convergence, positivity of the reconstructed densities, exterior variational inequalities and stability independently. The paper assumes the single cut and selects the branch from weak coupling. I did not verify global branch existence or the strong-coupling asymptotics.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), failed as a direct reduction.** Pure finite-rank Wilson theory supplies neither this localized trace action nor a planar saddle. A leading extensive free energy would also cancel from the box difference.
