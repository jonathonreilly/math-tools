---
name: Preserving a quotient obstruction through arbitrarily large enlargements
does: Pulls vanishing back from large auxiliary spaces using arbitrarily cheap kernel loss on subdivisions of each fixed enlargement.
use_when: A decomposition is easy to approximate in large windows but its failure at the original width might disappear under extension.
kind: local-to-global
field: Linear algebra and arithmetic geometry
status: proved
checked: CHECKED by hand here via differences of lifts and kernel dimensions. The geometric thin-slot estimates are separate.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L3309-L3442 (§7, proof of transfer of sharpness)
found: 2026-12-27
---

## Statement

**PROVED in §7. CHECKED abstraction.** In a nested family \(V_s\subset V_t\) take compatible subobjects \(A_s=A_t\cap V_s\), \(B_s=B_t\cap V_s\), and \(C_s=V_s/(A_s+B_s)\), in vector spaces or an abelian category with finite additive nonnegative length detecting zero. Suppose each fixed enlargement has finite additive size \(m(s,t)\). For every \(\epsilon>0\) it admits a finite subdivision such that at each step \(u<v\), for \(\pi:V_v\to V_v/V_u\),
\[
 \ell(\pi A_v\cap\pi B_v)-\ell(\pi(A_v\cap B_v))\le\epsilon m(u,v).
\]
Then \(C_s\to C_t\) is injective for every enlargement. If for each \(\eta>0\) some such \(t\) maps a fixed subobject of \(C_s\) to length at most \(\eta\), that subobject is zero. No uniform bound on \(m(s,t)\) as \(\eta\) decreases is needed.

## Why it works

**CHECKED.** For one step send a common projected value to the difference of its \(A_v,B_v\) lifts modulo \(A_u+B_u\). The pullback identities give independence of lifts. Every disappearing class arises this way by writing its representative as a difference upstairs. A zero class means the two lifts can be adjusted downstairs to agree. The kernel of \(C_u\to C_v\) is thus precisely the quotient of the two objects in the display. Kernel lengths for a composite are subadditive. First make \(\epsilon m(s,t)\) arbitrarily small at the chosen finite enlargement. Only after proving injectivity vary \(t\).

**PROVED.** In the paper \(A,B\) impose disjoint conditions. A thin upper bound for common outputs and an exact length for joint lifts differ by at most \(\epsilon\) times the added mass. The approximating contact is a quotient and its length difference is a mixed difference independent of widths. This avoids a threshold depending on the cost of the auxiliary restrictions. The linear argument uses no companion paper. Verification of the actual pair laws uses §§6–7 and the construction culminating in §§33–35.

## Limits

Without the thin estimate take \(V_v=\mathbb R^2\), \(V_u\) the diagonal and \(A_v,B_v\) the two coordinate lines. Both pull back to zero, but a whole class dies. A fixed error per step can grow on subdivision.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open for a linearized obstruction.** If the missing estimate is encoded by a quotient of boundary data modulo two families of fillings, first test equality of projected common data and jointly liftable data after one collar enlargement. A nonzero lost class persisting under arbitrary refinement kills the method. There is no additive length or exact pullback for log partition functions supplied by the two-slice inequality.
