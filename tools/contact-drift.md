---
name: First variations at norm-preserving products
does: Reduce a uniform short-time exponential bound for long products to testing limiting first variations at contacts.
use_when: Fast factors are nonexpanding but many resets can occur before physical time advances.
kind: decay-and-gaps
field: Switched dynamical systems
status: proved
checked: Codex checked the contact compactness argument, including necessity for the limiting rate.
source: https://hexagonmath.org/2612.08233v1 §4, first variations, uniform expansion and short-word bound
found: 2026-12-26
---

## Statement

PROVED (short physical time step, in abstract form). In a fixed finite-dimensional real normed space with norm $N$ take matrices indexed by words of lengths $S>0$. Assume $\|U_w\|\le1$, $\sup\|D_w\|<\infty$ and
$$Y_w(\epsilon)=U_w+tD_w+O(t^2),\qquad t=\epsilon S,\quad 0<t\le1,$$
uniformly in the word. For every limit $(U,D)$ along $S\to\infty$ require $pDx\le b$ whenever $N(x)=N^*(p)=pUx=1$. For each $r>b$ some $S_0,h>0$ give $\|Y_w(\epsilon)\|\le e^{rt}$ throughout $S\ge S_0,\ 0<t\le h$.

## Why it works

CHECKED. A violating sequence with $S\to\infty,t\to0$ has maximizing unit vectors and duals. Extract simultaneous limits. The zeroth term forces contact. Dropping $(pU_wx-1)/t\le0$ gives $r\le pDx$, impossible. Conversely a uniform bound at rate $r$ forces $pDx\le r$ by first taking word limits against fixed $x,p$ at fixed $t$, then $t\downarrow0$.

PROVED. For completed dwells $R_i e^{s(F_i+\epsilon G_i)}$ take $D_w=Y'_w(0)/S$. Bounded intervening fast products, including needed partial dwells, bound the ordered $j$-insertion integral by $K^{j+1}S^j/j!$ when each cut costs at most $K$ including generator factors. This supplies the uniform remainder independently of reset count.

## Limits

ARGUED. Zero fast growth exponent does not ensure power boundedness. The paper exhibits a shear accumulating order-one errors at vanishing physical time. Neither a prefactor above one per word nor cutoff-dependent compactness suffices. I did not verify the full switching classification or oscillation examples.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — open diagnostic. In the scalar route test a proposed finite boundary representation for lossless centered directions before seeking contraction under blocking. Demand a fixed norm, insertion remainder uniform in mesh, and strictly negative drift at every contact including degenerate eigenspaces. A persisting neutral contact or growing dimension without compactness kills this test. The drift must distinguish commuting from noncommuting color modes. Even a norm estimate needs a trace-tail bound.
