---
name: Peripheral slopes from trace valuations
does: Recovers the unique primitive direction of integral trace from one pole in commuting determinant-one matrices.
use_when: A degenerating representation has commuting boundary holonomies and a discrete valuation.
kind: rigidity
field: Character varieties and 3-manifold topology
status: proved
checked: Codex derived the lattice and eigenvalue criteria and checked cancellation at a unit.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/culler-shalen.html §§5–8, DL 2.26, 3.9–3.11 and 3.18
found: 2026-12-28
---

## Statement

**PROVED** slope criterion in the paper. **CHECKED** algebraic version. Let $A,B\in SL_2(F)$ commute over a discretely valued field. Extend its additive valuation $v$ to a finite splitting field. If some $A^p B^q$ has trace of negative valuation, choose a common eigenline and write $\alpha,\beta$ for the two eigenvalues there. Put $(u,w)=(v(\alpha),v(\beta))$, clearing a common denominator. The classes with integral trace are precisely
$$
\{(p,q)\in\mathbb Z^2:pu+qw=0\}
=\mathbb Z\cdot\left(\frac{(w,-u)}{\gcd(|u|,|w|)}\right),
$$
where the right side means the span of the primitive vector. For an individual matrix in $SL_2(F)$ integral trace is equivalent to fixing a vertex of the tree of homothety classes of rank-two lattices.

## Why it works

The pole element cannot have repeated eigenvalue (then its trace is $\pm2$), so its two lines are preserved by both matrices. For $z=\alpha^p\beta^q$, the trace is $z+z^{-1}$. If $v(z)\ne0$ the two valuations differ, hence the valuation of the trace is $-|v(z)|$. For $v(z)=0$ cancellation can only increase it. For $g$ of integral trace, Cayley–Hamilton makes $L+gL$ stable in both directions for any lattice $L$. Conversely fixing a lattice class fixes a representative because the determinant is one.

If the eigenvalues obey a nonzero Laurent polynomial with constant unit coefficients at its support, the lowest valuation must be attained twice. The exposed edge therefore runs along the kernel direction in matching exponent coordinates. **CITED** the lift of a character curve and the reduced surface theorem convert this direction into a topological boundary slope.

## Limits

A Newton edge alone needs an existence argument for a branch with that valuation. Coordinate order matters. With no pole there is no distinguished slope. I did not check the lifting or essential-surface construction.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, failed as a direct test.** Generic Wilson holonomies need not commute. Imposing this on every pair leaves an abelian sector. A valuation of a complex degeneration also supplies no probability estimate on compact real fields.
