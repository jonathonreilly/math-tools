---
name: Cyclic quotients against common multiplicity lattices
does: Bound the exponent of a cyclic lattice quotient by twice the local enlargement loss.
use_when: Two lattices can be enlarged together and share an embedded tensor factor of multiplicity greater than one.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED the quotient map and generator count by hand. The arithmetic enlargement theorem remains conditional.
source: https://hexagonmath.org/2612.08268v1 §6 common Morita lattice, relative-position lemma and cyclic corollary
found: 2026-12-26
---

## Statement

PROVED local implication. Let $T\subset T'$ be full $\mathbb Z_p$-lattices with cyclic quotient. Suppose $T\subset L_1\subset p^{-c}T$ and $T'\subset L_2\subset p^{-c}T'$ for integer $c\ge0$. In one common rational direct-sum decomposition suppose
$$L_i=\bigoplus_w B_{i,w}\otimes_{O_w}N_w.$$
Here $O_w$ are maximal orders in finite-dimensional division algebras over finite extensions of $\mathbb Q_p$, with residue fields of $\mathbb F_p$-dimensions $s_w$. The $B_{i,w}$ are full right lattices in the same right space, and $N_w$ is the **same embedded** free left lattice of rank $k_w$ for both $i$. If every $k_ws_w\ge2$, then $p^{2c}T'\subset T$ and $|T'/T|\mid p^{2c}$.

## Why it works

CHECKED. $P=p^cL_2\subset T'$. The group $J=(P+L_1)/L_1$ is a quotient of $(P+T)/T$, hence cyclic. Using a basis of each common $N_w$, it is additively the sum of $k_w$ copies of $(p^cB_{2,w}+B_{1,w})/B_{1,w}$ over $w$. Any nonzero summand before replication has a simple right quotient, the residue field. Thus nonzero $J$ surjects onto an elementary abelian group of rank at least two. Therefore $P\subset L_1\subset p^{-c}T$. Cyclicity turns the exponent estimate into an order estimate.

## Limits

Separate maximal orders do not supply the shared factor. For example $\mathbb Z_p^2$ and $p^{-a}\mathbb Z_p\oplus\mathbb Z_p$ have identical scalar stabilizer orders and arbitrary cyclic index. The paper applies one enlargement to a polarized product containing both varieties and intersects with their coordinate spaces. CITED input to the global argument is weak Lang over finitely generated fields, used as a hypothesis. I did not verify the moduli, mass or integral-order bounds. No unconditional uniform torsion conclusion is asserted here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use. The generator obstruction requires an integral cyclic quotient.
- Uniform boundedness of torsion on abelian varieties (2026-12-26) — PROVED local step in the source's conditional approach. To bypass its global hypothesis one would need uniform joint order control, or a substitute. Scalar multiplicity one defeats this step.
