---
name: Extend a ranked allocation by a periodic tail
does: Turn prefix inequalities against every packable cost profile into a single periodic schedule valid at every stopping rank.
use_when: Future loads are descending and unused packing capacity can be priced by a constant per recipient.
kind: construction
field: Fair division
status: proved
checked: Codex checked the drop inequality, both floor cases and the repeated-block invariant.
source: https://arxiv.org/pdf/2612.41215v1, pp. 6–11, Definition 2.3 and Lemmas 3.2–3.4
found: 2026-12-26
---

## Statement

PROVED. Assign ranks \(1,\ldots,p\) to \(n\) agents, with \(t_i(k)\) the number assigned to \(i\) up to \(k\). For every nonincreasing \(c_1,\ldots,c_p\ge0\) packable in \(n\) bins of capacity one suppose
\[
\sum_{j:a_j=i} c_j+x_i(n-\sum_j c_j)\le R\qquad(\forall i).
\]
Assume \(x_i\ge0,\ \sum_i x_i\ge1\), \(q\) a positive integer with every \(qx_i\) integral. Put \(D_i(k)=t_i(k)-kx_i,\ b_i=\max_{0\le k\le p} D_i(k)\) including zero. If \(\sum_i\lfloor kx_i+b_i\rfloor\ge k\) for every integer \(p<k<q\), the prefix has an extension by a repeating block of length \(q\) preserving the displayed inequalities at every finite extension.

## Why it works

At ranks \(p<k\le p+q\) cap each count at \(\min(\lfloor kx_i+b_i\rfloor,t_i(p)+qx_i)\). For \(k<q\) the second cap is redundant since \(b_i\le t_i(p)\). For \(k\ge q\) both dominate \(t_i(k-q)+qx_i\), whose sum is at least \(k\). Caps are nondecreasing so a slot is available. Each full block increases counts by at most \(qx_i\), hence repeating never raises discrepancy above \(b_i\).

CHECKED the priced load is \(nx_i+\sum_jD_i(j)(c_j-c_{j+1})\), last next-cost zero. Move each tail drop to a maximizing prefix rank for that agent, deleting it for rank zero. This only lowers item costs, so packing survives, and can only increase the priced expression. Different agents may use different comparisons.

## Limits

Feasibility with the unused-capacity term is stronger than bounding the current load alone. Work in descending rank order. Actual least-cost picking runs the finite word in reverse. I did not verify the asymptotic grid approximation.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct use. A blocking schedule would need nonincreasing nonnegative scale costs and a proved global capacity. Signed differences of free energies do not supply these.
