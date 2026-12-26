---
name: Freezing a growing reference box
does: Transfer a preliminary mixing length with excess exponent below the comparison budget to a fixed physical box at all finer cutoffs.
use_when: A rough estimate has the wrong exponential scale but matching two cutoffs costs only a small error per coarse cell.
kind: multiscale
field: Asymptotically free spin models
status: proved
checked: CHECKED the exponents, quantifier order and bulk cancellation here. The hypotheses for Wilson theory remain open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-canonical-massive-continuum-limit-of-the-two-dimensional-O3-model-October-4-2026/massive-continuum-o3.pdf §8.1, uniform reference-box test, also §13 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-mass-bounds-for-the-two-dimensional-O4-model-September-23-2026/paper.pdf §9, comparison of cutoffs and lower bound
found: 2026-12-22
---

## Statement

**PROVED** in the two-dimensional applications. **CHECKED** in this dimension-independent form. Let \(L>1\) be an integer, \(d\ge1\) a dimension, \(K,N\) cutoff depths. Write
\[
 F_N(M)=\log Z_N(ML^N),\qquad D_N(M)=2^d F_N(M)-F_N(2M)
\]
for positive partition functions on cubes, with one coupling per depth on both boxes. Suppose the following hold uniformly, also in any common terminal parameter under consideration.

1. For large \(K\), \(D_K(M)\le C(1+ML^K)^p e^{-cML^K/X_K}\) when \(ML^K\ge C X_K\), where \(p\ge0,\ C,c>0,\ X_K>0\), \(\limsup K^{-1}\log_L(X_K/L^K)\le a\).
2. There are \(b>0,C',\epsilon>0\) and scalars \(v_N\) independent of the period. For all large \(K\), all \(N\ge K\), and every sufficiently large admissible \(m\) with \(m^d L^{-bK}\le\epsilon\),
\[
 |F_N(m)-v_Nm^d-F_K(m)+v_Km^d|\le C'm^d L^{-bK}.
\]
Admissible sides include all sufficiently large fixed multiples of dyadic integers (one fixed multiplier suffices). A direct estimate on \(D_N-D_K\) of the resulting order suffices too.
3. \(\max(a,0)< b/d\).

Then for each \(\tau>0\) there is **one** admissible \(M_0\) and \(K_0\) with \(D_N(M_0)\le\tau\) for all \(N\ge K_0\).

## Why it works

**CHECKED.** Choose \(\max(a,0)<s<b/d\), round \(M_K\asymp L^{sK}\) on the admissible grid. The exponential in (1) beats the prefactor since \(M_KL^K/X_K\) grows exponentially in \(K\). The scalar cancels exactly at each cutoff. Comparing both sides costs at most \(2^{d+1}C'M_K^d L^{-bK}=o(1)\). Freeze one passing \(K\) and its \(M_K\) before increasing \(N\). No limit of \(v_N\) is required. The argument works for a finite list of fixed rational shapes by clearing denominators.

**PROVED.** The O(4) paper uses \(\log M_K=K^{3/4}+O(1)\) against excess \(O(\sqrt{K\log K})\) in log length, with comparison exponential in \(K\) on a small exponential volume range. The O(3) paper tolerates positive excess \(a=1-\eta/(2\pi)\) with \(b=2-\upsilon\), choosing \(\upsilon/2<\eta/(2\pi)\). A strict initial stiffness saving and almost quadratic contraction both matter. Its integrated estimate only needs a positive base law. See [cover comparison](cover-comparison.md).

## Limits

At equality the exponent test is inconclusive. For \(X_K=L^{(1+b/d)K}\), vanishing volume error would force \(ML^K/X_K\to0\). The advertised preliminary estimate then has no reach. Matching the leading slope of a bare coupling alone does not establish (2). I did not check the complete RG or preliminary mixing proofs. A bound on one component is insufficient for (1).

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, high priority.** Use the actual SU(2) family with \(d=4,\tau=1/100\). First compute a bound on the *excess* logarithmic length per depth and a matched error exponent using the same kinetic convention. A hypothetical \(b=2-\upsilon\) buys only \(a<1/2-\upsilon/4\). Kill this version if the only available length exceeds that budget, the comparison loses a microscopic volume, or the tuned couplings miss the required family. The arithmetic alone is group blind. The nonabelian gain must enter a premise. This resembles the reference comparison in the lane's S1d and does not establish its open inputs.
