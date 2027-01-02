---
name: Superlinear Taylor error across an inverse-square singularity
does: Turn a bounded perturbation of a vanishing power into a superlinear remainder in the dual of the linearized operator domain.
use_when: The perturbation need not vanish on a nodal hypersurface and a uniform second derivative estimate fails.
kind: bound
field: Free boundary regularity
status: proved
checked: CHECKED here, both integrability exponents and normalization of the potential
source: https://arxiv.org/pdf/2612.36411 §4.1, Lemmas 4.3–4.4, pp. 13–15
found: 2026-12-27
---

## Statement

PROVED. Take $d\ge2$, $1<\gamma<2$, $\beta=2/(2-\gamma)$, $f(t)=\gamma t^{\gamma-1}/2$ for $t\ge0$, $r=|\theta_d|$ on $S^{d-1}$ and $b=c r^\beta$, where $c^{2-\gamma}=\gamma/[2\beta(\beta-1)]$. Let $H$ be the Friedrichs realization of $-\Delta_S+(\beta-1)(\beta-2)r^{-2}$ off the equator. Give $X_s=D((1+H)^{s/2})$ the norm of that power. For
$$3/2<s<\min(2,\beta-1/2),\qquad b+w\ge0,\qquad \delta=\|w\|_\infty<\min(1,c/2^{\beta+1}),$$
the off-equator expression $R=f(b)+f'(b)w-f(b+w)$ acts by integration on $X_s$ with
$$\|R\|_{X_s^*}\le C(d,\beta,s)\delta^{1+(s-3/2)/\beta}.$$

## Why it works

CITED. The half-space Hardy estimate is imported. PROVED. Cut off radially on an annulus, interpolate between orders zero and two, and separate variables to get $\|r^{-s}\phi\|_2\lesssim\|\phi\|_{X_s}$ on each hemisphere.

CHECKED. Since $\beta(\gamma-1)=\beta-2$, $f'(b)=(\beta-1)(\beta-2)r^{-2}$. For $\delta>0$ split at $h=(2\delta/c)^{1/\beta}$. Below it concavity and positivity bound $0\le R\lesssim\delta r^{-2}$. Above it $b\ge2\delta$ gives $R\lesssim\delta^2r^{-\beta-2}$. Squaring after multiplication by $r^s$ costs $\delta^2h^{2s-3}$ and $\delta^4 h^{2s-2\beta-3}$ respectively, equal in order. Integrate near zero with bounded surface density and handle the caps separately. Apply weighted Cauchy–Schwarz.

## Limits

At $s=3/2$ the inner integral diverges logarithmically for the majorant. The dual space has a boundary condition. Replacing it by an ordinary test space that sees arbitrary traces is unsafe. I did not check the cited Hardy theorem or all cylindrical modes.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested. For a block holonomy in eigenangle coordinates test whether a singular gauge-fixed remainder pairs with functions vanishing at collisions. A nonzero constant trace in the actual test space invalidates this direct transplant. No uniform many-block Hardy constant is known here.
