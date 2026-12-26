---
name: Escaping forbidden invariants by a regular module extension
does: Produces a vector fixed by a chosen proper subgroup and killed by the larger cyclic average outside a sum of invariant spaces.
use_when: The bad invariant spaces may overlap and element orders must stay bounded as the quotient grows.
kind: algebraic
field: Finite group representations
status: proved
checked: Codex checked the commutator ranks and the invariant dimension comparison including the factor two by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Open-Homomorphisms-of-Global-Solvably-Closed-Galois-Groups-October-5-2026/open-homomorphisms-solvably-closed-galois-groups.pdf §3.3 and §4.1–4.2, quotient amplification
found: 2026-12-26
---

## Statement

**PROVED** finite step. Let $R$ surject onto $R_1$ of order $n$ with elementary abelian kernel $V$ equal under conjugation to $m\ge1$ copies of the regular $\mathbb F_2[R_1]$-module. Let $H_1,\ldots,H_r$ be subgroups normalized by $V$ with nontrivial images. Take an involution $c$ with nontrivial image. Over a characteristic-zero field suppose
\[
 W=\operatorname{Ind}_{\langle c\rangle}^R\mathrm{sign}\ \subseteq X\subseteq k[R],
 \qquad (r+1)2^{-mn/2}<1/(4n).
\]
For every cyclic $C\le R$ and $D<C$ proper there is $x\in X^D$ killed by the averaging projector $E_C$ with $x\notin\sum_i X^{H_i}$.

## Why it works

**CHECKED.** Put $\eta=2^{-mn/2}$. An image of order $d>1$ has $mn/d$ cycles, so commutators span rank $mn(1-1/d)$. Each $H_i$ contains those commutators, and $c$ has at least $1/\eta$ conjugates. The bad sum has dimension $\le r\eta|R|$. The induced character is $|R|/2$ at identity, $-|R|/(2|c^R|)$ on the involution class and zero elsewhere. Thus $\dim W^J$ differs from $|R|/(2|J|)$ by at most $\eta|R|/2$. Since $|C|\le2n$, the kernel on $W^D$ has dimension $\dim W^D-\dim W^C\ge|R|(1/(4n)-\eta)$.

## Limits

No splitting is needed. The sandwich for additive characters uses the normal basis and equivariant unit theorems (**CITED**). The manuscript obtains the module using square roots of conjugates with separate valuation supports at completely split places. I did not check the entire passage from local arithmetic to generation.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. Excluding invariant subspaces by dimension controls neither eigenvalue sizes nor the multiplicity-weighted trace. A large almost-invariant subspace defeats such a deduction.

