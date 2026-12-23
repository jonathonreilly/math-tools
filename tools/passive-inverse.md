---
name: Mode-weighted inverse bound under passive coupling
does: Control dissipation of a coupled mode system by an explicit diagonal form even for nondiagonal response.
use_when: The Hermitian part of an impedance has a modewise floor but the reactive part is large.
kind: bound
field: Mathematical physics
status: proved
checked: Codex checked the sign at negative imaginary frequency and the matrix factorization.
source: Hexagon 2612.05924v1 [Theorem 3.3(a), (12) and (15), proof p. 10](https://hexagonmath.org/pdf/2612.05924v1#page=8)
found: 2026-12-22
---

## Statement

PROVED. At a real frequency $\omega>0$ let $M$ modes have $\gamma_k,\Omega_k>0$. With $z=-i\omega$ define $D_k=(z^2+z\gamma_k)/(z^2+z\gamma_k+\Omega_k^2)$, $D=\mathrm{diag}(D_k)$. Let $\Lambda=\sum_j\chi_j w_jw_j^*$ be a finite sum with $w_j\in\mathbb C^M$ and $\omega\Im\chi_j\ge0$. For $Z=z(D^{-1}+\Lambda)$, $m>0$ and $v\in\mathbb C^M$,
$$0\le m^{-1}\Re(v^* Z^{-1}v)\le m^{-1}\sum_k |v_k|^2\,\frac{\gamma_k^2+\omega^2}{\gamma_k\Omega_k^2}.$$
The paper uses real mode profiles. CHECKED the complex-vector version.

## Why it works

$zD_k^{-1}=z+\Omega_k^2/(\gamma_k-i\omega)$. Passivity therefore gives $H=\Re Z\ge H_0=\mathrm{diag}(\gamma_k\Omega_k^2/(\gamma_k^2+\omega^2))>0$ using the Hermitian real part. Put $S=H^{-1/2}(\Im Z)H^{-1/2}$. CHECKED. Since $S$ is Hermitian,
$$\Re Z^{-1}=H^{-1/2}(I+S^2)^{-1}H^{-1/2}\le H^{-1}\le H_0^{-1}.$$
This retains separate high-frequency weights without assuming simultaneous diagonalization.

## Limits

A weakly damped mode can make the bound useless. The result bounds a response at a fixed frequency. The paper's barrier dynamics and empirical benchmarks require separate assumptions and were not checked here.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct gap implication. In a block resolvent the same trick can remove skew terms only after a positive floor is known. An undamped physical mode defeats the estimate. The calculation is just as valid in an Abelian model.
