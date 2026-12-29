---
name: Threshold amplitude from the escaping resolvent norm
does: Convert a normalized far-field profile into the exact leading reciprocal amplitude below threshold.
use_when: A channel exhausts the diverging resolvent norm and its tail has a known free Green function.
kind: decay-and-gaps
field: Scattering theory
status: proved
checked: CHECKED the integrals and constants in the last differential equation (assistant)
source: https://mathpreprints.org/QSVBT.LVNBQ/v1.pdf §7, Lemmas 7.2 and 7.4, Proposition 7.5 and (7.15)–(7.16), pp. 20–33
found: 2026-12-26
---

## Statement

PROVED in the single-channel argument. Here are sufficient tail hypotheses. Let $d=1,2$, $m,Z>0$, $z=2\sqrt{m^2-\kappa^2}$, $\kappa\downarrow0$. Take real differentiable nonvanishing $J(z)$ and vectors $u_z\ne0$ with $J'(z)\sim\|u_z\|^2$. Let $g_\kappa$ have Fourier transform $(|p|^2+\kappa^2)^{-1}$ with Plancherel measure $dp/(2\pi)^d$. Suppose for a tail readout $W_z$,
$$\lim_{R\to\infty}\limsup_{\kappa\downarrow0}
\left(\left|\frac{\|1_{|x|>R}W_z\|}{\|u_z\|}-1\right|+
\frac{\|1_{|x|>R}(W_z-J(z)g_\kappa/(\sqrt8 Z))\|}{\|u_z\|}\right)=0.$$
Then $-1/J(z)$ is asymptotic to $1/(16mZ^2\kappa)$ for $d=1$ and $\log(1/\kappa)/(16\pi m Z^2)$ for $d=2$.

## Why it works

CHECKED. Scaling $g_\kappa(x)=\kappa^{d-2}g_1(\kappa x)$ makes every fixed ball negligible in squared norm. The triangle inequality gives $\|u_z\|^2\sim J^2\|g_\kappa\|^2/(8Z^2)$. Integrating in momentum gives $1/(4\kappa^3)$ and $1/(4\pi\kappa^2)$ respectively. Multiply by $dz/d\kappa=-4\kappa/z$ to differentiate $-1/J$ and integrate the divergent leading term. The source obtains tail exhaustion by compactness of bounded-energy localized states and comparison with two separated particles.

## Limits

I did not check the channel comparison, reduction formula or analytic passage to boundary averages. Two independent channels can share the norm. The result below threshold alone makes no pointwise claim on the cut.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · No direct use for positivity of the mass. It requires an identified massive threshold. An extra channel at the same mass already kills the scalar normalization. Untested.
