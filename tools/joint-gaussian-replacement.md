---
name: Joint Gaussian replacement with influential labels retained
does: Compare a bounded-degree multilinear observable and its empirical tilt in the same replacement argument.
use_when: A collective fluctuation reweights the law and the tested polynomial need not have low influence everywhere.
kind: comparison
field: Invariance principles
status: proved
checked: CHECKED by Codex for influence counting and the Taylor error sum
source: https://arxiv.org/pdf/2612.41399 · §6.4 Propositions 6.2–6.3, pp. 29–32
found: 2026-12-26
---

## Statement

**PROVED** for finite spectral feature sets. **CHECKED** extension to a fixed bounded feature law. Let $X_i$ be i.i.d. bounded centered real $J$-vectors with identity covariance, $J$ fixed. Form a polynomial $F$ of degree at most $D$ in $N$ blocks, at most one coordinate from each block per monomial, with sum of squared coefficients at most $B^2$. For each label sum the squared coefficients of monomials using it to get $I_i$. Freeze the **choice of labels** with $I_i>\delta$ (leave their random inputs unchanged), and write $n$ for the remaining count. Let $Z=n^{-1/2}\sum_{I_i\le\delta}X_i$. Replace these same remaining blocks by independent standard Gaussian vectors in both $F$ and $Z$, giving $F^G,Z^G$. For every continuous polynomial-growth $\Theta$,
$$\lim_{\delta\downarrow0}\limsup_{N\to\infty}
\sup_F|\mathbb E\Theta(F,Z)-\mathbb E\Theta(F^G,Z^G)|=0.$$

## Why it works

**CHECKED.** $\sum I_i\le DB^2$, so at most $DB^2/\delta$ labels remain non-Gaussian. In one replacement the joint increment is linear in one new block. First and second moments match, including the mixed covariance. With bounded third derivatives the error is at most a fixed constant times $I_i^{3/2}+n^{-3/2}$ by the uniform fixed-degree moment bound. Summation gives $O(DB^2\sqrt\delta+n^{-1/2})$. **CITED** hypercontractive moment comparison in the paper's proof allows smooth approximation on compacts and tail removal. For a quadratic tilt on $Z^G$ the Gaussian average and its orthogonal complement separate. The retained labels still have their original one-site inequalities.

**CHECKED** for the general vector version. For either one-block law and integer $p\ge1$, $\|c+v\cdot X\|_{2p}^2\le c^2+C_p|v|^2$. In the expansion of the $2p$-th moment the linear term vanishes. Bound each odd power of $|v|$ by the two adjacent even monomials using the arithmetic-geometric mean inequality and choose $C_p$ large enough for the resulting coefficients. The constant term is unchanged. Condition on every block except the last, then take the $L^p$ triangle inequality on the right. Induction bounds $\|F\|_{2p}^2$ by $\sum_\alpha C_p^{|\alpha|}c_\alpha^2$ for the hybrid laws, taking $C_p\ge1$ and writing $c_\alpha$ for the distinct monomial coefficients. Apply the same bound to each coefficient of the replaced block with squared coefficient sum at most $I_i$.

## Limits

The general bounded-vector formulation uses the same fixed-feature moment bound. Constants depend on the feature law, $D,J,B$ and the test. The statement alone cannot transfer an exponential tilt of uncontrolled sign. The paper changes density first and approximates the resulting energy and entropy terms. I did not audit all spectral cutoff removals.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open auxiliary test.** Product Haar links admit bounded finite sets of orthonormal real matrix coefficients. Try the replacement jointly on a fixed-degree observable and a normalized plaquette sum. A growing chaos degree, large change-of-measure tails, or dependence on the full unbounded Wilson density defeats direct passage to the desired pressure. The same Gaussian comparison applies to Abelian features.
