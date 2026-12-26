---
name: Multiplying local product-affinity losses under a shared exterior
does: Bound global product affinity by averaging products of conditional singular values.
use_when: Disjoint gadgets across a cut become independent only after fixing both parts of an exterior.
kind: bound
field: Information theory and spin glasses
status: proved
checked: Block norm argument, direction and conditional product case by hand (Codex)
source: https://hexagonmath.org/2612.08048v1 §2, Lemmas 4–5, pp. 5–6
found: 2026-12-26
---

## Statement

PROVED. On finite sets let $P$ be the joint law of $(\xi,X_1,\ldots,X_n)$ and $(\eta,Y_1,\ldots,Y_n)$. Suppose given $(\xi,\eta)=z$ of positive mass the pairs $(X_i,Y_i)$ are independent with joint tables $P_i^z$. Write $a(P)=\|\sqrt P\|_{\rm op}$ with entrywise square root. Then
\[
 a(P)^2\le \mathbb E_z\prod_i a(P_i^z)^2 .
\]
For a local lower test on dependence one may replace each pair by any separate functions of its two coordinates at fixed $z$, increasing the right side. In particular if binary, with determinant $d$ of its square-root table, each squared norm is at most $1-d^2$.

## Why it works

CHECKED. The exterior block is $\sqrt{P(z)}$ times a tensor product. Bound its bilinear form by its operator norm times the two block vector lengths. Their products have squared sum one. Cauchy–Schwarz across blocks proves the claim, including zero blocks. Grouping rows and columns uses the same argument with each subblock norm majorized by its Frobenius norm. In a binary block the two squared singular values sum to one and multiply to $d^2$.

PROVED application. For positive-temperature Gibbs measures, noninteracting regions factor given the exterior. At zero temperature the conditional minimizer sets also factor under uniform sampling of minimizers.

## Limits

One must average the product, not multiply expectations. Conditioning on arbitrary hidden variables instead of labels on the two sides does not justify this block proof. This complements the library's affinity-rank obstruction, which addresses approximate rank. I did not verify the full spin-glass probability estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Shortlist for a two-sided test on separated slices. A large loss vetoes a box. Small conditional losses alone allow the two sides to encode a common bit in incompatible local profiles. Test the profile changes as well. See [the extension](cycle-recovery.md).
