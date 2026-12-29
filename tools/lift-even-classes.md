---
name: Finite cohomology from lifted even classes
does: Combine quotient classes with classes restricting to parameters on a Hopf subalgebra to control all coefficient modules.
use_when: A Hopf extension is known and powers or norms of the kernel parameters lift.
kind: local-to-global
field: Hopf algebra cohomology
status: proved
checked: Codex checked the two ideal inclusions, the restriction test and the positive-degree induction on generators
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/etingof-ostrik-finite-generation.html §§4–5, Theorem EH 2.53, citing EH 2.52
found: 2026-12-28
---

## Statement

PROVED. Work over a field $k$. For a Hopf algebra $A$ say a finite list of homogeneous even classes controls $A$ if for every finite-dimensional left $A$-module $V$, $\bigoplus_{n\ge0}\operatorname{Ext}^n_A(k,V)$ is finitely generated over the polynomial ring acting by precomposition with those classes. The list is independent of $V$.

Let $K\xrightarrow{j}H\xrightarrow{\pi}Q$ be bialgebra maps of Hopf algebras, $H$ finite dimensional, $j$ injective, $\pi$ onto, $\pi j(a)=\varepsilon(a)1$ and $\ker\pi\subset H j(\ker\varepsilon_K)$. If $\chi$ controls $Q$ and positive even classes $\psi_i\in\operatorname{Ext}_H^*(k,k)$ restrict to a list controlling $K$, then $(\pi^*\chi,\psi)$ controls $H$. In particular $H^*(H,k)$ is finitely generated.

## Why it works

CITED. For modules injective over $K$, cohomology reduces to quotient cohomology with invariants as coefficients. EH 2.52 uses preservation of projectives on restriction and induction with kernels representing the positive classes to pass to general modules. The folded proof of EH 2.53 verifies the inputs.

CHECKED. The counit condition gives the reverse ideal inclusion, hence the expected quotient. The algebra behind removing one class is that if a nonnegative graded module $M$ modulo $zM$ is finite over a graded ring $B$, with $z$ commuting of positive degree, lifts of homogeneous generators generate $M$ over $B[z]$. Subtraction leaves $zm'$ with strictly smaller degree for $m'$. Replacing any controlling parameter by a positive power also works by adjoining the finitely many lower powers to the generators.

## Limits

Separate finiteness for $K$ and $Q$ gives no lifts. In particular a moved class need not be the restriction of any class. I did not check EH 2.52 or the constructions of norms and universal classes.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No use for a real transfer gap is apparent. These parameters measure algebraic generation in cohomological degree.
- Etingof–Ostrik finite generation conjecture (2026-12-28) · ARGUED, open as a strategy. In a new Hopf extension first compute the restriction image in even cohomology modulo nilpotents. If it cannot contain parameters, this induction cannot start.
