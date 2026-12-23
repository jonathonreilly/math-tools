---
name: Partition rank from a count of infinitesimal lifts
does: Split a derivative tensor into low partition rank and a remainder controlled by the deficit of lifts at a zero.
use_when: Linearizing a polynomial system leaves nonlinear obstructions which can be counted more easily than solved.
kind: algebraic
field: Multilinear algebra
status: proved
checked: Codex checked the product-rule count, multiaffine zero bound and worst-ratio summation.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000211-partition-rank-vs-analytic-rank/partition-rank-vs-analytic-rank.pdf (§4, pp. 7–9, Proposition 4.2 and §§6–7, pp. 10–13)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(G:K^n\to K^m\) be specified by polynomials over a finite field of order \(Q\), \(G(p)=0\), \(s=\operatorname{rank}G'(p)\), and \(d\ge1\). Put \(R=K[e_1,\dots,e_d]/(e_i^2:1\le i\le d)\) with augmentation ideal \(\mathfrak m=(e_i)\). Define
\[
 t=(2^d-1)(n-s)-\log_Q\#\{z\in\mathfrak m^n:G(p+z)=0\}.
\]
Then \(t\ge0\). The coefficient of \(e_1\cdots e_d\) in \(G(p+\sum e_i y_i)\) splits as \(A+B\) with \(\operatorname{prank} A\le(2^d-1)s\), \(-\log_Q\Pr[B(y)=0]\le t\) for independent uniform \(y_i\). Partition rank counts products of a scalar multilinear form on a nonempty input subset with a vector multilinear map on its complement, allowing a constant vector.

## Why it works

**CHECKED.** Translate \(p\) to zero. Use \(s\) independent components \(g_i\) and complementary linear coordinates \(w\) as formal coordinates. Invertibility of the linear part suffices since all evaluations occur in a nilpotent ideal. Write \(G=\sum g_i M_i+\kappa(w)\). The product rule leaves \(2^d-1\) assignments per \(i\), as \(g_i(0)=0\). A lift is exactly \(g=0\) and \(\kappa(w)=0\), so the latter has probability \(Q^{-t}\) under uniform nilpotent \(w\).

Fix all nonsingleton coefficients in \(w\). Its top output equation is multiaffine in singleton coefficients with fixed multilinear part. Dropping the constant term in one variable at a time can only increase zero probability, since a nonempty affine fibre has the same size as its kernel. This bounds the remainder's analytic rank. No factorial division is involved.

**PROVED.** The paper engineers random such systems with expected remainder rank at most half the input analytic rank and expected main cost at most \(d2^{d+1}\) times it for \(Q\ge4^{(d+1)^2}\). Taking a worst ratio on fixed spaces bounds the ratio by \(d2^{d+2}\). With scalar extension and descent this gives \(\operatorname{prank}T\le(2k)^{2k}\operatorname{arank}T\) for every \(k\)-linear scalar tensor, \(k\ge2\), using its last slot as output dual. I did not verify every parameter of the randomized construction.

## Limits

The lift count is in the specified ring and depends on the chosen polynomials. Zero deficit need not imply geometric smoothness. In characteristic two \(x^2=0\) imposes no constraint on a square-zero increment.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No direct transfer from finite-field lift counts to positivity or transfer spectrum.
- **Sharp partition versus analytic rank constants (2026-12-22), ARGUED, open direction.** Measure how many input subsets in the product expansion actually survive. If all do, this accounting retains exponential dependence on order.
