---
name: Recovering optimal invariant effects from a fluctuation algebra
does: Identify a limiting testing advantage by bounding weak limits and lifting generators through exact invariants.
use_when: Optimizers vary with system size and the twirled states have no useful common norm limit.
kind: comparison
field: Quantum statistics
status: proved
checked: CHECKED by Codex (checking the two canonical pairs and the bounded effect approximation).
source: https://hexagonmath.org/2612.07468v1 §§1–3, converse and attainment
found: 2026-12-27
---

## Statement

PROVED (spin instance). Three labelled spin-$j$ highest-weight coherent states point along $x,y,u\cos(h/\sqrt j)\pm z\sin(h/\sqrt j)$ in an orthonormal frame with $u=(x+y)/\sqrt2$, fixed $h>0$, $2j$ a positive integer. Apply a single common Haar rotation, unknown to the receiver. With equal priors, as $j\to\infty$ the optimal error tends to
$$\tfrac12-\tfrac14\|\sigma_+-\sigma_-\|_1,\qquad
\sigma_\pm=D(\pm ih/(2\sqrt c))\,\tau\, D(\pm ih/(2\sqrt c))^*,$$
where $c=(2+\sqrt2)/\sqrt{12}$, $r=(1-c)/(1+c)$, $\tau=(1-r)\sum_{k\ge0}r^k|k\rangle\langle k|$, $D(a)=\exp(ad^\dagger-\bar a d)$ for one oscillator with annihilator $d$.

## Why it works

Embed level $j-k$ as $k$. On the finite oscillator core the scaled transverse components in the in-plane tangent and vertical directions tend to $q_i,p_i$ with vacuum variances $1/2$. Norm-convergent inputs let one take weak limits of optimal effects. Strong convergence of rotations and adjoints forces commutation with the limiting collective fields. Compress the antisymmetric first-two-spin mode in its common vacuum. In the remaining plane, writing $b=1/\sqrt2$, the nuisance fields have directions $g=(b,b,1)$ in position and $l=(1,1,1)$ in momentum. CHECKED. $v=(-1,-1,2)/\sqrt6$ and $w=(-b,-b,1)/\sqrt2$ satisfy $v\cdot l=w\cdot g=0$, $v\cdot w=c$. Thus $(q_v,p_w)/\sqrt c$ is a canonical pair of variance $1/(2c)$ and shifted momentum $\pm h/\sqrt{2c}$.

For attainment lift its generators by $(J_2-J_1)\cdot J_3/(\sqrt{3c}j^{3/2})$ and $J_1\cdot(J_2\times J_3)/(\sqrt{2c}j^{5/2})$. CITED Kaplansky density. CHECKED. For each fixed self-adjoint sum of unitary words the coefficient sum bounds all norms, so continuous clipping of the rescaled sum to $[0,1]$ preserves strong convergence and yields legal effects. Only then decrease the approximation error.

## Limits

Both the commutant upper bound and lift are needed. No check of numerical truncation or finite-spin convergence rate. A single total-spin measurement discards information.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, open as a density test for the S3 field extension. Identify the commutant on reconstructed states, then try lifting bounded words via gauge-invariant loops. Stop if a nonzero orthogonal sector is invisible to all proposed generators. A finite list of scalar observables supplies no density theorem.
