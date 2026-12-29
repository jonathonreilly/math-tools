---
name: Moving a coideal action through a matrix of operators
does: Use a moment map and one covariance identity to descend an operator on the last two factors to any invariant tensor power.
use_when: The last factor only carries the locally finite part of a Hopf algebra and the other factors carry the full action.
kind: algebraic
field: Quantum groups and torus braids
status: conditional
checked: CHECKED by Codex. Derived the leg-by-leg commutation and isolated the additional closed-torus requirement.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jordan-quantum-d-modules-daha.html — §§2–3, HY 2.3, §5, HY 2.6–8 and §6, HY 2.41
found: 2026-12-28
---

## Statement

PROVED in the source for the elliptic double with CITED generator identities. CHECKED sufficient algebraic test. Let $U$ be a Hopf algebra over a field, $B\subset U$ a unital left coideal subalgebra ($\Delta B\subset U\otimes B$), $A$ a unital left $U$-module algebra, and $\mu:B\to A$ a unital algebra map satisfying
$$\mu(x)a=\sum (x_1\triangleright a)\mu(x_2).$$
Take a finite-dimensional $U$-module $(V,\rho)$ and $L=\sum_i L_i\otimes a_i\in\operatorname{End}(V)\otimes A$. Require for every $u\in U$
$$\sum_{i,(u)}\rho(u_1)L_i\otimes(u_2\triangleright a_i)=\sum_i L_i\rho(u)\otimes a_i.$$
Then for every $A$-module $M$ and every $U$-module $Z$, $1_Z\otimes L$ on $Z\otimes V\otimes M$ commutes with the iterated coproduct action of $B$ through $\mu$ on the final factor. It therefore preserves the space where $x$ acts by $\varepsilon(x)$, naturally in $M$. Invertible $L$ induces an automorphism there.

## Why it works

CHECKED. On the last pair multiply $L$ on the left by $(\rho\otimes\mu)\Delta x$. Moving $\mu$ through $a_i$ gives
$$\sum\rho(x_1)L_i\otimes(x_2\triangleright a_i)\mu(x_3).$$
Apply covariance to the first two legs, leaving $L(\rho\otimes\mu)\Delta x$. Coassociativity and the coideal property extend this through any prefix $Z$. Module maps commute with each $a_i$.

## Limits

This test establishes preservation only. In HY 2.3, $B$ is the adjoint-locally-finite part and the quantum moment map also respects the action. Braided exchanges and the two elliptic-double matrices need punctured-torus relations. For the closed torus the theorem additionally assumes separating modules and a Rosso map sending coefficients to monodromy entries, whose moment images assemble as $\nu_W^2 B_W A_W^{-1} B_W^{-1} A_W$ for each test module $W$ with ribbon operator $\nu_W$. I did not rederive those identities or assert that their commutation proof uses my sufficient test.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. This can organize a boundary symmetry check. It cannot by itself force decay, since the identity operator passes all the commutation tests, including for abelian symmetry.
