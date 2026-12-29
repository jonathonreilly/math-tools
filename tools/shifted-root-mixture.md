---
name: Recovering convex decompositions from paired sign grids
does: Write a polynomial with alternating signs on two shifted grids as a convex combination of endpoint products.
use_when: Two positivity tests are evaluations of a shared monic polynomial and the desired extreme constructions have interlacing roots.
kind: construction
field: Representation theory and quantum information
status: proved
checked: CHECKED by Codex for the affine span, degenerate intervals and product weights.
source: https://doi.org/10.5281/zenodo.25645065 Main note §9.2, Theorem 6 and Lemma 8, pp. 34–37.
found: 2026-12-28
---

## Statement

**PROVED** for step 1. **CHECKED** rescaling. Take real \(l_1>\cdots>l_d\), \(d\ge2\), \(0<h\le\min_j(l_j-l_{j+1})\), and real weights \(\sum_i p_i=1\). Put
\[
 D_i=\prod_{k\ne i}(l_i-l_k),\quad
 Q(x)=\sum_i p_i\prod_{k\ne i}(x-l_k),\qquad p'_i=Q(l_i-h)/D_i .
\]
Then \(p_i,p'_i\ge0\) for all \(i\) iff \(p\) is a convex combination of vectors \(\big(\prod_{j=1}^{d-1}(l_i-r_j)/D_i\big)_i\) with \(r_j\in\{l_{j+1},l_j-h\}\).

## Why it works

**CHECKED.** At \(l_i\) and \(l_i-h\) the sign of \(Q\), unless zero, must be \((-1)^{i-1}\). Thus there is a root in each disjoint interval \([l_{j+1},l_j-h]\), including a forced zero at a collapsed interval. Monicity and degree exhaust the roots. Choose each endpoint independently with mean the actual root in that interval. Taking the expectation of the product recovers \(Q\) exactly. Conversely any such endpoint product satisfies the signs.

**CITED** branching and squared Wigner coefficients in the source give the application to a \(U(d)\)-invariant density on \(\mathbb C^d\otimes V_\mu\), \(V_\mu\) irreducible with integral dominant weight \(\mu\). With \(h=1,\ l_i=\mu_i-i\), let \(p_i\) be traces on the \(\mu+\epsilon_i\) blocks and \(p'_i\) traces of partial transpose on the \(\mu-\epsilon_i\) blocks, writing zero for absent blocks. The rotation averages of \(e_d\otimes\phi_\nu\), with \(\phi_\nu\) unit in the interlacing \(U(d-1)\) component \(\nu\), give the two evaluation formulas with roots \(\nu_j-j-1\). Choosing \(\nu_j=\mu_{j+1}\) or \(\mu_j\) realizes every endpoint. The formulas extend by linearity. After stripping fixed factors, vary one root at a time from its lower endpoint. The differences are independent by evaluation at the respective lower endpoints, spanning the affine variation of the remaining monic polynomial. Multiplicity one makes block traces sufficient. Thus positive partial transpose here supplies an explicit separable decomposition.

## Limits

If the grids cross, the required intervals may disappear. Multiplicities can hide off-diagonal matrix data. The representation formulas were used as inputs, not rederived. The decomposition need not be unique.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, no direct use. A symmetry reduction would first need two compatible grids of scalar positivity conditions. Repeated irreducible components with free matrix entries already defeat the scalar argument.
