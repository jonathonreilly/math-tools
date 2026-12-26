---
name: Twisted orbit cancellation for Brauer traces
does: Recover a lifted trace on fixed labels from a high power twisted by a permutation.
use_when: A trace equality modulo a prime loses multiplicities and the lifts commute with a permutation.
kind: algebraic
field: Hopf algebras and modular representation theory
status: proved
checked: CHECKED by Codex by checking both orbit sizes and the nilpotence exponent.
source: https://arxiv.org/pdf/2612.40999v1 — §3.1, Lemma 3.1 and §3.3
found: 2026-12-26
---

## Statement

PROVED. Let $q$ be prime, $f\mid a$ positive, $m=q^a$. Work in a commutative local ring $R$ with residue field $\mathbb F_{q^f}$ and maximal ideal $J$ satisfying $J^{a+1}=0$. Use multiplicative representatives $[x]$ of the residue field with $[0]=0$ and $[x]^{q^f}=[x]$ (the paper uses a cyclotomic quotient). Let $\pi^m=1$ permute a finite basis and let $A$ commute with $\pi$. For the principal block $A_0$ on fixed labels assume the reduced characteristic polynomial splits in the residue field. Then in $R$
$$\operatorname{Tr}(\pi A^m)=\sum_\lambda \operatorname{mult}_{\overline{A_0}}(\lambda)[\lambda]$$
with algebraic multiplicities, including defective blocks.

## Why it works

Lift a triangularizing basis change on the fixed block, extending by the identity. Expand the trace as words with last step to $\pi^{-1}i_0$. The twisted shift preserves weight, acts by $\pi^{-1}$ after $m$ shifts and has order dividing $m^2$.

CHECKED. Orbits of size $q^b$ vanish by multiplicity if $b>a$. Otherwise the $m$th shift fixes every letter, so this is ordinary rotation on fixed labels. Each nonconstant period has a strict ascent, giving a below-diagonal entry in $J$. There are $q^{a-b}$ repetitions, and $b+q^{a-b}\ge a+1$. Only constant words survive. If $x-y\in J^k$ for $k\ge1$ then $x^q-y^q\in J^{k+1}$ by factoring and reducing the cofactor modulo $J$. Thus $x^m=[\bar x]$.

## Limits

The fixed principal block need not be an invariant summand. The proof uses a commuting lift and the exact power of the residue characteristic. The Hopf application compares two tensor contractions over successively deeper quotients. Its descent and the entire prime-dimension classification were not rechecked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no use seen. Congruence cancellation cannot order the positive real transfer traces, even when a doubling permutation has order two.
