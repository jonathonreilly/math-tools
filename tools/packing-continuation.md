---
name: Continuation of packing constraints by chain tests
does: Tighten a resistance threshold while preserving partition capacities by solving simultaneous constraints only on nested partitions.
use_when: The desired low-cost edge set depends discontinuously on the matrix being chosen.
kind: construction
field: Convex optimization on graphs
status: proved
checked: CHECKED by Codex for the ramp inequality, chain reduction and rounding of the baseline.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-polynomial-time-construction-of-strong-thin-trees-September-23-2026/paper.pdf §3, capacity ramp and feasible continuation response, §2 for the geometric response
found: 2026-12-26
---

## Statement

**PROVED (one-step reduction).** Let \(H\) be a finite connected loopless multigraph on at least two vertices with \(m\) distinct edges counting copies, \(b_e\) their incidences. Work on the zero-sum space with a nonempty compact convex family \(\mathcal K\) of positive definite matrices. Put \(\kappa=1/(m+1),\ t=\kappa/32\). For \(s>0,\ X\in\mathcal K\) define
\[
 p_e=\min(2,1/(s b_e^TX^{-1}b_e)),\qquad u_e=(p_e-1)_+ .
\]
Suppose every partition into \(d\) parts has crossing sum of \(u+\kappa\) at least \(Q(d-1)\). Take \(0<\delta<Q\). Call edges with \(u_e>0\) active. For every chain of partitions under refinement whose old slacks are \(\le1\), suppose one can find \(Y\in\mathcal K,\ 0\le y_e\le1\) with \(Y\succeq6s y_e b_eb_e^T\) on each active edge, giving crossing sums at least \((Q-\delta)(d-1)\) on that chain for capacities
\[
 a_e=\kappa+\min(1,u_e+t(5y_e-4))
\]
on active edges and \(\kappa\) elsewhere. Then a **single** \(Y\) gives the original invariant on all partitions at \(X^+=(1-t)X+tY,\ s^+=(1+t)s,\ Q^+=Q-\delta\).

## Why it works

Any slack above one absorbs \(4tm<1\). The downward closure of the feasible vector of new slacks using \(a_e\) is closed and convex by compactness and concavity. If no simultaneous response exists, separation gives probability weights on partitions for which the maximum weighted slack is negative. Minimize that maximum and break ties by maximizing the weighted squared part count. Move equal mass from incomparable partitions to their meet and join. Crossing indicators sum to no more after the move. The two part counts sum to at least as much, by counting edges and components of the bipartite incidence graph of the parts. Their squares sum to strictly more since the extremes spread farther apart. Nonnegative capacities ensure the maximum cannot increase. This forces a chain.

**CHECKED.** From \(X\succeq sp_e b_e b_e^T\), the new uncapped inverse resistance divided by \(s^+\) is at least \(((1-t)p_e+6ty_e)/(1+t)\). Subtract \(p_e+t(5y_e-4)\) and multiply by \((1+t)/t\) to obtain \((1-5t)y_e+4+4t-2p_e\ge0\). Capping and truncating give \(u_e^++\kappa\ge a_e\). At any stage the total artificial capacity is less than one, so active crossing counts exceed \(Q(d-1)-1\), hence reach \(\lfloor Q\rfloor(d-1)\). The tree packing criterion applies.

## Limits

Near-tight parts have internal active cuts larger than \(Q-2\) by splitting a part and subtracting the old inequality. The paper uses this to invoke its geometric chain response. The reduction does not furnish that response. For computation the paper spends an additional margin of the same size as the step loss. I did not check the entire rational ellipsoid implementation.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** Before considering nested block constraints, test the meet/join inequality on two crossing cuts. A signed connected free energy need not be a nonnegative edge capacity. No such representation is known here.
