---
name: A capacity cutoff for a wave flux remainder
does: Improve an energy-size error to a little-oh boundary pairing at a shrinking planar hole.
use_when: A singular field has been subtracted but the energy bound on its remainder is only of leading order.
kind: bound
field: Inverse wave problems
status: proved
checked: Assistant checked Green’s sign and logarithmic cutoff energy by hand
source: https://arxiv.org/pdf/2612.36980 §5 Thm 5.3 pp. 11–13 and Lemma 5.8 eq. (5.39) pp. 15–16
found: 2026-12-29
---

## Statement

PROVED (sufficient regularity version of the remainder step). In a bounded smooth planar domain remove \(B_\epsilon=z+\epsilon\omega\), with \(\omega\) smooth bounded containing 0 and \(z\) interior. Write \(n\) outward from the hole and \(\rho=1/|\log\epsilon|\). On \(0<t<T<\infty\) assume \(r=r_\epsilon\in H^2_tL^2_x\cap L^2_tH^2_x\) with zero initial position and velocity,
\[
 r_{tt}-\Delta r=\rho f_\epsilon,\qquad \sup_\epsilon\|f_\epsilon\|_{L^2_{t,x}}<\infty,\qquad \|r\|_{L^2_tH^1_x}=O(\rho).
\]
For fixed \(v\) of the same regularity on the unpunctured domain, vanishing with its time derivative at \(T\), and \(v,\nabla v\) bounded in a fixed neighborhood of \(z\) uniformly in time,
\[
 \int_0^T\int_{\partial B_\epsilon}v\,\partial_n r\,ds\,dt=o(\rho).
\]
The pairing is bilinear. Conjugate the solution and forcing together if needed.

## Why it works

CHECKED. Set \(\delta=\epsilon^{1/4}\). Use a cutoff equal to one through radius \(\delta^2\), zero from \(\delta\), linear in log radius between. Its squared Dirichlet norm is \(2\pi/\log(1/\delta)\). For \(\psi=v\) times this cutoff, \(\|\psi\|_2+\|\nabla\psi\|_2+\|\psi_{tt}\|_2=o(1)\) by this formula and absolute continuity of the fixed \(L^2\) integral. Twice integrating in time and once in space gives the flux as \(\int(\rho f_\epsilon\psi-r\psi_{tt}-\nabla r\cdot\nabla\psi)\). The domain normal on the hole is \(-n\).

## Limits

ARGUED. This estimates a pairing, not the normal derivative norm. Moving probes may concentrate. I did not verify the uniform wave resolvent and liftings that supply the input energy estimate for the paper's complex Robin problem.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested for a codimension-two defect. Test the transverse logarithmic cutoff only after subtracting the leading flux. A seam of codimension one has nonvanishing capacity. A probe growing like the square root of the cutoff logarithm can already use up the gain.
