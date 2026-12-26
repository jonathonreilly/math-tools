---
name: Two blocks of probes with unused coordinates
does: Cancel all incomplete interaction components of a bilinear form and bound what survives by hypergeometric fractions.
use_when: Two symmetric inputs admit comparisons that forget selected coordinates on opposite sides.
kind: comparison
field: Product spaces and analytic number theory
status: proved
checked: CHECKED by Codex using subset orbits, the alternating sum and orthogonality. No verification of the arithmetic comparison kernels.
source: Small ideal kernels, symmetric probes https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weighted-Dilation-Graphs-Smooth-Shifted-Primes-and-Totient-Fibers-September-24-2026/build/sections/03-ideal-kernels.tex#L439-L645
found: 2026-12-26
---

## Statement

PROVED in the ideal operator proof. CHECKED abstract form. Work on a probability product of \(s_1+s_2\) independent groups of \(M\) iid coordinates each, with possibly different laws between groups. Within each group the two original \(L^2\) tests \(F,H\) are permutation invariant. Average out \(\ell\ge1\) slots per group to get \(F',H'\). Mark \(m\ge1\) other slots per group, \(m+\ell\le M\). Call the probes in the two blocks \(I,J\), respectively. Decompose \(F'\) over \(I\) into orthogonal terms \(F_S\) by applying \(1-E_i\) on \(S\subseteq I\) and \(E_i\) on the rest of \(I\), with \(E_i\) averaging slot \(i\). Do the same for \(H_T\) over \(J\). Subsets may include the whole set.

Let \(R\) be a bilinear or sesquilinear form of norm at most one. For every pair of nonempty sets \(A\subseteq I,B\subseteq J\) suppose a comparison form \(C_{AB}\) vanishes on \((F_S,H_T)\) if \(A\cap S\) or \(B\cap T\) is nonempty. Otherwise require \(|(C_{AB}-R)(F_S,H_T)|\le\epsilon\|F_S\|_2\|H_T\|_2\). Then
\[
 \left|\left(R-\sum_{A,B}(-1)^{|A|+|B|}C_{AB}\right)(F',H')\right|
 \le(\theta^{s_1/2}+\theta^{s_2/2}+3^{|I|+|J|}\epsilon)\|F\|_2\|H\|_2,
\quad \theta=\max_{0\le j\le M}
 \frac{\binom{M-m-\ell}{j-m}}{\binom Mj},
\]
with impossible choices zero.

## Why it works

Resolve all original slots by centered versus averaged projections. At fixed degree \(j\) symmetry gives equal energy on every \(j\)-set. Including all probes and avoiding the unused slots keeps exactly the displayed fraction. Independent permutations multiply the fractions even for tests entangled across groups. When both components miss a probe, the alternating sum over nonempty subsets of each missing set is \((-1)(-1)=1\). Count errors by three choices per probe. Regroup exceptions before taking norms as \(R(F_I,H')+R(F'-F_I,H_J)\). For \(M=4,m=\ell=1\), surviving fractions at degrees 1, 2, 3 are \(1/4,1/3,1/4\).

## Limits

Without the averaged slots the top degree survives completely. A joint exchangeable law need not have commuting coordinate projections. To construct comparisons, arrange that the unused input from \(A\) and output from \(B\) disappear, then prove approximation uniformly after conditioning on the shared coordinates. The exponentially many errors can exhaust the gain.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, open). Try conditionally independent slab replicas with a symmetrized observable on either side of a cut. Test the comparison on a shared boundary-only function before increasing replica count. It must reproduce its full pairing, which averaging independent interiors alone cannot reduce. Any gain needs a separate bound on that boundary sector.
- Littlewood-type correlation problems for multiplicative functions (2026-12-26, ARGUED, untested). Use when both ends support spare independent divisor marks. Diagnose failure by testing the comparison on the least oscillatory conditional character.
