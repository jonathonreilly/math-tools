---
name: Sign splitting of complementary spin walls
does: Recovers conditional stochastic order and an exact separating contour for a coupled hard-constraint spin system.
use_when: An auxiliary edge color has no usable order until walls are summed out and only certain exploration histories are safe.
kind: comparison
field: Planar lattice models
status: proved
checked: CHECKED by Codex by decomposing the parity equations and deriving the one-triangle counterexample. No verification of the external crossing theorems.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Gaussian-free-field-limits-of-weighted-integer-Lipschitz-heights-October-6-2026/paper.pdf §2, cell weights, open cuts and conditional order
found: 2026-12-22
---

## Statement

**PROVED.** Work on a finite connected triangulated disk of the triangular lattice, with two signs \(B,W\) per vertex. Forbid both changing on one edge. Give each edge with a change weight \(x\in[1/\sqrt2,1]\), other edges weight 1. Partition edges by upward elementary triangles, clipping boundary cells to single edges as needed. For a full cell take \(q=x^2\), for a clipped edge \(q=x\). Augment independently given spins by splitting each local weight into the following contributions.

| Status | Required | Weight |
|---|---|---|
| open of sign \(s\) | \(B\equiv s\), unrestricted \(W\) | \(q\) |
| closed | both constant | \(1-q\) |
| closed | \(B\) mixed, \(W\) constant | \(q\) |

Allow deterministic \(B\) pins and a common set \(E_0\) of edges enforcing \(W\) equality. In every feasible history recording first spins and cell statuses, recording **all** first spins of every inspected cell and no \(W\) labels, the remaining \(B\) and statuses are positively associated, with \(-<+\) and open minus \(<\) closed \(<\) open plus. Ordered histories on identical observation sets give stochastic order. Extra plus pins in the upper or minus pins in the lower law are allowed. A simple interior honeycomb circuit whose upward cells are all open of one sign, crossed by no equality edge, separates the two sides given their fixed \(B\) layers and separate side constraints. Crossing cells impose no second-spin condition.

## Why it works

**PROVED, CHECKED.** A triangle cannot have both signs mixed. A mixed sign changes on two edges. Summing the table therefore gives the original weights. Conditional on \(B\), second-spin walls have even incidence around each triangle. On a mixed triangle the only possible wall edge is forced absent. On every other triangle its constraints involve only one \(B\) sign. Since the triangles generate cycles, the two wall families can be chosen independently.

For each sign form edge activities \(a^s\) equal to \(x\) on unobserved homogeneous cells of that sign, 1 on its observed open cells and 0 elsewhere and on \(E_0\). Let \(Z(a)=\sum_w\prod_{uv:w_u\ne w_v}a_{uv}\). Apart from fixed history factors and support indicators the marginal is
\[
 \tfrac12 Z(a^+)Z(a^-)\prod_{\text{unobserved mixed cells}}q .
\]
The half removes the duplicate global label. \(Z\) increases and is log-supermodular by the ferromagnetic bond covariance inequality (CITED and rederived in §2). Sorting \(B\) increases the available union and retains the intersection for plus, in reversed order for minus. Mixed-cell factors satisfy the same sorting inequality. Apply FKG also with the law index as one extra bit. Given \(B\), the two open subsets are independent, each weighted by its Bernoulli factors times \(Z\) for allowed edges. The plus subset increases, the minus subset decreases. This restores joint order without asserting a lattice condition on the raw density.

## Limits

**CHECKED.** Conditioning a single triangle only on closed gives two homogeneous weights \(1-q\) and six mixed weights \(q\). The correlation of two distinct first spins is \((1-2q)/(1+2q)\), negative for \(q>1/2\). On a torus the triangle equations miss noncontractible cycles. The argument cannot ignore winding constraints.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed for the naive center split.** For chosen lifts of quotient links, the remaining center interaction on a plaquette has coefficient proportional to the trace of their ordered product, of either sign. Test for a negative coupling before invoking ferromagnetic covariance. Even a positive local representation would have to keep the torus constraints.
- **Planar loop models · ARGUED.** Try other loop fugacities only after checking independence of the two restricted wall spaces and positivity of the table.
