---
name: One exceptional polynomial for an entire joint spectrum
does: Spread polynomial witnesses for generic joint eigenvalues to every numerical joint generalized eigenvalue off one hypersurface.
use_when: Infinitely many commuting coefficients act in fixed finite dimension and a finite list of auxiliary parameters must work for all of them.
kind: local-to-global
field: Quantum affine algebras
status: proved
checked: Codex derived the commutative algebra argument including specialization at collisions
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/frenkel-hernandez-baxter.html §7, EU 2.8 and §3, EU 3.11, especially the folded proof on numerical twists
found: 2026-12-28
---

## Statement

CHECKED (abstract version). Let $R=\mathbb C[u_1^{\pm1},\ldots,u_d^{\pm1}]$, $K=\operatorname{Frac}R$, and $(T_j)_{j\in J}$ any pairwise commuting family of $N\times N$ matrices over $R$, $N\ge1$. A joint value $\lambda$ means some nonzero vector is killed by $(T_j-\lambda_j I)^N$ for every $j$. Fix any collection of polynomial equations over $R$ in the $\lambda_j$ and finitely many auxiliary scalars $b_1,\ldots,b_s$, with finitely many polynomial inequations. Suppose each joint value over $\bar K$ admits simultaneous witnesses over $\bar K$.

Then there is one nonzero ordinary polynomial $P(u)$ such that at every complex torus point with $P\ne0$, every numerical joint value admits complex witnesses satisfying all the equations and inequations. Formal series identities count coefficient by coefficient when these are polynomial equations after clearing unit denominators.

## Why it works

CHECKED. Simultaneously triangularize over $\bar K$ by refining invariant subspaces until each quotient is one-dimensional. The diagonal tuples are the joint values. Indeed the generated matrix algebra is finite dimensional and commutative, so the space splits into its local summands, one per character occurring. Each such tuple occurs on a diagonal, and a simultaneous generalized eigenvector has its tuple on its last nonzero coordinate.

Choose one witness per diagonal. Adjoin entries of the change of basis and its inverse, all witnesses and inverses of inequation values. Only finitely many algebraic elements occur. Localize $R$ once to make their monic equations integral over it. The generated ring is then finite integral, so every remaining complex point lifts by lying over, with residue field $\mathbb C$. Triangularity and every witness identity persist under this one evaluation, even for infinite $J$. Read off any specialized joint tuple on the diagonal. Clear Laurent monomials in the localization factor to get $P$.

## Limits

PROVED. EU 3.11 uses the passage to numerical twists after proving a generic Baxter formula. The $Q_i$ have constant one and specified degree from fundamental-module tests, so only finitely many leading coefficients must stay nonzero for each weight. I did not check the generic representation theory. The result supplies no value at a prescribed exceptional point, no eigenbasis, and no uniformity as $N$ increases. Even the equation $(u-1)b=1$ with a constant matrix family shows why $u=1$ may have to be excluded inside the torus.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. Open only as a check on a proposed integrable reduction. Seek a fixed-dimensional invariant sector and commuting deformed transfer family. A nonzero commutator or failure to control specialization at the physical twist stops the route. Equality of joint values alone would still omit multiplicities needed for the pressure.
