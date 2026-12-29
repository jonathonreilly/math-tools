---
name: Parallel bit flips by eight rotations and sparse repair
does: Apply many equally spaced controlled bit flips to an address stream while returning an arbitrary auxiliary address to its initial state.
use_when: Cyclic shifts are cheap but a carry could spoil independent bit operations on a large rectangle.
kind: construction
field: Algorithms and reversible computation
status: proved
checked: CHECKED by Codex — Lean verified the integer action and a sharper escape classification. The correction permutation and its count were checked by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integer-multiplication-below-n-log-n-September-23-2026/paper.pdf §5.2, packed selected-bit lemma, using the chunk interchange of §4
found: 2026-12-26
---

## Statement

**PROVED.** Take \(R\)-bit records in lexicographic order. Three address fields \(x,y,z\) independently run through all \(L=fK\) bit values, in any fixed order, with arbitrary positive spectator lengths before, between and after. Let \(R,f\ge1,\ K\ge6,\ 0\le r<K\) be integers. With bit zero least significant, apply \(y_{j_i}\gets y_{j_i}\oplus x_{j_i}\) at \(j_i=r+iK,\ 0\le i<f\), preserving all other bits, including \(z\), and carrying records intact. For \(M\) addresses, \(V=MR,\ A=\lceil\log_2(2V)\rceil\), with lengths and parameters supplied in binary, the fixed multitape cost is
\[
 O\big(V(L^\tau+1)+MA^3+\delta MA(R+A)\big),\qquad
 \delta=\min(1,80(f-1)2^{-K}).
\]
Here \(\tau=1-2^{-50}\) is available for the chunk swaps. The following **CHECKED** variant replaces \(\delta\) by \(1-(1-2^{-K})^{f-1}\).

## Why it works

For each selected bit except the highest, take \(u,w\) to be the aligned \(K\)-bit segments starting there in \(y,z\). Set \(c=x_{j_i}\). Write \(E(a)=1-(a\bmod2)\), \(O(a)=a\bmod2\). Always use current values. Execute
\[
\begin{array}{ll}
u\gets u-cE(w)& w\gets w-cE(u)\\
u\gets u+cE(w)& w\gets w+cE(u)\\
w\gets w+cO(u)& u\gets u+cO(w)\\
w\gets w-cO(u)& u\gets u-cO(w).
\end{array}
\]
Read left to right, then down. On unbounded integers this returns \((u+c(1-2O(u)),w)\). Each line of operation packs into **one** modular shift of an entire chunk by the sum of its signed increments times \(2^{j_i}\). The controls exclude the target chunk, so each shift is invertible. Move that chunk last among the three, rotate within fibers and move back.

**PROVED.** The paper excludes 20 extreme values of each upper \(K-1\) bit guard. Away from them no carries cross segments. The guard exclusions are invariant under the desired map.

**CHECKED refinement.** Set \(n=2^K\). The exact set of starts at which an isolated segment ever leaves \([0,n)\) is given by \(c=1\) and one of these four cases.

| \(u\bmod2,w\bmod2\) | condition |
|---|---|
| 0,0 | \(u=0\) |
| 0,1 | \(u=n-2\) |
| 1,0 | \(w=0\) |
| 1,1 | \(w=n-1\) |

The integer output and table are kernel-checked in [Checks.lean](../work/Checks.lean), theorems rotate_result and escapes. Each case has \(n/2\) starts among \(2n^2\) choices of \(c,u,w\). Disjoint address bits give independent events under counting measure. Their union \(B\) over the \(f-1\) segments has the fraction stated above. Outside \(B\) induction gives no inter-segment carry at any operation.

Let \(S\) be the packed permutation and \(T\) the desired flips except the highest. They agree off \(B\), hence \(S(B)=T(B)\). **Mark the output addresses in \(T(B)\)** by testing \(T^{-1}q\in B\). Membership in \(B\) itself need not be invariant. Extract those records, radix sort by destination \(TS^{-1}q\) and refill the marked holes. Address decoding costs \(O(A^3)\) per record and sorting takes at most \(A\) passes on the extracted set. Flip the remaining single bit separately. At \(f=1\) only this last step is needed.

**CHECKED further saving.** Condition on the selected control bits, still omitting the highest. Join idle segments to the active segment below them. Between consecutive active positions \(i<i+d\), the combined segment has length \(dK\), so the conditional escape fraction is \(2^{1-dK}\) by the table with the control fixed to one. The top active segment may run right to the word end without a guard. Reduction modulo any power of two greater than one preserves parity and commutes with all its updates. Bits below the first active segment stay fixed. Thus it suffices to mark only escapes between consecutive active positions. A specified such pair has probability \(2^{-(d+1)}\) including the intervening zero controls. A union bound gives
\[
 \delta\le\min\left(1,\sum_{d=1}^{f-2}(f-1-d)2^{-(K+1)d}\right)
 \le \min(1,\max(f-2,0)/(2^{K+1}-1)).
\]
Use the same image test for this smaller set. At \(f=2\) no repair is needed. This last simplification uses the table and modular arithmetic by hand.

## Limits

The escape fraction measures a sufficient repair set. Some excursions may self-correct. The calculation uses the full rectangle, with no randomness assumption on payloads. The \(MA^3\) scan can dominate for short records. Lean covers the two integer facts, not the packed tape implementation.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** A small fraction of bad addresses measures work, with no bound on their Wilson mass. Concentrating the entire weight there kills a counting-only estimate.
- **ARGUED — Linear-time multiplication (2026-12-26), open.** For a denser choice of positions, first check whether \(A[1-(1-2^{-K})^{f-1}]\cdot(1+A/R)\) stays bounded. Faster repair alone leaves the cost of moving the chunks.
