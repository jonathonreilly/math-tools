---
name: A moving equilibrium for delayed entropy production
does: Determines a fifth-order entropy coefficient without a global collision spectral gap.
use_when: Streaming is unbounded on a fixed thermal reference and the drift vanishes at the initial time.
kind: comparison
field: Relativistic kinetic theory
status: proved
checked: CHECKED by Codex by hand for the streaming cancellation, order, coefficient and positivity witness. Existence argument not rebuilt.
source: https://doi.org/10.5281/zenodo.25644884 §§1–4 pp. 1–4, Theorem 1
found: 2026-12-28
---

## Statement

**PROVED.** Take a regular homogeneous isotropic solution on the closed round FLRW metric with scale $a$, $H=\dot a/a$, $H(0)=0$, $H'(0)=h>0$, $a_0>0$. For $E_p=(m^2+|p|^2)^{1/2}$, $m>0$, assume
$$
(\partial_t-Hp\cdot\nabla_p)f_p=\int(f_{p'}f_{q'}-f_pf_q)d\gamma_p,\qquad f_p(0)=J_0(p)=e^{\alpha-\beta E_p}.
$$
The nonnegative elastic energy-momentum conserving measure $d\Gamma=d^3p\,d\gamma_p$ is rotation invariant, symmetric under both pair exchanges and reversal. Require a regular bounded cutoff continuous on bounded continuous relative densities and $\sup_p\int e^{\alpha-\beta_* E_q}d\gamma_p<\infty$ for some $0<\beta_*<\beta$. Use the local mild solution in the bounded relative-density class below. For $S=2\pi^2 a^3\int f(1-\log f)d^3p$ and $b_p=\beta hm^2/(2E_p)$,
$$
\lim_{t\downarrow0}\frac{S(t)-S(0)}{t^5}
=\frac{2\pi^2 a_0^3}{20}\int J_0(p)J_0(q)(b_{p'}+b_{q'}-b_p-b_q)^2d\Gamma .
$$

## Why it works

**CHECKED.** Move with $J_t=\exp(\alpha-\beta aE_p/a_0)$. Its streaming logarithmic derivative is $-\beta(a/a_0)Hm^2/E_p$, uniformly bounded. Detailed balance kills the collision source at $w=f/J_t-1=0$. Gronwall gives $w=O(t^2)$ and integration gives $w=t^2 b+o(t^2)$ uniformly, since the relative collision term integrates to $O(t^3)$. Both the normalized product difference and its log ratio start with the same $t^2$ defect. Symmetrization gives $1/4$ and time integration $1/5$. Strict positivity needs positive measure where reciprocal energy sums change, for example a boosted elastic pair scattering between different squared direction cosines to the boost axis.

## Limits

**CHECKED.** A massless equilibrium redshifts exactly. No uniform lower bound follows over kernels or for a singular collision law.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** A moving reference could subtract a common extensive pressure. Discard it immediately if the residual is only bounded per plaquette or if it satisfies the same strict estimate for a free photon. No kinetic entropy identity for the Wilson defect was found.
