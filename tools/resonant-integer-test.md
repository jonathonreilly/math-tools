---
name: A rational forcing function for near-integer detection
does: Separate detuned frequencies from near-resonance by the magnitude of a single damped response.
use_when: Many possible integer harmonics must be tested without listing a cutoff in the dynamics.
kind: construction
field: Dynamical systems
status: proved
checked: CHECKED the Fourier response and uniform detuning estimates by hand.
source: https://hexagonmath.org/2612.08237v1 §3 steady response lemma and §5 arithmetic test
found: 2026-12-26
---

## Statement

PROVED. Let $L\ge2,\chi>0,g\ge1,\lambda\ge0$, $q=1-1/L$, and $\zeta(t)=(1-1/g)e^{it}$. Drive
$$z'=(i(1+\lambda)-1/\chi)z+\frac{\zeta}{\chi(1-q\zeta)}.$$
Its unique periodic response $z^*$ has modulus at most $L$. If $\mathrm{dist}(\lambda,\mathbb N_0)\ge\eta>0$, it has modulus at most $L/(\chi\eta)$. If $|\lambda-m|\le1/2$ for $m\in\mathbb N_0$, then
$$|z^*-\zeta(q\zeta)^m|\le\chi|\lambda-m|+2L/\chi,\qquad
|\zeta(q\zeta)^m|\ge1-m/L-(m+1)/g.$$

## Why it works

CHECKED. Expand the geometric series. The response in mode $\mu+1$ is $\zeta(q\zeta)^\mu/(1+i\chi(\mu-\lambda))$. The homogeneous solution decays. For the nearest mode bound the change of multiplier from one by $\chi|\lambda-m|$, and use detuning at least $1/2$ on every other mode. Bernoulli's inequality controls attenuation. The source chooses the damping and harmonic range from a size bound on a candidate tuple, then clears the positive denominator by a clock speed.

## Limits

The lower bound becomes useless for large $m$ at fixed $L,g$. Large $\chi$ also slows settling. Varying parameters need tracking estimates. The existing odd-resonance entry tests long-time averages and only odd harmonics. No formal replay of the surrounding undecidability construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no application to Euclidean decay.
- Algorithmic stability of polynomial flows (2026-12-26) — PROVED ingredient in the source's noisy construction. For deterministic variants first test for a uniformly small tracking error on a whole period.
