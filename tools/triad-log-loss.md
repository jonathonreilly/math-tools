---
name: Separated triads detect logarithmic endpoint losses
does: Determine the least logarithmic weight compatible with a vanishing multiplier difference.
use_when: A nonlinearity vanishes at an endpoint for each fixed frequency but a uniform estimate is needed.
kind: counterexample
field: Harmonic analysis
status: proved
checked: Codex checked the six-term symmetrization, growth and order of limits.
source: https://hexagonmath.org/2612.08235v1 Appendix A, sharp logarithmic loss theorem and six-frequency test
found: 2026-12-26
---

## Statement

PROVED. On the $2\pi$ torus in two dimensions let $\theta$ be smooth, real, mean zero and solve $\theta_t+(J\nabla\Lambda^{\alpha-2}\theta)\cdot\nabla\theta=0$, with $J$ a positive quarter turn and $\Lambda$ multiplier $|k|$. Write $a_k$ for area-normalized Fourier coefficients, $W_k=(1+|k|^2)^m$, $m\ge2$ integral, $L(x)=1+\log(1+x^2)$, $E_B=\sum W_k B(|k|)|a_k|^2$, $A=\sum|k|^\alpha |a_k|$. For $1<\alpha\le2$,
$$|E_1'|\le4^m(2-\alpha)A E_L.$$
No fixed radial $B=o(\log x)$ substitutes for $L$, even up to a constant for a one-sided upper bound at fixed $0<t<S$ on solutions smooth through $S$, uniformly near $2$ from below.

## Why it works

CHECKED. With $\delta=2-\alpha$, $M_k=|k|^{-\delta}$, summing the six permutations of a zero-sum triad gives
$$C=(p\wedge q)[(W_r-W_q)(M_p-M_q)+(W_q-W_p)(M_r-M_q)].$$
The ordered sum for $E'_1$ has factor $1/3$. For $x=|p|\le y=|q|\le z=|r|$, use $z-y\le x$, $W_r-W_q\le(4^m-1)xW_q/y$ and $M_p-M_q\le\delta x^{-\delta}\log(y/x)$. The other difference is at most $\delta x y^{-1-\delta}$. Split the high pair by squares. Conversely choose $p=(1,0),q=(n,n),r=-p-q$ and coefficients $1,W_q^{-1/2},W_q^{-1/2}$ and their reflections. The derivative is $4C/W_q$. Since $n(W_r/W_q-1)\ge m$, for $\delta\log y\le1$ it is at least $\delta(2m\log y-4)$ while $A,E_1$ stay bounded. PROVED. Time reversal with sign change and amplitude rescaling place these data at the desired time.

## Limits

ARGUED. Frequencies are chosen before the endpoint distance. This tests an instantaneous norm estimate. I did not check the whole local existence theory or the infinite cascade.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — untested diagnostic for any proposed small-coupling estimate using differences of fractional powers. Test a fixed low mode and two opposite high modes with noncommuting colors before removing the cutoff. A growing logarithm after symmetrization kills a uniform unweighted version. No such Wilson multiplier identified.
