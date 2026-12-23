---
name: Lagrange splitting after reciprocal deletion
does: One redundant shifted inverse turns a local stabilizer ring into a valuation ring.
use_when: A congruence on finite spans has bounded generator breadth.
kind: algebraic
field: Valuation theory
status: proved
checked: Polynomial span identity and local unit dichotomy by Codex (hand check)
source: https://hexagonmath.org/2612.05815v2 §6, Propositions 6.1–6.2, pp. 10–11
found: 2026-12-22
---

## Statement

PROVED. Let $F\subset L$ be fields, $|F|\ge n\ge2$. On finite-dimensional $F$-subspaces suppose an equivalence $\sim$ is preserved by adding a common subspace and scaling by a nonzero element. Suppose every list of $n$ distinct vectors can lose one member without changing the equivalence class of its span. Assume
$$R=\bigcup_{W\ne0}\{x\in L:W+xW\sim W\}$$
is a local subring (union over finite-dimensional $F$-spaces). Then $R$ is a valuation ring of $L$. Product congruence suffices to make the union directed by $W,Z\mapsto WZ$.

## Why it works

CHECKED. For $x\notin F$ take distinct $c_j\in F$, $P=\prod_j(x-c_j)$. Delete one reciprocal $y=1/(x-c_i)$ from the list $1/(x-c_j)$. Scale both spans by $y^{n-1}P$. The full span contains $y^{n-1}$ by interpolation of the constant one at the $c_j$. Every surviving generator is $\prod_{k\ne i,j}(1+(c_i-c_k)y)$ in $W=\mathrm{span}(1,\dots,y^{n-2})$. Add $W$ on both sides. Since $U+V\sim U$ implies $U+V'\sim U$ for $V'\subset V$ by adding $V'$, we get $W+yW\sim W$. Thus $y,xy=1+c_i y\in R$. One of $xy,-c_i y$ is a unit because they sum to one. In the first case $1/x\in R$, in the second $x\in R$.

## Limits

No transcendence assumption is needed. Locality and properness are separate. The paper proves locality via Artin–Schreier interpolation and properness by forcing every ring unit into a proper power subgroup. I did not replay the Lean sources.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The dichotomy concerns invertibility in a local subring, with no quantitative norm bound.
