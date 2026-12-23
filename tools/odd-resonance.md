---
name: Odd resonance from one-orbit correlations
does: A half-wave and nearly sinusoidal signals certify simultaneous odd integer period ratios.
use_when: Continuous frequency parameters must encode discrete constraints using only orbit averages.
kind: rigidity
field: Replicator dynamics
status: proved
checked: Orthogonality, error threshold and rounding by Codex (hand check)
source: https://hexagonmath.org/2612.05810v1 §3.1–3.2, Lemmas 3.1–3.2, pp. 6–8
found: 2026-12-22
---

## Statement

PROVED, isolated test. Let $|z|\le1$ be $T$-periodic with $z(t+T/2)=-z(t)$. For each $i$ let $f_i$ be uniformly within $\epsilon_i$ of $r_i\sin(2\pi t/T_i+\phi_i)$ with $T_i>0$. If the long-time mean of $zf_i$ along the same trajectory exceeds $\epsilon_i$ for each $i$, then $n_i=T/T_i$ are positive odd integers.

PROVED realization. The system $z'=v(1-z^2)w,\ w'=-v(1-w^2)z$ at constant $v>0$ has noncentral interior periodic orbits with amplitude $r\in(0,1)$ and period $P(r)/v$, where $P(r)=4\int_0^{\pi/2}(1-r^2\sin^2 t)^{-1/2}dt$. For $r\le1/2$ the uniform sinusoid error is at most $4r^3$.

## Why it works

CHECKED. For a noninteger ratio the integrals against the corresponding exponential on consecutive slow periods form a bounded geometric sum. For even ratios half-period cancellation is exact. In the oscillator $(1-z^2)(1-w^2)=1-r^2$. Writing $z=r\sin\theta$ gives angular speed between $v\sqrt{1-r^2}$ and $v$, so the phase error resets each period and is at most $2\pi(1-\sqrt{1-r^2})/\sqrt{1-r^2}\le4r^2$.

## Limits

A mixture of orbits need not encode one integer tuple. The paper fixes a reference ratio of one and uses small fast amplitudes to round a homogeneous polynomial to an integer of modulus below one. I did not verify all payoff gadgets.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Euclidean transfer spectra are not periodic clocks.
- Hilbert's tenth problem (2026-12-22) — PROVED use. Replace each nonnegative variable by $(n_i-1)/2$ and clear powers of two before testing the polynomial.
