---
name: "Separating timing jitter from a qubit rotation"
does: "Recover a uniform duration variance parameter and a coherent kick from two unnormalized joint moments."
use_when: "Pointer frequencies lose a postmeasurement angle and timing noise weakens the contrast."
kind: rigidity
field: "Quantum instruments"
status: proved
checked: "CHECKED by Codex. Derived the radial derivative and checked its continuous value at zero."
source: "https://hexagonmath.org/2612.07232v1 § Joint identification of clock uncertainty and measurement disturbance, propositions on response and stability"
found: 2026-12-28
---

## Statement

**PROVED.** Fix \(T>0,0<\eta<1\), with \(0<\theta_0<\theta_1<\pi/2\), \(\cos 2\theta_j=(-1)^j\eta\), \(\omega_j=\theta_j/T\). Prepare the \(+1\) eigenstate of Pauli \(X\). At independent uniform time \(t\in[T-\delta,T+\delta]\) (point mass for \(\delta=0\)) use diagonal Kraus matrices with entries \(\cos\omega_j t\) for outcome 0 and \(\sin\omega_j t\) for outcome 1. Apply \(e^{-i\phi X/2}\) after readout. In separate trials let \(M_B\) average the product of the indicator of outcome 0 and the signed result of measuring \(B=Z,Y\).

For \(v=\delta^2\le d^2,\ 0<d<T\),
\[
(M_Z,-M_Y)=F(v)(\cos\phi,\sin\phi),\quad
F(v)=\tfrac\eta4\sum_j\mathrm{sinc}(2\omega_j\sqrt v),
\quad \mathrm{sinc}(x)=\sin(x)/x,\quad\mathrm{sinc}(0)=1.
\]
The radius recovers \(v\) with inverse Lipschitz constant at most \(1/[C\,\mathrm{sinc}(2\omega_1d)]\), \(C=\eta\sum_j\omega_j^2/6\). The angle is determined modulo \(2\pi\).

## Why it works

**CHECKED.** Before rotation the unnormalized state is real and its \(Z\)-component is half the difference of the averaged cosine squares. This gives \(F\). Write sinc as the integral of \(\cos(xs)\) for \(0\le s\le1\). Then \(-F'(v)=\frac\eta2\sum_j\omega_j^2\int_0^1s^2\mathrm{sinc}(2\omega_js\sqrt v)\,ds\). Each sinc lies between \(\mathrm{sinc}(2\omega_1d)>0\) and 1. At zero the derivative is \(-C\).

## Limits

The actual variance is \(v/3\). Inverting for \(\delta\) itself loses Lipschitz control at zero. Unknown readout contrast can mimic timing noise. This is a calibrated two-parameter experiment. No check of the broader physical reconstruction.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. A decay amplitude inferred from two calibrated moments would leave the orthogonal transfer spectrum untested.
