---
name: Partial Latin supports for Koszul filtrations
does: Build larger cubic quiver potentials with certified vanishing of negative Ginzburg cohomology.
use_when: A sparse tensor has unique completions for occupied pairs and one arrow multiplicity must stay fixed.
kind: construction
field: Noncommutative algebra
status: proved
checked: Codex checked the coordinate colon calculation and preservation of pair injectivity. The recursive flag tables were not replayed.
source: https://hexagonmath.org/2612.05766v1 §5.3 Proposition 5.2 and §§7.1–7.2 Proposition 7.1
found: 2026-12-22
---

## Statement

PROVED. Over a field, take three nonempty finite arrow sets $I_i$ around a directed triangle (indices mod 3). Use the cyclic cubic tensor with nonzero coefficients precisely on $S\subset I_0\times I_1\times I_2$. Require every index to occur and all projections to pairs to be injective. Put $B_i(U)=\{w_{i+2}:w\in S,w_i\in U\}$.

Take families $\mathcal F_i$ of subsets of $I_i$ containing the empty and full sets. For every nonempty member designate a split $U=J\sqcup\{x\}$ with $J\in\mathcal F_i$. Require
$$D=I_{i+1}\setminus\{w_{i+1}:w\in S,\ w_i=x,\ w_{i+2}\notin B_i(J)\}$$
to be nonempty in $\mathcal F_{i+1}$ and $B_{i+1}(D)$ to equal $I_i$ if $J\ne\varnothing$, otherwise $I_i\setminus\{x\}$. These conditions give Ginzburg regularity (no negative cohomology in the Ginzburg differential graded algebra).

To extend, fix $\alpha\in I_0,z_0\in I_1$, and a nonempty family of nonempty $L\subset I_0\setminus\{\alpha\}$. Require the cell $(\alpha,z_0)$ empty, every designated addition of $z_0$ to preserve $B_1$, and for each $L$ require $I_0\setminus L\in\mathcal F_0$ with full $B_0$ image and every direction-2 designated $D$ to meet $\{\alpha\}\cup L$. Choose any such $L$. Add a fresh symbol $y$ and distinct fresh columns $z_b$ for $b\in L$. Insert $(\alpha,z_0,y)$ and $(b,z_b,y)$. A new certificate exists with **any** new column replacing $z_0$ for the same family.

## Why it works

In the graded dual construction the product with $x$ maps basis vectors to zero or distinct scaled coordinate vectors. Modulo the old image its kernel is exactly $D$. Its products fill the required degree-two colon by the $B_{i+1}$ test, and a nonempty $D$ generates degree three. This closes the Koszul filtration. CHECKED that new rows paired with the fresh symbol are distinct, as are new symbol-column pairs, and the sole old row-column pair was vacant. The stronger recursive assertion is the flag construction of Proposition 7.1.

## Limits

Pair uniqueness alone does not certify the filtration. Full supports may require a different basis or resolution. I did not replay the boundary examples, mutation formalization or every enlarged flag.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A Wilson intertwiner product has genuine linear combinations, so the coordinate kernel test is unavailable.
