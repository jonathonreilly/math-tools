---
name: Matching lifetime bounds from boundary loss and observability
does: Turns a boundary observation inequality and a weakly visible orbital into opposite bounds on contraction time.
use_when: Damping acts on a small subspace and the generator may be far from normal.
kind: decay-and-gaps
field: Spectral theory of dissipative systems
status: proved
checked: Codex checked the squared loss time, resolvent estimate and time-window convolution
source: https://arxiv.org/pdf/2612.36939v1 Appendix E.1 and E.3, pp. 13–14
found: 2026-12-28
---

## Statement

PROVED for a rank-one loss, CHECKED for an orthogonal projection \(P\) in finite dimension. Take self-adjoint \(H,\ a>0,\ T(t)=e^{(-iH-aP)t}\). If \(Hu=Eu,\ \|u\|=1\), then for any isometry \(Q\)
\[
 \|u^*T(t)Q\|\ge\|Q^*u\|-\|Pu\|\sqrt{at/2}.
\]
Suppose also that for every real \(s\) and vector \(x\), with \(y=(s-H+iaP)x\),
\(\|x\|\le M(\|Px\|+\|y\|)\).
Then \(B=\sup_{s\in\mathbb R}\|(s-H+iaP)^{-1}\|\le 2M+M^2/a\) and \(\|T(t)\|\le\sqrt3 B/t\) for \(t>0\).

## Why it works

CHECKED. Integrate \(d\|T(t)f\|^2/dt=-2a\|PT(t)f\|^2\). Duhamel against the closed eigenvector and Cauchy–Schwarz give the lower bound. For the upper bound \(a\|Px\|^2\le\|x\|\|y\|\) by imaginary parts. Absorb \(M\sqrt{\|x\|\|y\|/a}\) by Young's inequality. There is no undamped eigenvector, so the causal propagator is integrable. Convolving it with \(1_{[0,t]}(r)T(r)x\) yields \(\min(r,t)T(r)x\) for \(r\ge0\). Plancherel bounds its squared integral by \(B^2t\|x\|^2\), while contraction gives at least \(t^3\|T(t)x\|^2/3\). Iterate at \(4B\).

## Limits

The observation constant is the hard input. An operator norm bound costs an additional dimension factor in the squared Hilbert–Schmidt norm. No random determinant estimates, level statistics or Lyapunov rates were replayed.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Untested as an obstruction to a proposed auxiliary dissipative comparison. Look for a closed mode with exponentially small projection on the chosen boundary. If present it survives for inverse squared overlap time. Physical Euclidean transfer has not been identified with this dissipative evolution.
