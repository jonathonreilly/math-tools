---
name: Circular comparison with a sharp signed-area remainder
does: Bound ordered area at a fixed endpoint and control the squared distance to the matching rotating velocity.
use_when: A second noncommutative coefficient contains a chord penalty and the signed area of earlier against later increments.
kind: bound
field: Quaternionic analysis
status: proved
checked: CHECKED the mixed term, Fourier bound, chord cancellation and a large-rotation obstruction.
source: https://arxiv.org/pdf/2612.40382v1 §§2–4.1, (2.2), Lemmas 3.1–3.2 and (4.1), pp. 5 and 9–11
found: 2026-12-26
---

## Statement

**PROVED.** For $u\in L^2([0,1],\mathbb R^2)$ let $y(t)=\int_0^t u$, $d=|y(1)|$ and $A(u)=\int_0^1\det(y,u)\,dt$ (twice the signed area closed by the chord). Write $R$ for positive quarter-turn. For $0<\theta<2\pi$ choose
\[
w=\frac{e^{-\theta R/2}y(1)}{\sin(\theta/2)/(\theta/2)},\qquad u_0(t)=e^{\theta tR}w.
\]
Then
\[
\frac{\|u\|_2^2}{\theta}-A(u)-\frac{d^2}{2}\cot(\theta/2)
\ \ge\ \left(\frac1\theta-\frac1{2\pi}\right)\|u-u_0\|_2^2 .
\]
At a closed endpoint separately, $A(u)\le\|u\|_2^2/(2\pi)$, attained by a one-turn positive rotation.

## Why it works

**CHECKED.** The choice of $w$ matches the chord. For $u_0$, $A=|w|^2(\theta-\sin\theta)/\theta^2$, giving zero on the left. With $\delta=y-\int_0^\cdot u_0$, both endpoints vanish. The mixed area is $2\int\det(\delta,u_0)=2\int u_0\cdot\delta'/\theta$ by parts. Only the mean-zero velocity $\delta'$ remains. In complex notation its area is $\sum_{k\ne0}|\widehat{\delta'}(k)|^2/(2\pi k)$ by Parseval. The $k=1$ mode gives the sharp remainder. Reversing orientation handles negative area.

**PROVED.** In the source, the ordered quaternionic coefficient projected along a unit imaginary axis has an area term because $\Im(pq)=p\times q$ for imaginary quaternions. For a projection contributing $-Lr d^2+2LsA$, $L>0$, $r=-\cos x$, $s=\sin x$, $0<x<\pi$, choose $\theta=2x$. The unknown chord coefficient becomes $-L(r+s\cot x)=0$. This choice is the useful step when the endpoint is free.

## Limits

This bounds one projected signed area. The estimate is an upper bound and alone gives no probability of producing area. At a full turn the chord map is singular. The paper's joint vector constraints can require larger angles. I did not check the global control representation or the entire coefficient-body classification.

## Tried on

- **CHECKED — Yang–Mills (2026-12-26).** For planar Lie algebra velocities with zero integral, ordered area is the first possible imaginary term in SU(2) transport. Even a circle saturating the inequality can exponentiate to identity. A bounded small-energy variant and an explicit test of common-axis motion are in the reading ledger. **ARGUED** try the statistic on fixed physical blocks after alignment. Uniform mass and a bridge to the transfer operator are open.
- **ARGUED — higher Krzyż coefficient problems (2026-12-26).** Projected area handles the second ordered integral. Test words with the same first two integrals but different third iterated integrals before proposing closure at the next order.
