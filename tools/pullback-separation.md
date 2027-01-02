---
name: Strict transfer contraction from incompatible pullbacks
does: Turn the failure of two probability lifts to coincide into exponential decay of a geometric mean volume.
use_when: Each branch can expand but near equality in a fiber average would force a common lifted measure.
kind: decay-and-gaps
field: Holomorphic dynamics
status: proved
checked: CHECKED the norm defect and a quantitative separation bound by hand.
source: https://arxiv.org/pdf/2612.37170v1 §3, Lemmas 3.2–3.5 and Prop. 3.1, pp. 8–11
found: 2026-12-28
---

## Statement

PROVED. Let $X$ be a connected compact Riemann surface with smooth positive area form $\omega$ of mass one. A balanced correspondence is an effective analytic curve cycle $\Gamma\subset X^2$ with both projections finite, of the same degree $d\ge2$. Count all branches with multiplicity. Set
$$Lu(x)=d^{-1}\sum_{\tau}\|D\tau(x)\|u(\tau x)$$
almost everywhere over the local forward branches, using the metric of $\omega$. Then $\|L\|_{2\to2}\le1$, strictly if no probability measures $m_1,m_2$ on $X$ have $\pi_1^*m_1=\pi_2^*m_2$ on $\Gamma$. Pullbacks count the full fiber with local degrees. If this incompatibility holds for some iterate $k$, then for the iterated cycle
$$d^{-n}\int_{\Gamma_n}\sqrt{\pi_1^*\omega\,\pi_2^*\omega}=\langle1,L^n1\rangle\le\|L^k\|^{\lfloor n/k\rfloor}$$
with the integral taken on regular branches. The square root is the geometric mean of densities in any common coordinate.

## Why it works

CHECKED refinement. On the graph with law $\pi_1^*\omega/d$, a unit $u\ge0$ lifts to $b=(u\circ\pi_2)\sqrt{\pi_2^*\omega/\pi_1^*\omega}$ of norm one. For $v=Lu\ne0$, $a=(v/\|v\|)\circ\pi_1$ has norm one and $\langle a,b\rangle=\|v\|$. The squares give normalized pullbacks. Thus a uniform lower separation $\delta$ in full variation norm forces
$$\delta\le\|a-b\|_2\|a+b\|_2=2\sqrt{1-\|v\|_2^2}.$$
Positivity suffices to take nonnegative tests. Incompatibility gives positive separation by weak compactness and continuity of finite fiber sums with multiplicities. Branch derivatives multiply under composition.

## Limits

The compactness proof gives no uniform numerical separation for a changing family. An invariant probability with equal lifts destroys the test even if it is singular. I did not check the mating examples.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. For a reversible Wilson slab, uncentered forward and backward lifts already agree at equilibrium. Failed in that form. A possible test is to square centered singular vectors and track their signs on a doubled space. Discarding the signs immediately restores the common law. Any surviving bound still needs to control multiplicity.
