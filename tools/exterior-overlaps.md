---
name: Exterior-square bound for pairwise subspace overlaps
does: Control the total dimension of pair intersections using coordinate supports and a marked spanning family.
use_when: Inclusion–exclusion for sets would work if the subspaces had a common adapted basis.
kind: counting
field: Algebraic combinatorics
status: proved
checked: Codex by hand, reconstructed the complex, including characteristic two
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000148-forrelation-not-in-ac0p/tex/pairs.tex#L51-L84 (Fixing two bits, overlaps lemma)
found: 2026-12-22
---

## Statement

PROVED. In a finite-dimensional space over any field, mark each basis vector by at most $u$ labels from a finite ordered list, $u\ge1$ integral. Let $U_i\subseteq W$ be subspaces, each $U_i$ supported on coordinates marked $i$. Suppose $W$ is spanned by $y_c$, each belonging to at least $m_c$ of the $U_i$, $0\le m_c\le u$ integral. Then
$$\sum_{i<j}\dim(U_i\cap U_j)\le(u-1)\sum_i\dim U_i-\binom u2\dim W+\sum_c\binom{u-m_c}2.$$

## Why it works

CHECKED. Extend scalars if necessary and take $v_i\in K^u$ with every at most $u$ independent. Map each pair intersection to the $i,j$ summands of $\bigoplus_i U_i\otimes(v_i\wedge K^u)$ using opposite wedges $v_i\wedge v_j$ and $v_j\wedge v_i$. This lands in the kernel of summation into $W\otimes\bigwedge^2 K^u$. It is injective coordinate by coordinate because wedges involving one fixed mark and the other marks there are independent. This uses alternating products even in characteristic two. In the cokernel each $y_c$ contributes at most the exterior square of the quotient by $m_c$ directions. Rank-nullity gives the formula.

## Limits

The mark cap applies to ambient coordinates. Bounding how many spaces contain each nonzero vector is a different condition. Three distinct lines spanning a plane show why simultaneous coordinates matter. The marked coordinate case with all generators basis vectors and exact memberships gives equality. I did not check the full weighted Fourier estimate.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open as a multiplicity test. In a finite spin-network truncation mark coordinates by blocks carrying nontrivial representations. Check first that a proposed space of defects really has exact support in at most $u$ marked blocks per coordinate and generators belonging to nearly $u$ spaces. Full Wilson weights populate arbitrarily many blocks. A separate uniform tail estimate is essential.
- Fourier growth of low-degree polynomials over the binary field (2026-12-22) — PROVED use in the note. The sharper quadratic level-two estimate is the stated open target.
