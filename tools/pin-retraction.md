---
name: Removing pins without increasing polynomial degree
does: Use a polynomial witness and a minimal principal left ideal to recover constants after a constraint gadget forgets their names.
use_when: A reduction can enforce an endomorphism but multiplying separate tests for all pinned constants would exceed the degree budget.
kind: algebraic
field: Constraint satisfaction
status: proved
checked: CHECKED the left ideal argument and both directions of the substitution by hand. The CSP hardness classification is not needed for this gadget.
source: https://arxiv.org/pdf/2612.40016 §5.3, Lemma 5.5 and Proposition 5.6, pp. 35–37
found: 2026-12-26
---

## Statement

PROVED. Fix a finite rational domain $D$, a finite relational language $\Gamma$, and its monoid $M$ of maps $D\to D$ preserving every relation. Let $F$ be a polynomial of degree $\le d$ in variables $z_a$ for $a\in D$, nonzero on some map in $M$ (evaluate $z_a$ at the map's value on $a$). Choose $e$ minimizing $|Me|$ among these maps with $F(e)\ne0$. Put $B=e(D)$.

For any conjunction of $\Gamma$ constraints with additional singleton pins to $B$, construct a pin-free instance over $\Gamma$ with a degree-$\le d$ query $G$. The original has a solution iff some solution of the new instance has $G\ne0$. An inconsistent pair of pins gives the identically zero query.

## Why it works

CHECKED. Use fresh $z_a$ and impose $R(z_{a_1},\ldots,z_{a_k})$ for every tuple of every relation $R$. The $z$ values now encode $h\in M$. Replace variables pinned to $b$ by $z_b$ throughout and discard the added pins. Set $G=F((z_{e(a)})_{a\in D})$. A solution extends using $h=\mathrm{id}$ and $G=F(e)$. Conversely $G\ne0$ gives $F(he)\ne0$, so $Mhe\subseteq Me$ is equality by minimality. Take $k$ with $khe=e$. Applying $k$ to all values restores every pin because $kh$ fixes $B$ pointwise. Variable identification preserves the degree bound.

In the paper $F$ separates the evaluation vector of the identity on all monomials through degree $d$ from the span of maps whose images lie in tractable subdomains. Then $B$ cannot lie in any such subdomain.

## Limits

The pin set is selected by the witness. Arbitrarily specified pins may not be covered. Finiteness and closure under postcomposition matter.

## Tried on

- Yang–Mills (2026-12-26). No direct use seen. The monoid gives a return map on a finite image, without preserving path-integral weights or estimating the cost of pins.
