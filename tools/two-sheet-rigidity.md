---
name: Two-period rigidity from a protected quadratic response
does: Detect a time profile up to twice a sampling period using Fourier tails of its first and ordered second responses.
use_when: Symmetry removes arbitrary direct second-order corrections from a particular observed component.
kind: rigidity
field: Maxwell evolution and harmonic analysis
status: proved
checked: Codex checked the time ordering, flat-endpoint argument and three-sheet construction. The angular coefficients and canonical field reduction were not independently rebuilt.
source: https://doi.org/10.5281/zenodo.25643620 Theorem 1 and Lemma 1, §§1–5, pp. 1–5
found: 2026-12-28
---

## Statement

**PROVED.** For $P>0$ let $h$ be smooth, real and supported on an interval of length $T$. Set $F(t)=\int_{-\infty}^t h$ and $c=\int h$. Suppose the Fourier transforms of $h$ and $h(2F-c)$ vanish at $2\pi n/P$ for all sufficiently large $|n|$. Then $T\le2P$ forces $h=0$. For any $T>2P$ one can even kill every sample of both functions with $h\ne0$. The first test alone gives the analogous threshold $P$.

**PROVED in the source.** For free Maxwell fields on the round three-sphere of curvature $K>0$, $P=\pi/\sqrt K$. Take common static collars and a smooth Lorentzian perturbation whose first spatial variation in an invariant orthonormal frame is $h(t)Q$ with fixed nonzero real symmetric trace-free $Q$, and zero first lapse and shift variations. Vanishing anomalous mode coefficients through second order implies these tests with cutoffs $|n|\ge3,5$ respectively, even with spatially varying second metric corrections.

## Why it works

**PROVED.** Average over the spectator rotation group. Direct local second variations have angular ranks at most two. Two rank-two insertions can reach weight change four. For orbital $j\ge2$, the transition from $(j-1,j-3)$ to $(j+1,j+1)$ isolates the square of a highest component after rotating $Q$. The paper verifies that the two intermediate contributions add. **CHECKED.** In the ordered integral over $t>s$, the difference $e^{i\omega t}-e^{i\omega s}$ against $h(t)h(s)$ gives exactly the transform with multiplier $F-(c-F)$.

**CHECKED.** Pad to $[0,2P]$. On $[0,P]$ put $u=F(t),v=F(t+P)$. Finite Fourier tails after periodization make $(u+v)'$ and $(u^2+v^2)'-c(u+v)'$ analytic. Hence $uv$ is analytic and flat at zero, so vanishes. A nonzero analytic sum has only finite-order zeros, across which smooth sheets cannot swap. If $u$ carries the sum, flatness at zero kills it. If $v$ carries it, the join at $P$ does. On one sheet just use analyticity of $h$.

For three sheets move on $\sum f_i=\sum f_i^2=1$ from $(0,1,0)$ to $(1,0,0)$ along a smooth arc stationary near both ends, varying only within width $w<\min(P,T-2P)$. Concatenate the three components on successive periods as $F$, extending by zero. Endpoint values and derivatives match, $c=0$, and differentiation kills both periodizations. For the field example the paper realizes a linear canonical coefficient $G=I+\epsilon hQ$ by spatial metric $G/\det G$ at unit lapse and zero shift.

## Limits

**CHECKED.** Analyticity of the folded moments and flat ends are essential to this proof. The conclusion concerns perturbative coefficients mode by mode, with no common high-frequency remainder bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), untested as a diagnostic.** To separate a double insertion from local counterterms first decompose both under the actual lattice symmetries. If the same representation occurs in the counterterms the projection fails. No equally spaced interacting spectrum is available here for the Fourier step.
