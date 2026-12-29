---
name: Annihilating projectors for total distance
does: Gives a sharp distance and angular bound by assigning weights from the orthogonal complement of the coordinates.
use_when: An extremal configuration has few distinct distances and the centered coordinate matrix has substantial corank.
kind: bound
field: Discrete geometry
status: proved
checked: CHECKED by Codex by hand for the supporting functional, moments, equality weights and rigidity. No archive replay.
source: https://doi.org/10.5281/zenodo.25644274 §§1–2 pp. 1–3
found: 2026-12-28
---

## Statement

**PROVED.** For $n=2d$, $d\ge2$, center distinct $x_i\in\mathbb R^d$ and impose $\sum|x_i|^2=1$. Then $P=\sum_{i<j}|x_i-x_j|\le\sqrt{2d}[1+(d-1)\sqrt2]$. The sum of the cosines of all three angles of every unordered triple is at most $2d(d-1)(d-2+\sqrt2)$. Both equalities require a regular cross-polytope.

## Why it works

**CHECKED.** Let $\Pi$ project onto any $m=d-1$ dimensional subspace orthogonal to constants and the coordinate columns. Write $p_{ij}=\Pi_{ij}$. Over unordered pairs, $\sum p_{ij}|x_i-x_j|^2=0$, $\sum p_{ij}=-m/2$, $\sum p_{ij}^2\le(m-m^2/n)/2$. Projecting $e_i+e_j$ off constants gives $p_{ij}\le b=1/2-1/n$. Cauchy with weights $1-tp_{ij}$ bounds $P^2$ by $n\sum(1-tp_{ij})^{-1}$. At $a=-1/n$ take the linear Taylor polynomial of $(1-tz)^{-1}$ and add
$$\frac{t^2(z-a)^2}{(1-ta)^2(1-tb)}.$$
It majorizes on $z\le b$ with equality only at $a,b$. The two moments suffice. For the projector onto centered pair-constant vectors the off-diagonals in each row are one $b$ and otherwise $a$. Choose $t=(\sqrt2-1)/(\sqrt2 b-a)\in(0,1)$ so both distances saturate Cauchy. Conversely constant diagonal is forced by the second moment and row sums force the pairing.

The angle sum equals $\|\nabla P\|^2/2-\binom n2$. By convex homogeneity $\langle\nabla P(X),Y\rangle\le P(Y)$, with equality at $Y=X$. Use the unit gradient for $Y$. Equality makes corresponding edges parallel with the same orientation, and triangle closure forces a single scale.

## Limits

**CHECKED.** The weight method works beyond $2d$ but the two contact values and pairing rely on that cardinality.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No useful family of Euclidean distance sums with the required annihilator is apparent.
