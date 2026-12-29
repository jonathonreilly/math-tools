---
name: Pooling directional capacities across extraction depths
does: Extract independent tensor blocks at the minimum of summed directional capacities and pay a finite boundary cost.
use_when: Distinct stages bottleneck on different sides and their variable tests can share one physical priority order.
kind: multiscale
field: Tensor complexity
status: proved
checked: CHECKED by Codex — rederived hash probabilities, the ordered assignment implication and the boundary deficit. The parameter tables were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Staggered-extraction-for-exact-matrix-multiplication-over-every-field-September-24-2026/Staggered-extraction-for-exact-matrix-multiplication-over-every-field-September-24-2026.pdf §§3–5, heterogeneous joint step, recovery and finite schedule
found: 2026-12-26
---

## Statement

**PROVED, stated at the counting step.** Consider trilinear tensors over any field indexed by an unbounded sequence of admissible \(N\). Each variable on a side belongs to one coarse block indexed by a word in \(\{0,\ldots,16\}^{d_N}\). Supported block triples \((I,J,K)\) lie in an ambient family with fixed coordinatewise sum \(S\). A subfamily of \(\exp(NA+o(N))\) targets has isomorphic ideal outputs \(Q_N\), each the corresponding full block with prescribed side-variable windows. Assume the following data before random selection.

* Each first block meets at most \(\exp(N(A-C_X)+o(N))\) ambient triples. Each later variable on side \(W=Y,Z\) has a list of at most \(\exp(N(A-C_W)+o(N))\) compatible targets containing its block. Bounds are uniform. Every ideal variable passing any inherited side deletions lists its own target on the later sides.
* In a monomial of a target passing inherited deletions, the first variable meeting its target window implies compatibility of the second with this target. The first two meeting their windows imply compatibility of the third.
* Each \(Q_N\) has at most \(e^{bN}\) terms, and coefficient-preserving side permutations with polynomially many variable orbits. Within each orbit inherited deletions cost at most \(C/N\), for fixed \(b,C\).

If \(E=\min_W C_W>0\), then for every fixed \(\epsilon>0\), \(\exp(o(N))\) direct copies of the input after inherited deletions suffice to extract at least \(\lfloor e^{N(E-\epsilon)}\rfloor\) independent copies of \(Q_N\) for all sufficiently large admissible \(N\). Fixed errors in the list exponents can instead be subtracted from the capacities. For products whose target and competitor counts multiply with a common order, **add the vectors before taking the minimum**.

## Why it works

Choose \(0<\delta<\min(\epsilon,E)\), a power \(M=37^k\) with \(\log M=N(A-E+\delta)+O(1)\) and a progression-free subset of the residues of size \(M\exp(-O(\sqrt{\log M}))\) (Behrend's equal-norm digits below \(M/2\)). For independent uniform offsets \(a,b'\) and vector \(v\) modulo \(M\), retain blocks with hashes
\[
 a+vI,\qquad b'+vJ,\qquad (a+b'+v(S-K))/2
\]
in that subset, using dot products. A retained triple has equal hashes. Its survival probability is subset size divided by \(M^2\). **CHECKED.** Conditional on this event alone, \(v\) stays uniform. A distinct triple sharing a block collides with probability \(1/M\) since a nonzero difference coordinate is a unit.

Keep a first block only for a unique ambient survivor that is a target, then freeze that list. On later sides require exactly one compatible listed target, and on every side enforce its corresponding window. The ordered implications ensure every surviving monomial gets one assignment. Conversely the only extra losses inside a target are variable deletions. A union bound conditional on its initial survival gives exponentially small failure for eligibility and each otherwise passing variable. Markov at \(1/N\) in each orbit, followed by a polynomial union bound, gives exponentially many good targets in expectation. Apply [orbit repair](orbit-mask-repair.md) in parallel.

**CHECKED schedule.** When three successive stages act on different lots at each time, with positive capacity vectors \(A_1,A_2,A_3\) summing to \(c\mathbf1\), start one lot per tick and retain exact outputs for the next stage. For \(k\ge2\) lots, the sum of the tick minima is
\[
 kc-(\max A_1-\min A_1)-(\max A_3-\min A_3).
\]
The four end ticks have vectors \(A_1,A_1+A_2,A_2+A_3,A_3\), and \(k-2\) interior ticks are balanced. This accounts only for these three stages.

## Limits

The paper derives the counting assumptions from entropy-maximizing joint types and double counting incidences inside fixed coarse classes. Imposing individual type tests where only pooled statistics are forced can invalidate compatibility. Hold the schedule fixed as \(N\) grows, then let the number of lots grow. The hash is a device on labels, independent of the tensor field.

## Tried on

- **ARGUED — SU(2) dyadic blocking (2026-12-26), untested.** Check whether directional error budgets can be pooled *before* a worst-axis bound. Try two successive blocking maps. If their errors multiply after separate operator norms, no common list or compensating sum has been established. A fixed end loss would still have to fit the pressure tolerance.
- **ARGUED — Finite-field matrix multiplication (2026-12-26), worked for the paper's schedule.** Compare the separate minima with the pooled minimum only after fixing physical orders and confirming exact composability.
