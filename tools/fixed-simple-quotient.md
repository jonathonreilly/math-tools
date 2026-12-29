---
name: Tensor closure after quotienting by relative traces
does: Decide when fixed simples form a fusion category by inspecting vertex decompositions of their multiplicity modules.
use_when: A modular group action fixes simple labels but moves the maps into tensor products.
kind: algebraic
field: Modular tensor category theory
status: proved
checked: Codex checked the transfer trace and the permutation-module case
source: https://hexagonmath.org/pdf/2612.08017v1 §7, Theorems 7.1–7.2 and (27)–(30), pp. 17–18
found: 2026-12-26
---

## Statement

PROVED. Let a finite \(p\)-group \(P\) act by tensor autoequivalences on a fusion category \(\mathcal C\) over algebraically closed \(k\) of characteristic \(p\). Take the category of equivariant objects. On morphisms kill sums of transfers \(\sum_{g\in P/Q}g f\) of \(Q\)-equivariant maps from every proper subgroup \(Q<P\), then split idempotents. Each fixed simple \(X\) has a unique equivariant lift up to isomorphism. Denote its image by \(\bar X\).

Sums of these images form a semisimple category, closed under tensor product precisely when every \(V=\operatorname{Hom}(Z,X\otimes Y)\) for fixed simple \(X,Y,Z\), with the action induced by their lifts, is a direct sum of trivial lines and indecomposables that are summands of modules induced from proper subgroups. In that case the category is fusion. The multiplicity of \(\bar Z\) is
\[
\dim_k V^P/\!\sum_{Q<P}\operatorname{Tr}_Q^P V^Q
\]
(where dimension applies to the quotient), congruent to \(\dim V\bmod p\).

## Why it works

PROVED. A moving orbit is induced from its stabilizer and dies. At fixed support the product retains the entire multiplicity module modulo transfers. For an indecomposable the endomorphism ring is local, so if its identity is a sum of transfers one transfer is invertible. The relative projectivity test then kills precisely the proper-vertex terms. Other indecomposables survive distinctly since inverse maps lift modulo proper ideals in local rings. Fixed simples lift because raising scalars to \(|P|\) is bijective and positive group cohomology is annihilated by \(|P|\).

CHECKED. A transferred identity has trace \([P:Q]\operatorname{tr}(f)=0\) in \(k\). For a permuted basis each non-singleton orbit sum is transferred from the stabilizer and every transfer is zero on fixed coordinates. Count the fixed basis elements directly.

## Limits

A dimension congruence cannot detect a surviving nontrivial full-vertex module. Fusion rules alone do not identify associators. The later reductions to block conjectures were not checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct application to complex SU(2) amplitudes. Proper subgroup indices need to vanish in the ground field.
- Alperin–McKay conjecture (2026-12-26) · ARGUED the paper's geometric comparison in §19 is a reduction to the group problem. This tensor criterion alone gives no character count.
