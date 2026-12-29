---
name: Sampling by increments after projective readout
does: Turn measured transitions into exact fresh samples or trace estimators without preparing the zero state each time.
use_when: The measured state is reusable and the transition kernel has a translation symmetry.
kind: construction
field: Quantum sampling
status: proved
checked: Codex checked the conditional law and a tilted-basis counterexample by hand. No device data replay.
source: https://doi.org/10.5281/zenodo.25655039 §II A–B pp. 2–3, equations (1)–(6)
found: 2026-12-26
---

## Statement

PROVED for ideal instruments. Repeat $U=H^{\otimes n}DH^{\otimes n}$ with $H$ Hadamard and $D$ any diagonal unitary. Each computational measurement leaves the recorded basis state exactly. For any known starting bit string $x_0$, the successive increments $x_t\oplus x_{t-1}$ are independent samples with probabilities $|\langle d|U|0\rangle|^2$.

For diagonal $U|r\rangle=e^{i\phi_r}|r\rangle$ in the controlled trace circuit, start control at the previous measured bit $c$, rotate it by $Y_{\pi/2}$, apply controlled $U$, then $Y_{-\pi/2}$ (real) or $X_{\pi/2}$ (imaginary) and read $c'$. Conditional on $r,c$, the sign $(-1)^{c'\oplus c}$ has expectation $\cos\phi_r$ or $\sin\phi_r$. A product of terminal $Y_{\pi/2}$ rotations on the register followed by measurement gives a uniform next $r$, so subsequent unconditional averages estimate the normalized trace.

## Why it works

CHECKED. Conjugating a bit translation by Hadamards turns it into a diagonal sign, which commutes with $D$. Hence the conditional law of the increment is independent of the full past. In the trace circuit the initial control contributes a common $(-1)^c$ to the equatorial Bloch coordinates. Multiplying by the stored sign removes it.

## Limits

A first fixed-register step probes one diagonal entry. Shared readout errors can correlate neighboring increments. Measuring repeatedly in the same basis tilted by $Y_\eta$ gives perfect repeatability but the $X_\theta$ transition probability is $\cos^2\eta\sin^2(\theta/2)$, from the off-diagonal entry after conjugation. Hardware mitigation was only tested.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, direct reset fails. For a pure group convolution the increments are independent. Multiplication by a nonconstant spatial plaquette potential destroys that argument. Check dependence of the normalized next increment on two spatial configurations before attempting a trace calculation.
