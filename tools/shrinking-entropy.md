---
name: Recovering global energy by shrinking an entropy cutoff
does: Turn uniform truncated balances into decay and a tail estimate without integrable initial mass.
use_when: Energy could spread to infinity with vanishing amplitude but the flux admits a family of entropy truncations.
kind: decay-and-gaps
field: Viscous shock stability
status: proved
checked: CHECKED by Codex by a two-limit argument and the small-amplitude cone calculation
source: https://arxiv.org/pdf/2612.40865 Lemma 5.3, (5.8)–(5.13), pp. 36–39
found: 2026-12-26
---

## Statement

PROVED in a viscous system, CHECKED abstract version. Let $W(t)\in L^2(X;\mathbb R^m)$ at every $t\ge0$ with $\|W(t_n)\|_\infty\to0$ along $t_n\to\infty$. Suppose measurable densities $E,\eta_A$ on $X\times\mathbb R^m$, $A>0$, satisfy $c|v|^2\le E(x,v)\le C|v|^2$, $|\eta_A(x,v)|\le C\min(|v|^2,A|v|)$, $\eta_A=E$ when $K|v|\le A$, with fixed positive $c,C,K$. If for $0\le s<t$ and all $A$
$$\left|\int_X\eta_A(x,W(t))-\int_X\eta_A(x,W(s))\right|\le\int_s^t B(r)\,dr,\qquad 0\le B\in L^1(0,\infty),$$
then $c\|W(s)\|_2^2\le\int_s^\infty B$.

## Why it works

CHECKED. First send $A$ to infinity at fixed times to get the full balance inequality. Next take $A_n=K\|W(t_n)\|_\infty+1/n$. At $t_n$ it gives full energy, at fixed $s$ the earlier truncated integral tends to zero by quadratic domination. Hence the limsup energy at $t_n$ is at most the tail after any $s$, thus zero. Use the full balance backward.

PROVED construction. For a smooth decreasing pressure with $p'<0$ on a compact volume interval, solve $\eta_{zz}=-p'(b+z)\eta_{ww}$ in the state variables with datum at $z=0$ of zero normal slope and second $w$ derivative a smooth cutoff equal to one on $[-A,A]$ and zero outside $[-2A,2A]$, value and first derivative zero at the origin. Bounded wave speed gives agreement with the mechanical entropy on $|w|+\sup\sqrt{-p'}\,|z|\le A$. Uniform second derivatives come from integrating the differentiated characteristic system.

## Limits

ARGUED. The error bound must be uniform in $A$ and both signs are used. A constant-energy spreading profile on $\mathbb R$ of height $t^{-1/2}$ and width $t$ shows that small amplitude alone fails. I did not verify all PDE error estimates.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct gap estimate. The full backward inequality is essential and such a bound by an integrable tail with uniform rate is missing for the Wilson trace. Potential application to long-time stability of composite waves with nonintegrable perturbations.
