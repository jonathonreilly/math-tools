---
name: Isolating a unique shear collision by field span
does: Lose exactly one projected value by separating one pair of layers from every competing height difference.
use_when: A distinguished gap has a different algebraic relation to all other gaps.
kind: construction
field: Incidence geometry
status: proved
checked: CHECKED the cross-row span, extremal tie break and exclusion algebra by hand.
source: https://github.com/lfalive/math-papers/blob/25dc1ff66065e4825174b8f8cdf7b82e1fd06e08/paper/odd-projections/paper.pdf Theorem 5, pp. 6–7
found: 2026-12-28
---

## Statement

PROVED. Let $Y=\bigcup_{u\in K}A_u\times\{u\}$ be finite with distinct real heights and nonempty real rows. Let $X(B)$ be the span of differences over a subfield $F\subset\mathbb R$, $X=X(\bigcup A_u)$. Fix $k\ne l$, $\Delta=l-k$, $t\ne0$. For every distinct $u,v$ other than the pair $\{k,l\}$ require $t(u-v)=\Delta(c+td)$ for some $c,d\in F,\ c\ne0$. If $X(A_k\cup A_l)\not\subseteq tX$, some $r\ne0$ gives $|\{x+ru:(x,u)\in Y\}|=|Y|-1$.

## Why it works

CHECKED. Translate all rows into $X$. Cross-row differences span the distinguished space. Choose an $F$-linear functional vanishing on $X\cap tX$ and positive on some such difference. Maximize it in row $k$, breaking ties upward in real order to get $b$. Minimize in row $l$, breaking ties downward to get $a$. Then $z=b-a$ is realized uniquely across these rows and is outside $tX$. Set $r=z/\Delta$. Any other collision forces $t(y-x)=z(c+td)$ and $z=t(y-x-dz)/c\in tX$, impossible.

## Limits

ARGUED. A generic difference outside the span need not be unique. Both tie breaks matter. Equal repeated gaps can violate the hypotheses.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen.
- Odd projections in three dimensions (2026-12-28) · PROVED for even-sized planar images meeting the test, including unequal layers.
