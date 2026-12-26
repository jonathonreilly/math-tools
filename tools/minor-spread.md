---
name: Equal spread of sums and products under minor weights
does: Compute the variance of an additive circle statistic through a single multiplicative moment.
use_when: A subset sum has determinant times trigonometric Vandermonde weights.
kind: algebraic
field: Determinantal identities
status: proved
checked: Codex checked the endpoint frequency replacements and Plücker signs.
source: https://hexagonmath.org/2612.08213v1 §3, equal spread theorem
found: 2026-12-26
---

## Statement

PROVED. Let $2\le k\le n-2$, $A$ a real $k\times n$ matrix, $\theta_1<\cdots<\theta_n<\theta_1+\pi$ and $v_j=e^{2i\theta_j}$. For $k$-subsets let $c_S=\det A_{:,S}\prod_{i<j\in S}\sin(\theta_j-\theta_i)$ in increasing column order, $w_S=c_S/\sum_T c_T$ with nonzero denominator. Put $x_S=\sum_{j\in S}v_j$, $y_S=\prod_{j\in S}v_j$, $p=\sum w_Sx_S$, $q=\sum w_Sy_S$. Then
$$\sum w_S|x_S-p|^2=\sum w_S|y_S-q|^2=1-|q|^2.$$
The algebraic identity holds even with signed weights.

## Why it works

CHECKED. Form $f_l=\sum_j e^{2il\theta_j}A_{:,j}$ and take consecutive frequencies $-h,\ldots,h$ with $h=(k-1)/2$. Cauchy–Binet gives the normalizer times $(2i)^{\binom k2}$. Multiplying by $x_S$ raises one frequency, so collisions leave only the right endpoint. Conjugation lowers the left. Doing both gives the original list plus the list with both endpoints extended. Multiplication by $y_S$ shifts all frequencies together. Holding the interior fixed and writing $a,b,c,d$ for frequencies $-h-1,-h,h,h+1$, the identity reduces to $[ab][cd]-[ac][bd]+[ad][bc]=0$.

## Limits

ARGUED. Interpretation as a variance requires nonnegative weights. The consecutive frequencies are what make the two surviving terms exact. I did not check the tiling-independent energy applications.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no transfer established. A proposed character expansion would first have to produce one common real minor system and this Vandermonde factor. General Wilson weights need not have that form.
