---
name: Quarter-twisted factorization of an unsigned turn time
does: Separates periodic spectral zeros from the positive rates of an independent exponential sum.
use_when: A one-dimensional periodic diffusion is observed only through the time to complete a turn in either direction.
kind: decay-and-gaps
field: Periodic diffusion
status: proved
checked: CHECKED by Codex by Cayley–Hamilton and the twisted boundary form, with spectral determinant theory cited.
source: https://hexagonmath.org/2612.08194v1, Section True poles from unsigned-turn times, The periodic determinant and an auxiliary spectrum
found: 2026-12-26
---

## Statement

PROVED for the paper’s smooth positive-width materials. Use the regular scalar setting $\mathcal Lu=(A u')'+AFu'$ on a circle of period $P$, with smooth real periodic $A>0,F$, and let $T$ be the first hitting time of $\{-P,P\}$ from zero on the lift. Let $M(s)$ transfer $(u,Au')$ over one period for $\mathcal Lu=su$, $d=\exp(-\int_0^P F)$, and $\Phi(s)=E e^{-sT}$ for real $s\ge0$. Then
\[
\Phi^{-1}-1=-\det(M(s)-I)/(1+d),\qquad
\Phi^{-1}=\prod_{j\ge1}(1+s/\lambda_j).
\]
Here $\lambda_j$ are the positive eigenvalues with multiplicity of $-\mathcal L$ in weight $v(x)=\exp(\int_0^x F)$ with both transferred coordinates multiplied at the endpoint by $\kappa=i\sqrt d$. Hence $T$ has the law of $\sum_j Z_j/\lambda_j$ for independent mean-one exponentials. The periodic eigenvalues instead solve $\Phi^{-1}-1=0$ by continuation.

## Why it works

CHECKED the two-period boundary values are one at both ends. The middle value obeys $(\mathrm{tr}M)\Phi=1+d$ by Cayley–Hamilton. The twist cancels the constant terms in $\det(M-\kappa I)=-\kappa\,\mathrm{tr}M$. Since $|\kappa|^2 v(P)=v(0)$ the boundary form cancels, and constants cannot satisfy the twist except zero. CITED regular coupled Sturm–Liouville determinant factorization, with order at most one half and normalization at zero, gives the genus-zero product. For independent geometric retention $0<p\le1$, the reciprocal minus one is divided by $p$, preserving the periodic zeros.

## Limits

The determinant argument uses two scalar transfer coordinates and identical neighboring periods. I did not redo the analytic spectral determinant theorem or the uniform small-width concentration of the first three rates. The general regular formulation uses those standard spectral inputs beyond the paper’s recipe.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct transfer from two-dimensional monodromy to a many-channel gauge transfer operator. A third independent channel already prevents the quadratic characteristic identity used here.
