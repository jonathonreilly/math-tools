---
name: Two exponential averages bounding an instantaneous deficit
does: Obtain a pointwise lower bound from growth between two averaged positive spectral deficits.
use_when: An average alone could hide exceptional times when many oscillations return at once.
kind: bound
field: Quantum transport
status: proved
checked: Codex checked the scalar kernels and the small-frequency extremum.
source: Hexagon 2612.05921v1 [Appendix G, (G23)–(G25), Lemma 5](https://hexagonmath.org/pdf/2612.05921v1#page=36)
found: 2026-12-22
---

## Statement

PROVED. Let $\nu$ be a finite positive measure on $\mathbb R$, $b\ge0$, $D(t)=b+\int(1-\cos(t\omega))d\nu(\omega)$, and $A(T)=\int_0^\infty e^{-v}D(Tv)\,dv$. At $0<t\le T$, $L\ge1$,
$$D(t)\le4A(T),\qquad A(LT)-2A(T)\le2(L^2-2)_+(T/t)^2 D(t).$$
For $L>\sqrt2$ the second coefficient is optimal for positive mixtures. Use the same frequency measure in both averages.

## Why it works

CHECKED. Averaging replaces the cosine deficit by $h(u)=u^2/(1+u^2)$ for $u=T|\omega|$. For $u\ge1$, $4h\ge2$ and $h(Lu)-2h(u)\le0$. Below one, with $x=t|\omega|$, use $x^2/[2(1+u^2)]\le1-\cos x\le u^2/2$. The lower estimate follows from the fourth-order Taylor bound. The difference is
$$\frac{u^2(L^2-2-L^2u^2)}{(1+L^2u^2)(1+u^2)}.$$
The constant contributes $-b$. A single frequency tending to zero at $b=0$ saturates the lower-bound comparison. The paper makes the later average large at the same spatial frequency where the earlier one is small.

## Limits

Signed frequency weights invalidate pointwise comparison. A positive lower bound requires actual growth by a factor exceeding two. I did not check the imported resolvent estimates that produce this growth.

## Tried on

- **Yang–Mills (2026-12-22)** CHECKED adaptation. For $D_E(t)=b+\int_{[0,\infty)}(1-e^{-tE})\,d\nu(E)$ under the same positivity and finiteness hypotheses, define $A_E$ by the same average. With $u=TE$ the averaged kernel is $u/(1+u)$. Since $v/(1+v)\le1-e^{-v}\le\min(1,v)$ for $v\ge0$, one gets $(t/T)A_E(T)\le D_E(t)\le2A_E(T)$. Also $A_E(LT)\le L A_E(T)$, hence $A_E(LT)-2A_E(T)\le(L-2)_+(T/t)D_E(t)$, sharp for $L>2$ as a single positive energy tends to zero with $b=0$. ARGUED, direct gap test fails. The same bounds hold with energies accumulating at zero.
- **Anderson delocalization (2026-12-22)** ARGUED, open. To exclude returns at a specified sequence of times, look for two-scale growth of a spatial Fourier deficit at a common wave number. Growth concentrated at different wave numbers across scales does not yield this test.
