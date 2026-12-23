---
name: Separating noncommuting factors by coprime periods
does: Force many centralizer relations with one ordered product relation.
use_when: Conjugation cycles each family of generators separately and successive differences generate the family.
kind: algebraic
field: Geometric topology and group theory
status: proved
checked: Codex by hand, checked the conjugation order and the difference condition
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000142-four-sphere-recognition-undecidable/tex/idea.tex#L45-L57 (Dials and a switch, commutator example. See also trivial.tex lines 27–37)
found: 2026-12-22
---

## Statement

PROVED in the cyclic presentation below. Write $x^y=y^{-1}xy$ and $[x,y]=x^{-1}x^y$. Suppose conjugation by $\sigma$ shifts $a_{ij}$ to $a_{i,j+1}$, with $j$ cyclic modulo $n_i$ and the $n_i$ pairwise coprime. Assume $a_{ij}=a_{i,j+1}a_{i,j+2}^{-1}$ and $[f_i,\sigma]=1$. If $\prod_i[f_i,a_{i0}]$ in the given order commutes with $\sigma$ (in particular if it equals one), then each $f_i$ commutes with its entire family.

## Why it works

CHECKED. Take a power with exponent $1$ mod $n_i$ and $0$ mod every other period. Cancel the unchanged prefix on the left and suffix on the right. Iterate to get $f_i^{a_{ij}}$ independent of $j$. Thus $f_i$ commutes with every $a_{ij}a_{ik}^{-1}$, which generate the desired subgroup. This last generation property suffices by itself.

## Limits

Without generation one obtains only equality of conjugates. A constant family of one noncentral element with $\sigma=1$ shows why mere invariance of the product cannot suffice. Exponents may reach the product of periods. No check of the manifold recognition theorem or the faithful model in its negative case.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Period doubling gives nested powers of two, so independent shifts already fail for periods two and four. Exact relations alone give no approximate trace estimate.
- Andrews–Curtis conjecture (2026-12-22) — ARGUED, untested. Test compression in balanced presentations. A consequence in the quotient need not be an allowed relator move.
