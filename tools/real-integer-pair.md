---
name: Norm rounding for totally real integer pairs
does: Inject all pairs of totally real algebraic integers into one with a monic polynomial in the second coordinate.
use_when: Every archimedean embedding is real and all coordinates are integral.
kind: algebraic
field: Diophantine representation
status: proved
checked: Codex by hand, the pointwise separation and conjugation argument
source: https://hexagonmath.org/2612.08156v1 §3 three shifts and the pairing lemma following the cover
found: 2026-12-26
---

## Statement

PROVED. For integers $A>0,C\ge100$ divisible by 10, write $r=Ae,\ B=C+r^2+x^2,\ J=B^3+rB+x$. The function $J$ is injective on ordered pairs of totally real algebraic integers across all finite degrees. If $e$ is an ordinary integer and $x$ totally real algebraic with $J(e,x)\in\mathbb Z$, then $x\in\mathbb Z$.

## Why it works

CHECKED. Compare two equal values at each embedding of a common totally real field. With $R=\max(B,B')$, the cube difference gives $|B-B'|\le2(R^{3/2}+R^{1/2})/R^2<1$. A nonzero algebraic integer cannot satisfy this at every embedding by its norm. Now $|r-r'|\le 2/\sqrt{B}<1$ at every embedding, so $r=r'$, then $x=x'$. In the last assertion monicity makes $x$ integral and injectivity on conjugates makes it rational.

## Limits

Denominators or nonreal conjugates destroy this proof. The pairing does not need the abc hypothesis used later in the paper. I did not check the external height input for that later application.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Small real continuous differences have no discrete norm obstruction.
