---
name: Integral compression along trees
does: A symmetric coupling on forest vertices reduces to signed component sums without changing torsion.
use_when: An auxiliary incidence block is large and rank over fields would discard prime powers.
kind: algebraic
field: Integral linear algebra
status: proved
checked: Unimodular splitting and zero Schur correction by Codex (hand check)
source: https://hexagonmath.org/2612.05789v1 §7.4, Lemma 7.5, pp. 35–36
found: 2026-12-22
---

## Statement

PROVED. Let $M$ be an integral $n\times m$ matrix whose nonzero Smith factors are all one. Let $Y$ have columns a $\mathbb Z$-basis of $\ker M^t$ and $B$ be integral symmetric of size $n$. Then
$$\operatorname{tors\,coker}\begin{pmatrix}B&M\\M^t&0\end{pmatrix}
\simeq\operatorname{tors\,coker}(Y^tBY).$$
For unsigned vertex-edge incidence of a forest use one alternating sign vector per tree, including isolated vertices. Pairing two marked vertices then contributes their sign product between their tree indices, twice on a diagonal for a symmetric off-diagonal pair.

## Why it works

CHECKED. Smith changes by congruence split off a rectangular identity, with remaining vertex basis chosen to be $Y$. The paired block $[D,I\,;\,I,0]$ has integral inverse $[0,I\,;\,I,-D]$. Only the first coordinates couple to the rest, so elimination leaves zero correction. Leaf removal gives unit pivots in a forest.

## Limits

Only torsion survives as stated. With $M=(2),B=0$ the large cokernel has two factors of order two and the compression has none. The construction of the trees in the universality theorem was not checked.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Eliminating a transfer operator would require estimates for real eigenvalues, which congruence need not preserve.
