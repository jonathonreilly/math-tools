---
name: Suppression of a vacuum-to-loop feature rotation
does: Bounds the antipodal response of a unit skew rotation from the constant tensor to a winding Wilson loop exponentially in its length.
use_when: A center-changing insertion is built by taking one linear feature from each of many crossing links.
kind: counterexample
field: Lattice gauge theory and transfer operators
status: claimed
checked: CHECKED by Codex by positive kernel comparison, with projection and cost polynomials in work/Winding.lean. Derived here.
source: https://hexagonmath.org/2612.07648v1 §3.1, Lemma 3.1, pp. 3–4 motivates the rotation. This obstruction is separate from the paper.
found: 2026-12-28
---

## Statement

**CHECKED by hand, derived here.** Use periodic SU(2) Wilson measure with one factor \(\exp(\beta(x(U_p)-1))\) per geometric plaquette and Haar probability per positive link, \(x(U)=\operatorname{Re}\operatorname{tr}(U)/2,\ \beta>0\). Take a time period \(2D\) and spatial sides at least three, \(D\ge3\). Fix a once-winding spatial loop using \(m\) distinct links, odd under a chosen center cut. For one time step write \(s,t\) for lower and parallel-transported upper spatial links along the loop. Put \(w(s)=x(\prod s_i^{\pm1})\) in path order and \(x_i=s_i\cdot t_i\) in quaternion coordinates. For any \(0<\lambda\le\beta\) define
\[
F_\lambda=2^{1-m}\lambda^{m/2}\,(w(s)-w(t))\,e^{-\lambda\sum_i x_i}.
\]
Its correlation between two opposite steps obeys
\[
0\le -E_{2D}(F_{\lambda,0} F_{\lambda,D})
 \le16\left(\frac{\lambda}{4(1+\lambda^2/8)^2}\right)^m
 \le 16\,4^{-m}.
\]
The bound is uniform even if the split strength depends on the cutoff.

## Why it works

**CHECKED.** Write each crossing kernel as the pointwise product of the strengths \(\lambda\) and \(\beta-\lambda\). In the former use features \(\bigoplus_j\sqrt{\lambda^j/j!}\,s^{\otimes j}\). The unit constant tensor and normalized loop tensor are orthogonal. The unnormalized real-part coefficient tensor for \(w\) has \(4^{m-1}\) entries of magnitude one, since fixing the first \(m-1\) basis quaternions determines exactly one final basis direction giving a real product. The unit loop feature therefore evaluates to \(2^{1-m}\lambda^{m/2}w(s)\). Insert a skew rotation between these two tensors and the identity on the remaining **tensor factors**. Both vectors are invariant under vertex gauges, so averaging the time links preserves the insertion. Its ratio to the original integrand is \(F_\lambda\). As for [the local rotation](skew-plaquettes.md), placing it twice opposite gives a nonpositive expectation by skewness and positive transfer.

For the magnitude, on the unit three-sphere write \(K_b(s,t)=e^{b s\cdot t}\). In positive semidefinite kernel order \(K_\lambda\succeq(1+\lambda^2/8)\mathbf1\), where \(\mathbf1\) is the constant kernel. Keep degrees zero and two of the exponential. The squared dot product minus \(1/4\) is the Gram kernel of \(ss^T-I/4\) in the trace inner product. All discarded degrees are positive kernels. Multiply pointwise by \(K_{\beta-\lambda}\), preserving the order by tensoring features. Tensor over the \(m\) links and compress by the vertex gauge projection, which commutes with both kernels. Sandwich by the spatial half-weights. The step \(T'\) with these temporal couplings reduced by \(\lambda\), keeping all constant action factors unchanged, satisfies
\(0\le T'\le(1+\lambda^2/8)^{-m}T\).
Thus \(E e^{-\lambda\sum_{i,\ {\rm both\ steps}}x_i}\le(1+\lambda^2/8)^{-2m}\) by Schatten Hölder on the \(2D\) steps and eigenvalue monotonicity. Using \(|w(s)-w(t)|\le2\) twice gives the first bound. Finally
\((8+\lambda^2)^2-64\lambda=16(\lambda-2)^2+\lambda^4\ge0\).

## Limits

**CHECKED.** The constant tensor is a feature coordinate, not the transfer ground state. Degree one per link, distinct links, and the norm-one rotation are essential. This does not bound the sum over exponentially many loops, higher feature degrees or other parity-changing tensors. [Lean source](../work/Winding.lean) and [log](../work/lean-winding.log) check the quadratic Gram expansion, cost identity and power arithmetic. The operator comparison and trace passage are by hand.

## Tried on

- **Yang–Mills (2026-12-28), CHECKED failure for this probe.** On the rectangular boxes of side \(D\) or \(2D\), a polynomial-sized list of these single rotations with polynomially bounded nonnegative weights has vanishing total antipodal signal as \(D\to\infty\). The cut flips the loop, so symmetry permits the signal. The normalization estimate still suppresses it. No upper estimate on the missed charge sectors follows.
