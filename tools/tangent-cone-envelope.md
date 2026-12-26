---
name: Smooth domination by averaged tangent projections
does: Select a differentiable geometric majorant of an indefinite stiffness matrix with bounded additive loss.
use_when: Cell response has a common orbit bound and later derivatives must respect rotations.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by deriving the dual, the entropy barrier and its linearization
source: https://mathpreprints.org/BPQZX.NZQVC/ v1 Lemma 2.4 pp. 10–11 and Appendix A pp. 37–39
found: 2026-12-26
---

## Statement

**PROVED.** Fix \(N\ge4\), \(V=\mathfrak{so}(N)\) with \(\langle A,B\rangle=-\mathrm{tr}(AB)/2\). Write \(D\) for positive semidefinite real \(N\times N\) matrices of trace one. Put \(P_\Sigma(A,B)=\mathrm{tr}(A^T\Sigma B)\), \(B_\Sigma=P_\Sigma\otimes I_2\). For any \(h\ge1\) and symmetric \(H\) on \(V^2\) dominated by \(hB_\Sigma\) for some \(\Sigma\in D\), there is a smooth choice \(S(H)\in D\), positive definite, with
\[
 H\preceq(h+C_N)B_{S(H)},\qquad
 \|D^rS(H)\|_{\rm HS\to HS}\le C'_N h^{d_N}\quad(1\le r\le3).
\]
The derivative norm is multilinear with HS inputs. The choice is equivariant for simultaneous conjugation and extends smoothly to a neighborhood. No lower bound on \(H\) is needed.

## Why it works

**CHECKED.** For \(W=\sum_r|A_r\rangle\langle A_r|\ge0\), pairing gives \(\mathrm{tr}(WB_\Sigma)=\mathrm{tr}(\Sigma[-\sum_{r,i} A_{ri}^2])\). Its maximum is the top eigenvalue of the bracketed matrix. All these support inequalities suffice by separation, since downward closure forces the separator positive.

Maximize over positive \(W\) the expression
\[
 \mathrm{tr}(WH)-\eta^{-1}\log\int e^{\eta h\,\mathrm{tr}(WB_{ss^T})}ds
 -\mathrm{tr}(W\log W-W),\qquad \eta=N\log(2+h),
\]
with uniform sphere measure. A cap of radius \((1+C_N\eta h\|W\|)^{-1}\) around a maximizer loses at most one in the exponent and costs only a power of the radius in measure. Hence the first two terms together are bounded above by \(O_N(1+\|W\|)\). Entropy gives a unique bounded optimizer and a null direction gains \(-t\log t+O(t)\), so it is interior. Write \(S_*\) for the tilted mean of \(ss^T\). Then \(H=hB_{S_*}+\log W\). Mix \(S_*\) with \(I/N\) in weights \(h:C_N\), using \(B_{I/N}=2I/N\) to absorb the upper bound on \(\log W\).

For the derivative put \(X=\log W,\ U=dX,\ V'=dW\). Pair \(dH=D\log(W)V'+h\,dB_{S_*}\) with \(V'\). The first term dominates \(\|V'\|^2/\|W\|_{\rm op}\) by divided differences and the second contributes a nonnegative variance. Recover \(U\) from \(dH-h\,dB_{S_*}\). Higher derivatives use bounded tilted moments and the simplex formula for derivatives of \(e^X\), which needs only an upper bound on \(X\).

## Limits

Projecting \(H\) onto its positive part does not preserve a general matrix upper bound. Constants depend on fixed dimension. **ARGUED.** This construction spends \(O_N(1)\) per step and supplies no decrease. I did not check the paper's full screening iteration or block expansion.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Test a plaquette response with the two endpoint actions kept together before gauge averaging. Kill the proposal if every allowed response fills the scalar ball or if the observable is pure gauge. The one-sided SU(2) action on the unit quaternions already fails the first test since \(|Aq|=|A|\) for every unit \(q\). See the two-sided check in coverage.
- Sharp gap rate on complex projective targets (2026-12-26) — **ARGUED, open.** Try the corresponding orbit average. The paper's §6 flags a deficient supporting pair on \(\mathbb{CP}^2\), so domination alone is too weak.
