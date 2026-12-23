---
name: Adding thresholds by multiplication of rational functions
does: Combines two support certificates by adding their orders at infinity and converts all collisions into a separate alternative.
use_when: Two configurations must use distinct sites unless a named exceptional event occurs.
kind: logic
field: Algebraic proof systems
status: proved
checked: CHECKED by Codex by partial fractions, a Vandermonde argument and a direct calculation of the extra-point update.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000051-key-agreement-from-symmetric-actions/tex/counting.tex#L9-L25 (Threshold formulas), https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000051-key-agreement-from-symmetric-actions/tex/counting.tex#L50-L60 and https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000051-key-agreement-from-symmetric-actions/tex/counting.tex#L102-L125 (addition), https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000047-key-agreement-from-any-code/tex/averaging.tex#L25-L29 (one more vanishing moment).
found: 2026-12-22
---

## Statement

**PROVED** in note 51 over a sufficiently large finite field of characteristic two. **CHECKED** algebraic form over any field with enough distinct points. Give each site $p$ a distinct label $a_p$ in the field. A certificate of threshold $i\ge1$ on a set of allowed sites is a vector $c$ supported there with
\[
 F_c(z)=\sum_p c_p/(z-a_p)=z^{-i}+O(z^{-i-1})
\]
as a formal Laurent series at infinity. A certificate exists exactly when at least $i$ sites are allowed. One can also reserve $i$ distinct extra sites, all allowed only if an alternative $E$ holds. This realizes the disjunction of the ordinary threshold and $E$.

Given thresholds $i,j$ with allowed ordinary sets $A,B$ such that membership in both implies $E$, reserve $i+j$ extra labels shared across the two certificates. Extend by zeros as necessary. There is a bilinear construction of a threshold $i+j$ certificate on $A\cup B$ with the same alternative. Its ordinary coefficients at $p$ use only terms containing at least one of $c_p,d_p$. Only simultaneous use of a label generates a double pole.

## Why it works

**CHECKED.** The first $i$ coefficients are $\sum_p c_p a_p^k$ for $0\le k<i$. Vandermonde invertibility on $i$ chosen labels gives existence. On fewer labels, the first zero moments already force every coefficient to vanish.

Multiply $F_cF_d$. At $p$ the double pole has coefficient $c_p d_p$, while the simple pole has coefficient
\[
 c_p\sum_{q\ne p}\frac{d_q}{a_p-a_q}
 +d_p\sum_{q\ne p}\frac{c_q}{a_p-a_q}.
\]
All double poles require $E$. Replace their sum by simple poles on the $i+j$ extra labels by matching just the first $i+j$ Laurent coefficients via one fixed inverse Vandermonde matrix. This is linear in the double-pole coefficients, so the final rule is bilinear. When $E$ is false the correction is zero. The leading product term is $z^{-(i+j)}$ as required. A balanced binary tree merges many certificates if every cross-family collision implies the same alternative. Reserve enough labels for the total threshold.

**CHECKED** related update from note 47. Let $u$ have its first $t$ moments zero, $u_o=1$ and $u_k=0$ at a newly allowed label $k\ne o$. For $p\ne k$ set $v_p=(a_o-a_k)u_p/(a_p-a_k)$ and take $v_k=-\sum_{p\ne k}v_p$. Then $v_o=1$. Multiplying the identity $(a_p-a_k)v_p=(a_o-a_k)u_p$ by $a_p^r$ and summing propagates the zero moment through degree $t$.

## Limits

**CHECKED.** Distinct labels and enough reserve points are essential. The collision condition gives a logical disjunction even if the numerical double-pole coefficients happen to cancel. Multiplication preserves the required initial terms, not the whole rational function after pole replacement. The source's realization costs in its particular proof calculus have not been verified.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, no direct use.** One could combine certificates for disjoint defect supports and send overlaps to a separate case. Unless the overlap case is itself small with a cutoff-uniform cost, the alternative can always fire. This exact field calculation gives no control on positive weights.
- **Proof complexity (2026-12-22) · ARGUED, untested.** For lower-bound questions involving pigeonhole formulas, first check whether a candidate restricted proof system permits the bilinear merge and the linear reassignment of poles at low cost. The algebra alone does not settle proof length.
