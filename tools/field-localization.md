---
name: Localizing near-top coefficients at a single affine intersection
does: Extract a coefficient with many exponents close to a prime minus one by evaluating a low-degree numerator at one point.
use_when: A rational generating function has independent affine denominators and a small total deficit.
kind: algebraic
field: Enumerative combinatorics
status: proved
checked: CHECKED by hand the degree cutoff, signs and extension from tree incidence to invertible matrices.
source: https://arxiv.org/pdf/2612.36748v1 Theorem 6.2 pp. 15–16 and supplement Theorem S4.3 pp. 30–31
found: 2026-12-29
---

## Statement

PROVED for interval sites. CHECKED general form over $\mathbb F_p$, $p$ prime. Let $x,y$ be lists of variables, $y$ of length $c\ge1$, and $L=yC+xD$ a row of $c$ linear forms with $C$ invertible. Let $R(x,y)$ be a polynomial of total degree $d$, $\kappa,\nu$ nonnegative multi-indices in $y,x$ respectively, $d+|\kappa|<p-1$ and every $\nu_i<p$. Then with $Y=(\mathbf1-xD)C^{-1}$,
$$[x^\nu y^{(p-1)\mathbf1-\kappa}]\frac{R(x,y)}{\prod_j(1-L_j)}
=[x^\nu]Y^\kappa R(x,Y).$$

## Why it works

CHECKED. Truncate each geometric factor to $(1-L_j)^{p-1}$ since the discrepancy is divisible by $L_j^p$ and the target has all exponents below $p$. Multiply by $y^\kappa$, sum over all $y$ and multiply by $(-1)^c$. Power sums require each exponent to be a positive multiple of $p-1$ and the degree budget permits only the first. The result has degree at most $d+|\kappa|$ in $x$. At each fixed field value of $x$, change coordinates to $L$. The product is the indicator that no coordinate is 1. Expand by inclusion-exclusion. Any free coordinate sums to zero by the same degree bound, leaving the all-ones term with cancelling sign. Low degree promotes equality of functions to a polynomial identity.

## Limits

PROVED application. In [interval sites](interval-sites.md), merge variables per type, obtaining unlabelled counts per type. Choose $c$ types whose endpoint pairs form a spanning tree. Their cell indicator rows form $C$, unimodular by consecutive differencing and tree leaf removal. The boundary numerator has degree at most $c-1$. Give the tree types multiplicities $p-1-\kappa_i$. The remaining polynomial can encode a permanent. I did not verify every embedding in §S5. At the cutoff $d+|\kappa|=p-1$ the free-coordinate cancellation is no longer guaranteed.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no direct use. Field coefficients do not retain the order needed for a log-pressure bound.
