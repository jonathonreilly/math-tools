---
name: A determinant permutation with coordinate budgets
does: Pair vertices of a Boolean family while flipping prescribed subcubes and bounding agreements separately by directional boundaries.
use_when: A matching must obey many edge budgets at once, with different forbidden agreements at every vertex.
kind: counting
field: Discrete analysis
status: proved
checked: Codex checked both determinant factorizations and the all-subcube multiplicity by hand.
source: https://arxiv.org/pdf/2611.09773 Theorem 3.1, Lemmas 3.5–3.8, §§3–5
found: 2026-12-22
---

## Statement

**PROVED** Let $O\subseteq\{-1,1\}^n$. At each $x\in O$ choose $A_x$ so that flipping any subset of $A_x$ stays in $O$. Let $b_j$ count undirected cube edges parallel to $j$ with one endpoint in $O$ and the other outside. There is a bijection $\tau:O\to O$ with $\tau(x)_j\ne x_j$ on $A_x$ and at most $b_j$ agreements in coordinate $j$, simultaneously for all $j$. Thus for any positive coordinate costs the sum over $x$ of the least cost to return $-x$ to $O$ without flipping $A_x$ is at most $\sum_j b_j\,\mathrm{cost}_j$.

## Why it works

**CHECKED** Use $M_{xz}=\prod_{i:x_i=z_i}s_i$. The diagonal gives the unique term of total degree $n|O|$. For each internal $j$-edge subtract $s_j$ times one row from the other. This extracts $1-s_j^2$ per pair, leaving degree at most $|O|-2e_j=b_j$ in $s_j$. Factors with constant term one preserve the lowest homogeneous part.

Now simultaneously replace each row $x$ by $\sum_{S\subset A_x}(-1)^{|S|}s_S M_{x^S,*}$, including equality and with $s_S=\prod_{i\in S}s_i$. The row matrix is identity at zero. Agreements in the wing cancel, and the remaining entries are the old ones times $\prod_{j\in A_x}(1-s_j^2)$. A surviving lowest monomial therefore has a permitted permutation and every required budget. The coordinates of agreement return $-x$ to $\tau(x)$.

## Limits

Closure under single flips does not give every row needed. The argument requires all subflips and counts unweighted vertices. In the all-pairs extension each pair is antipodal in its minimal face and each edge belongs to exactly 2ⁿ⁻¹ faces. No general Gibbs-weighted permutation is furnished.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Use independent replica swaps only on sets for which every subflip respects the local action. Test adjacent swaps sharing a plaquette. If the joint swap changes the weight, the counting transport fails. The method has no intrinsic U(1) exclusion.
- Union-closed sets (2026-12-22) — ARGUED. Test whether directional boundary costs can control a rare coordinate after restricting to the subcubes guaranteed by the family. Union closure alone supplies few such cubes.
