---
name: Tensor descent for weighted pointwise averages
does: Lift base convergence to a finite-rank extension by making every differenced inner product a base observable.
use_when: Translated factors live in finite fiber bases and shifted weight products stay in the test class.
kind: local-to-global
field: Ergodic theory
status: proved
checked: Finite-module reduction, block estimate and limit order (Codex, by hand)
source: https://hexagonmath.org/2612.08220v1 §4 Proposition 4.3 pp. 19–22, equations (4.6)–(4.9)
found: 2026-12-26
---

## Statement

PROVED in the compact-extension argument. CHECKED sufficient form. Let $(Y,S,\nu)$ be invertible probability preserving with factor $A$. Fix distinct nonzero integers $b_i$, $|w_n|\le1$ and functions $|g_i|\le1$. Suppose all $g_i\circ S^{b_i n}$ have expansions $\sum_{r=1}^{d_i}v_{i,n,r}(a)e_{i,r}(y)$ in fixed finite bases orthonormal conditionally on $A$ (conditional Gram matrix the identity). For $h,k\ge0$ suppose the Cesàro averages in $n$ of
$$w_{n+h}\overline{w_{n+k}}\prod_i \mathbb E\bigl[(g_i\circ S^{b_i(n+h)})\overline{(g_i\circ S^{b_i(n+k)})}\mid A\bigr]\!(a)$$
converge almost everywhere to $L_{hk}$ and $\liminf_{H\to\infty}H^{-2}\sum_{0\le h,k<H}\|L_{hk}\|_1=0$. Then the averages of $w_n\prod_i g_i(S^{b_i n}y)$ vanish almost everywhere in the limit.

## Why it works

Tensor the coefficient vectors, multiplying by $w_n$ once. Conditional Parseval bounds each vector by one and gives exactly the displayed inner products. Replace a length-$N$ average by the average of its $H$ shifts at cost at most $2H/N$. Square and use Jensen. First let $N$ grow at fixed $H$ on a common full-measure set, then integrate the pointwise limsup bounded by $H^{-2}\sum|L_{hk}|$. The hypothesis forces that limsup to vanish almost everywhere. Contract against the finite tensor of basis values at $y$. No interchange of an integral with an uncontrolled limsup is needed.

## Limits

In the paper convergence comes from the base, and averaged smallness from a uniformity seminorm estimate and orthogonality to the infinite Host–Kra factor. I did not verify the selected-law induction or transfinite extension. Arbitrary bounded weights alone do not give the hypothesis.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Vanishing Cesàro averages allow spectral masses arbitrarily close to zero.
- Polynomial return times problem (2026-12-26) — ARGUED, untested. First check whether the differenced base functions stay in the induction class for nonlinear iterates.
