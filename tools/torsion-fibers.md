---
name: Bounding free rank without paying for torsion
does: Controls torsion-free rank by difference-set growth using all fiber sizes at once.
use_when: Projection to a free quotient destroys cardinality because many elements share the same image.
kind: bound
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — superlevel summation and both dimension cases
source: https://github.com/Javilop/erdos-660-circles/blob/143deaf84b80241342ff0beb0306a9406a2513fe/paper.pdf §4 p. 5, from doubling to rank
found: 2026-12-26
---

## Statement

PROVED using a CITED difference-set dimension theorem. If $U$ is a finite nonempty subset of an abelian group and $\ell$ is the torsion-free rank of $\langle U-U\rangle$, then $(\ell+1)|U|\le4|U-U|$.

## Why it works

Translate $U$ to contain zero. Modulo torsion the generated subgroup is $\mathbb Z^\ell$. Write $T$ for the projected support, $T_h$ for points with fiber size at least $h$. CHECKED. Each projected difference in $T_h-T$ has at least $h$ lifts by holding the second representative fixed. Summing in $h$ gives $|U-U|\ge\sum_h|T_h-T|$.

For nonempty $T_h$ of affine dimension $j\ge\ell/2$, the cited Freiman–Heppes–Uhrin bound gives $|T_h-T_h|\ge(j+1)(|T_h|-j/2)\ge(\ell+1)|T_h|/4$, as $|T_h|\ge j+1$. Otherwise $T$ meets at least $\ell-j+1$ cosets of the span of $T_h-T_h$, giving that many disjoint translates. Sum using $\sum_h|T_h|=|U|$.

## Limits

Controls rank only. Torsion can be arbitrarily large and the group may be dense in a circle. I did not reprove the cited Euclidean dimension inequality.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A single torus of commuting holonomies removes the nonabelian interaction one would need to estimate.
- Erdős 660 (2026-12-26) · PROVED use. Access the bounded-rank unit-equation theorem after finding small angular doubling, even with arbitrarily large regular polygon factors.
