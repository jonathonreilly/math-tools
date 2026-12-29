---
name: Determination of a holomorphic map by a tangent measure
does: Recover a holomorphic factor up to positive scale and translation from its oriented boundary derivative.
use_when: A change of boundary parameter may be singular but preserves orientation.
kind: rigidity
field: Complex analysis and discrete geometry
status: proved
checked: CHECKED by Codex by annihilating Fourier modes of a finite measure
source: https://arxiv.org/pdf/2612.40666 Proposition 5.5, pp. 25–26
found: 2026-12-26
---

## Statement

PROVED as the identification step. Let $J$ be holomorphic on the disk, continuous on its closure, with boundary $j(t)=J(e^{it})$ of bounded variation. Let $\Phi$ be holomorphic near the closed disk with nowhere zero derivative there. For a fixed real $\alpha$ suppose
$$dj=e^{i\alpha}i e^{it}\Phi'(e^{it})\,d\mu$$
with a finite nonzero positive real Borel measure on the circle. Then $\mu=a\,dt$ and $J=b+ae^{i\alpha}\Phi$ where $a=\mu(S^1)/(2\pi)$.

## Why it works

CHECKED. For $n\ge1$, integrating $z^n$ against $\mu$ amounts up to a constant to integrating $z^{n-1}/\Phi'$ against $dj$. Integrate by parts on the circle. The resulting integral of $J(z)(z^{n-1}/\Phi')'(z)\,dz$ vanishes on inner circles and hence on the boundary by uniform convergence. Reality kills the opposite modes, and Fourier uniqueness and the maximum principle finish.

## Limits

CHECKED. A zero of $\Phi'$ can leave a pole in the integrand. A target-dependent reparametrization must be absorbed into the stated measure identity first. I did not reconstruct that parametrization.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen without a holomorphic disk variable and aligned boundary tangents.
