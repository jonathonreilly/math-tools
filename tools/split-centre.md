---
name: Recovering the centre from a split internal unit
does: A retraction at one module object gives an equivalence of Drinfeld centres.
use_when: A dual category is easier to compute and the action admits internal Homs from one object.
kind: algebraic
field: Tensor categories
status: proved
checked: Codex checked recovery on morphisms and the split-unit test, without replaying the double centraliser theorem
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/eno-morita-centre.html §§2, 4, Proposition EE 1.2 and Theorem EE 1.4
found: 2026-12-28
---

## Statement

PROVED. Let $k$ be a field, $C$ a rigid idempotent-complete $k$-linear monoidal category with chosen duals. Let $M$ be a semisimple $k$-linear abelian category with finite-length objects and finite-dimensional Homs. Give it a bilinear left $C$-action with $X\odot-$ preserving finite colimits. For some $m\in M$ assume that every functor $X\mapsto M(X\odot m,p)$ is represented by $[m,p]\in C$. For $I=[m,m]$ suppose the unit $i:1\to I$ corresponding to $1_m$ has a left inverse $u$.

Let $D$ consist of right exact linear module endofunctors, with module natural transformations and reversed composition. Then $Z(C)\to Z(D)$ taking $(Z,\sigma)$ to $Z\odot-$ is an equivalence. Here a central object has coherent natural swaps with every object. The swap $\sigma_X$ supplies the module constraint, and an endofunctor's module constraint supplies the swap in $D$.

## Why it works

CHECKED. Rigidity gives $[m,Y\odot m]\simeq Y\otimes I$ by moving $Y$ across both Hom signs. Thus $f\odot 1_m$ corresponds to $(1_Y\otimes i)f$ and postcomposition with $1_Y\otimes u$ recovers $f$. When the unit is simple in a semisimple $C$ and $m\ne0$, $i$ is nonzero since it represents $1_m$, so splits.

CITED. The difficult upgrade is EE 1.6, which also lifts transformations and realizes functors commuting coherently with the module endofunctors. EE 1.1 turns those three facts into the centre equivalence. The article's folded proof composes them.

## Limits

Faithfulness alone would leave fullness and essential surjectivity unresolved. No separability estimate or bounded inverse in a norm is supplied. I did not check the two imported propositions.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use. Even an exact categorical reconstruction of loop labels leaves all transfer eigenvalues undetermined. Reject a proposed spectral application if changing the plaquette weight preserves every input.
