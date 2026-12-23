---
name: Punctured affine moment identities
does: Prescribe a global Gram defect while all retained full affine lines have zero Gram sum.
use_when: A local incidence condition requires exact cancellation but a global normalization must survive.
kind: construction
field: Finite geometry
status: proved
checked: Codex checked the power sums, restriction to lines and the effect of deleting interpolation nodes.
source: https://arxiv.org/html/2610.17090v1 §8.4.2 on family 197, Proposition 2.3
found: 2026-12-22
---

## Statement

**CITED** idea, **CHECKED** version. Let $K$ contain $\mathbb F_q$, let $n\ge1$ and choose distinct holes $h_1,\ldots,h_m\in\mathbb F_q^n$. Suppose polynomials $P_i$ over $K$ of total degree at most $d$ interpolate $P_i(h_j)=\delta_{ij}$ and $2d\le q-2$. Put $x_v=(P_i(v))_{i=1}^m$ on the complement $U$. Then
\[
 \sum_{v\in L}x_vx_v^\top=0
 \quad\text{for every full affine line }L\subset U,\qquad
 \sum_{v\in U}x_vx_v^\top=-I_m .
\]

## Why it works

Restrict each product $P_iP_j$ to a line. Each positive power through $q-2$ has sum zero over the field by multiplication by a generator, and the constant sums to $q=0$ in $K$. Partition the full space into parallel lines to get global zero before deleting nodes. The holes remove the standard basis outer products. To construct examples, use the lower set of multi-indices $|\alpha|\le d$ and distinct entries $c_0,\dots,c_d$. Take nodes $(c_{\alpha_1},\ldots,c_{\alpha_n})$. The polynomials $\prod_{j=1}^n\prod_{s<\alpha_j}(X_j-c_s)$ have triangular evaluation matrix ordered by total degree and nonzero diagonal. Invert it to obtain the required interpolation.

## Limits

Use transpose, without field conjugation. Degree $q-1$ already fails on a full line. Lines through a hole cannot simply be shortened. The source's degree balancing, girth and group realization are additional requirements.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no direct use seen.** In a positive real Hilbert space a sum of positive rank-one terms vanishes only term by term. The finite-field identity has no such positivity.
