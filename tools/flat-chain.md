---
name: Prescribing the fixed fraction of double negation
does: Realizes each possible nontrivial fixed-point count on a bounded finite BCK algebra.
use_when: You need to vary the population of nonregular elements without changing the regular chain.
kind: construction
field: Algebraic logic
status: proved
checked: CHECKED by Codex — checked the mixed identities by projection and counted the fixed elements.
source: https://hexagonmath.org/2612.09636v2 §2, algebra theorem and counting corollaries
found: 2026-12-28
---

## Statement

PROVED. For $2\le k\le n$ integers, take the truncated subtraction chain $0,\dots,k-1$ and add $n-k$ incomparable atoms above zero and below all positive chain points. Use $x*y=(x-y)_+$ on the chain. On atoms and zero put $x*x=0$ and $x*y=x$ for distinct arguments. A positive chain element minus an atom is unchanged, and an atom minus a positive chain element is zero. With $T=k-1$ and $\neg x=T*x$, exactly $k$ elements satisfy $\neg\neg x=x$.

## Why it works

CHECKED. Define $u\le v$ by $u*v=0$, giving the indicated partial order with top $T$. The zero and diagonal identities hold directly. For a chain left operand, collapsing atoms to zero computes $x*y$ exactly. Thus $(x*y)*(x*z)\le z*y$ and $x*(x*y)\le y$ follow by truncated subtraction since collapsing the right side only lowers it. For an atom $x$, the first left side can be nonzero only if $y$ fails to dominate $x$ while $z$ dominates it. Then $z*y\ge x$. The second left side can only equal zero or $x$, the latter when $x\le y$. These are the BCK identities. Double negation fixes the chain and sends every extra atom to zero.

## Limits

The notation here uses chain labels first. Both endpoints are always fixed. Double numerator and denominator to realize fractions with numerator one. I did not replay the source Lean project.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen for the gap.
