---
name: Recovering a two-axis walk from crystal string lengths
does: Exchange either pair of opposite boundary distances while preserving the entire step-class word.
use_when: Walk increments are the two fundamental three-letter crystals of type A2.
kind: counting
field: Lattice walks
status: proved
checked: CHECKED by Codex (substituting both inverse tableaux and checking all interlacing inequalities).
source: https://hexagonmath.org/2612.07474v1 §§1–3, component lemma and explicit involutions
found: 2026-12-27
---

## Statement

PROVED. Fix an arbitrary class word $t$. A step in class 1 is N, SE or W, and in class 2 is E, NW or S (diagonal steps have unit coordinate increments). Subtract each coordinate minimum, including endpoints. Write $(a,b),(c,d)$ for the new endpoints. If $N_t(p,q)$ counts quadrant walks from zero to $(q,p)$, the number with these four distances is
$$
\sum_{i=0}^{\min(b,c)}N_t(a+d+i,b+c-2i)
+\sum_{j=1}^{\min(a,d)}N_t(a+d-2j,b+c+j).
$$
There are commuting involutions swapping $a,d$ and $b,c$ separately.

## Why it works

Match positive to later negative increments as parentheses separately for $y,x$, ignoring zeros. In the chains N–SE–W (edge colors 1,2) and E–NW–S (2,1), apply the predecessor at the last unmatched minus of the given color, or the successor at the first unmatched plus. CITED type $A_2$ crystal decomposition identifies each component with one highest walk from zero to $(q,p)$ and tableaux of shape $(p+q,q)$.

CHECKED. For a requested quadruple choose the unique branch matching $(p,q)$, set $Y=c-i$ in the first or $Y=c$ in the second, $Z=Y+d,X=Z+b$. The slacks $X-q,p+q-X,q-Y$ are $(d+i,a,b-i)$ or $(d-j,a-j,b+j)$. The tableau word $3^{p+q-X}2^{X-Z}1^Z3^{q-Y}2^Y$ (letters N, SE, W in numerical order) gives exactly the requested unmatched counts. Raise this word to its highest element and undo those colors in reverse from the original component's highest walk. Uniqueness gives commutation.

## Limits

The crossover between branches is assigned once, at $i=0$. Higher rank need not have this four-statistic uniqueness. No replay of the source formalization.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct use. A representation walk with multiple intertwiners at identical string data would defeat the inverse immediately.
