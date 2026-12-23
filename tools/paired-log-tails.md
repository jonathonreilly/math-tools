---
name: Cancellation of logarithmic tails by spectral counting
does: Compare errors of log determinants even when neither error vanishes.
use_when: Two systems have uniformly interlaced small positive singular values but a weak bound at zero.
kind: comparison
field: Spectral approximation
status: proved
checked: CHECKED the tail integral and quotient-space minimax comparison, including the kernel exclusion
source: https://hexagonmath.org/2612.05841v1 Prop. 7.1 proof, PDF pp. 39–40 (printed pp. 37–38)
found: 2026-12-22
---

## Statement

PROVED within the chain-complex argument. CHECKED measure version. Let $\mu_i,\nu_i$ be finite positive measures on $[0,R]$ with finite logarithm integrals off zero. Write $N_\mu(t)=\mu((0,t])$. Suppose both counts are at most $C/|\log t|$ for $0<t<1$, and $N_{\mu_i}(t)\le N_{\nu_i}(ct)$ and conversely for $0<t\le t_0$ with fixed $c\ge1$. For $0<\epsilon<\min(t_0,1/c)$ define $R_\mu(\epsilon)=\int_{(0,\epsilon]}\log(\epsilon/t)\,d\mu(t)$. Then
$$|R_{\mu_i}(\epsilon)-R_{\nu_i}(\epsilon)|\le C\log c/|\log(c\epsilon)|.$$
If the two truncated log integrals off zero converge separately for each fixed cutoff to those of measures with integrable logs off zero, the difference of full log integrals converges to the difference of their limits' log integrals.

## Why it works

Tonelli gives $R_\mu=\int_0^\epsilon N_\mu(s)\,ds/s$. The dilation leaves just a strip from $\epsilon$ to $c\epsilon$. First take the limit at fixed $\epsilon$, then send it down to zero.

For a source of the comparison, take finite Hilbert chain complexes with chain maps $F,H$ inverse up to homotopy, all four map and homotopy norms at most $K\ge1$. For right singular vectors in the span of $(0,t]$, $HF-I=\partial S+S\partial$ gives $\mathrm{dist}(Fv,\ker\partial_D)\ge(1-Kt)\|v\|/K$. Project off the target kernel. The differential costs at most $Kt\|v\|$, so minimax gives $c=2K^2,t_0=1/(2K)$ with any common counting normalization. Reverse the roles.

## Limits

An individual remainder need not be small. Mass $1/n$ at $e^{-n}$ has a unit log cost. One-sided comparison gives only one-sided control. The source supplies separate arithmetic estimates for truncated convergence which I have not audited.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Untested. Only after a genuine determinant representation, compare sixteen copies of the small torus to one large torus. Reject if the bound is per site, if the comparison factor grows with refinement, or if a zero mode was included. Related target is torsion approximation for aspherical manifolds.
