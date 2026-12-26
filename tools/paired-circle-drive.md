---
name: Phase-selective pairing of zero-mean drives
does: Keep a tunable pair interaction while cancelling the average linear sensitivity of each oscillator.
use_when: A shared mediator multiplies two responses odd under exchange of the local controls.
kind: construction
field: Quantum control
status: proved
checked: CHECKED by hand here, both harmonics, delay factors and cancellation of derivatives in the averaged model.
source: https://arxiv.org/pdf/2612.39892 §II, equations (4), (10)–(13) and Figure 3, pp. 4–7
found: 2026-12-26
---

## Statement

**PROVED within the leading model.** For two devices \(i=p,q\) let
\(\kappa_i(x,y)=c_i[(x-b_i)^2-(y-b_i)^2]/2\).
Drive \((x,y)=A_i(\sin t_i,\cos t_i)\), with \(t_p=t,t_q=t-\delta\), averaging uniformly over one period. Write \(a_i=c_i A_i^2/2,\ d_i=c_i b_i A_i\). Then
\[
\langle\kappa_i\rangle=0,\qquad
\langle\kappa_p\kappa_q\rangle=\tfrac12a_pa_q\cos(2\delta)+d_pd_q\cos\delta .
\]
For any \(C^1\) local frequency \(w_i\) even under simultaneous reversal of both controls near the circle, its period average is stationary under a small constant displacement at zero displacement. Exchange symmetry alone suffices for displacements along \((1,-1)\).

## Why it works

**CHECKED.** Expand to \(-a_i\cos 2t_i-d_i(\sin t_i-\cos t_i)\). Orthogonality removes the mixed frequencies. The half-turn pairs opposite gradients, while exchange pairs opposite directional derivatives. This lets a bilinear mediator sense a common harmonic while a linear probe sees zero.

## Limits

**ARGUED.** The product itself need not be stationary against offsets. Actual exchange also involves time-dependent basis tilts. The paper takes the drive slow relative to the qubit frequency and fast relative to exchange. I did not verify the microscopic coefficients, rotating-wave error or simulations.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no use seen.** The same bilinear signal survives for scalar commuting controls. A zero single-source mean provides no suppression of a two-source response.
