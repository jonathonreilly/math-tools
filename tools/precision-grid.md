---
name: Interpolating on one affine grid across short precision intervals
does: Compute the exact kernel loss for a simplex of polynomial evaluations and charge short readings to a single filtered output.
use_when: Local comparisons are valid to fewer digits than the length one wants to bound.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED the integral basis change, valuation formula, segmented image inequality and failure with separate translations.
source: https://hexagonmath.org/2612.07056v2 §12.5 pp. 57–58, §§38.3–38.4 pp. 223–224
found: 2026-12-26
---

## Statement

PROVED for the evaluation system in the paper. CHECKED finite-module form. Fix prime $\ell$, $h,m\ge1$, $d\ge0$, $R=\mathbb Z/\ell^m$, $\mathcal N=\{\nu\in\mathbb N^h:|\nu|\le d\}$. Evaluate formal polynomials of total degree at most $d$ over $R$ at $v+A U\nu$, multiplying each output by an arbitrary unit. Here $v\in R^h$, $U\in GL_h(R)$ and integer $A$ are common to all rows. Then
$$\log_\ell|\ker E|=\sum_{\mu\in\mathcal N}\min\left(m,\ |\mu|v_\ell(A)+\sum_i v_\ell(\mu_i!)\right).$$
Use $v_\ell(0)=\infty$, with $0\cdot\infty=0$. The sum of $|\mu|$ equals $\binom{d+h}{h}hd/(h+1)$.

For a finite filtered $\ell$-group $K$ with each successive piece embedded in such a coefficient module of width $m_\tau$, suppose each row on every piece has the same image size as the corresponding graded map of **one** filtration-preserving homomorphism $e_\nu:K^{(\nu)}\to H^{(\nu)}$ of finite filtered groups. Then
$$\log_\ell|K|\le \sum_\nu\log_\ell|\operatorname{im}e_\nu|+\sum_\tau\log_\ell|\ker E_\tau|.$$
Filtrations are finite from the whole group to zero. Widths and grid data may vary between pieces.

## Why it works

CHECKED. Undo the affine automorphism $v+UX$, then use monic products $\prod_i\prod_{j<\mu_i}(X_i-Aj)$ starting with $j=0$. Their evaluation matrix is the unitriangular matrix $\prod_i\binom{\nu_i}{\mu_i}$ times a diagonal with entries $A^{|\mu|}\prod_i\mu_i!$. Count kernels coordinatewise. The degree sum follows by adding a slack coordinate and using symmetry. For each piece, bound the joint image by the product of coordinate image sizes. The graded image of $e$ at level $i$ is a quotient of $e(F_i)/e(F_{i+1})$ for descending source filtration $F_i$. The latter sizes telescope.

PROVED application. The exterior pieces cost nothing by separate full-image or zero-source bounds. Only the central segments pay the valuation loss. A dimension-$r$ jet cost of order $R_0^{r+1}$ is spread over $\binom{d+h}h$ rows with $d$ a small fixed fraction of $R_0$ and $r<h$, against a linear loss at each receiving end.

## Limits

CHECKED. For $h=2,d=1,A=1,U=I$, translating row $\nu$ by $-\nu$ collapses all three evaluations to the constant coefficient. A single translation gives an invertible map. Unrelated maps for different pieces can also count a receiving image many times. The arithmetic construction of common data and the cited tensor length theory were not replayed.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED, no direct use. Independent estimates at retuned couplings cannot be combined this way. There is no identified polynomial filtration with the required exact image lengths.
- Effective separation of division points (2026-12-26) · ARGUED, open. The kernel formula is explicit. A first obstruction is an ineffective choice of the common scale or unboundedly many chargeable segments.
