---
name: Projecting smoothing bias onto the power family
does: Compute how much second-order smoothing bias one normalized power can cancel.
use_when: A positive estimator must remain normalized and has one scalar correction parameter.
kind: comparison
field: Nonparametric statistics
status: proved
checked: CHECKED by Codex by differentiating normalization and by the Gaussian variance formula
source: https://arxiv.org/pdf/2612.40810 App. A1, Proposition 3, pp. 20–21
found: 2026-12-26
---

## Statement

PROVED, population version. Let $f>0$ be a bounded twice differentiable probability density on $\mathbb R$, with $f''$ bounded, uniformly continuous and in $L^2$. For some $\delta>0$ assume $\int f^{1-\delta}\log^2 f$ and $\int f^{2-2\delta}\log^4 f$ finite. Let $K$ be a symmetric nonnegative square-integrable density with finite second moment $\mu_2$, $K_h(t)=K(t/h)/h$. Set $q_\alpha=f^\alpha/\int f^\alpha$, $g=f(\log f-\int f\log f)$, $a=\mu_2 f''/2$. For fixed real $c$ as $h\downarrow0$,
$$K_h*q_{1+ch^2}=f+h^2(a+cg)+o_{L^2}(h^2).$$
The optimal unconstrained $c$ is $-\langle a,g\rangle/\|g\|_2^2$. If restricted to sharpening, project onto $[0,\infty)$.

## Why it works

CHECKED. Taylor expansion of the exponential with the two logarithmic integrability bounds gives $q_{1+\epsilon}=f+\epsilon g+O_{L^2}(\epsilon^2)$. Kernel symmetry kills first order, translation continuity of $f''$ gives the remainder, and convolution contracts the tilt error. Minimize the resulting square. For Gaussian variance $v$, tilting changes variance to $v/\alpha$, so $c=\mu_2/v$ cancels the added variance to first order.

## Limits

ARGUED. Bias components orthogonal to $g$ remain. A random pilot requires additional control such as uniform log accuracy at all observations. I did not check the claimed ratio variance or empirical fits.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · Screen a one-parameter Wilson blocking ansatz by projecting a smoothing correction onto the coupling score. CHECKED failure for exact cancellation on one SU(2) plaquette. With $x$ the scalar coordinate on the unit three-sphere and $f\propto e^{\beta x}$, $\Delta f/f=\beta^2(1-x^2)-3\beta x$ while the score is affine in $x$. For $\beta>0$ a quadratic residual survives. No estimate for the full lattice follows.
