---
name: Canceling a braided center by condensation
does: Certifies that a centralizing factor inside a Drinfeld center is itself a center by one dimension equality.
use_when: Stable equivalence has introduced an unwanted auxiliary center and a tensor factorization is hard to exhibit.
kind: algebraic
field: Braided fusion categories
status: proved
checked: Codex checked the dimension accounting and a degenerate counterexample. The categorical module theorem was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dmno-witt-group.html §§4–6, DV 1.33–1.35 and 1.38–1.39
found: 2026-12-28
---

## Statement

**PROVED** DV 1.34. Work over an algebraically closed field of characteristic zero. Let $\mathcal A,\mathcal B$ be fusion categories with bilinear tensor product and $\mathcal X$ a nondegenerate braided fusion category (only sums of units braid trivially twice with everything). Suppose there are additive linear braided tensor functors
$$i:Z(\mathcal B)\longrightarrow Z(\mathcal A),\qquad j:\mathcal X\longrightarrow Z(\mathcal A)$$
whose images centralize one another, i.e. every cross double braiding is the identity. If
$$\mathrm{FPdim}(\mathcal X)\,\mathrm{FPdim}(\mathcal B)^2=\mathrm{FPdim}(\mathcal A)^2,$$
then $\mathcal X$ is braided equivalent to $Z(\mathcal A')$ for some fusion category $\mathcal A'$. Here $Z$ is the Drinfeld center and FPdim of a category is the sum of squared Frobenius–Perron dimensions of its simple classes.

## Why it works

Take the right adjoint of the forgetful functor of $Z(\mathcal B)$ at the unit. **CITED** this gives a connected commutative separable algebra $L$ of dimension $\mathrm{FPdim}(\mathcal B)$, and the embedding $i$ preserves it and its dimension. Condense $i(L)$. Objects centralizing it give local modules by free extension. The module recognition theorem used in §5 identifies the factor as a center when these exhaust the dimension.

**CHECKED** the required dimension of local modules is $\mathrm{FPdim}(Z(\mathcal A))/\mathrm{FPdim}(iL)^2$, exactly $\mathrm{FPdim}(\mathcal X)$. This explains the square and why one needs only the positions of the images. For Witt comparison apply to a product with one braiding reversed.

## Limits

Dimension arithmetic alone does not prove full faithfulness or the module recognition theorem. Dropping nondegeneracy fails. Take $\mathcal B=\mathrm{Vec}$, $\mathcal A=\mathrm{Vec}_{C_2}$ and $\mathcal X=\mathrm{Rep}(C_4)$ with symmetric braiding mapped through vector spaces to sums of units. Dimensions match, but this nontrivial symmetric category cannot be a fusion center, which is nondegenerate.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no direct use.** Ordinary SU(2) has infinitely many irreducibles. Imposing a finite fusion truncation needs independent error control before a dimension identity can say anything about the Wilson theory.
