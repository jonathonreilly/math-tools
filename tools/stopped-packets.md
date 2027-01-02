---
name: Stopping wave packets by the input norm
does: Accumulate coherent output at selected times while keeping the critical Bessel derivative uniformly small.
use_when: An endpoint example needs both a bounded input and large values on almost every point of an interval.
kind: counterexample
field: Harmonic analysis
status: proved
checked: CHECKED phase correction, packet scaling and last safe index estimate by hand.
source: https://arxiv.org/pdf/2612.37186v1 §3.2, Prop. 3.11, pp. 28–30, Eqs. (3.26)–(3.31)
found: 2026-12-28
---

## Statement

PROVED. On $\mathbb R$ set $0<\alpha<1$, $U_t=e^{it|D|^\alpha}$, $J=(1+D^2)^{1/2}$, $D=-i\partial_x$. For $L\ge1$, $0<a<1/4$, $0<\epsilon<1$, integer $n\ge1$, one can find a real Schwartz $P$ and a finite-valued rational time choice $T(x)\in[a,2a]$ such that $\Re U_{T(x)}P(x)\ge1$ on $[-L,L]$ except a set of length $\le\epsilon$, with
$$\|J^{\alpha/6}P\|_2+\|J^{\alpha/6}P\|_\infty\lesssim_\alpha a^{-1/6}\sqrt{(L+1)/(n\epsilon)}.$$

## Why it works

Use successively much larger frequencies $N$, $R=aN^\alpha$, $\lambda=R^{1/3}$, $h=\lambda/N$, $r=\lambda h$, $v=\alpha N^{\alpha-1}$. Where the preceding rational time is constant $\sigma$ and the preceding Bessel derivative is below $A=C_\alpha a^{-1/6}\sqrt{n(L+1)/\epsilon}$ in modulus, trim each end by $10av$ and tile by length-$r$ children. At center $X$ back-propagate by $\sigma$ the packet $e^{iN(x-X)}\check\chi((x-X)/h)$ for a smooth tiny frequency bump normalized to value one at the origin in physical space. Add the conjugate.

CHECKED. At time $\sigma-(x-X)/v+\delta N^{-\alpha}$ choose $|\delta|\le\pi$ to cancel the carrier modulo $2\pi$. Residual linear phase is $\alpha\delta/\lambda$, quadratic size $O_\alpha(1)$. The old sum changes negligibly and times can be made rational. PROVED separation suppresses other children, and at zero time stationary phase costs $R^{-1/6}$, canceling the frequency cost. New derivative increments are summably small where the old derivative exceeds $A+1$. After the last safe index allow one full increment and sum the rest. Lacunarity makes all partial derivatives smooth low-pass cuts of the final sum, so the maximal inequality and orthogonality bound the discarded set. On the retained children the real output reaches at least $n/3$. Scale by $3/n$.

## Limits

The shrinking displacement $av$ uses $\alpha<1$. I did not check every oscillatory error or the positive maximal estimates.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. Coherent oscillation is absent from positive Euclidean time evolution.
