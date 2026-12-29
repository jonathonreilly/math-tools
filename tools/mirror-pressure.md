---
name: A sharp derivative bound for two contractive reflections
does: Bound the logarithmic distance derivative of a noncommuting round-trip determinant by perfectly matched channels.
use_when: The derivative of a determinant is needed and varying the common distance attenuates different modes at different rates.
kind: comparison
field: Scattering theory and matrix inequalities
status: proved
checked: Codex rederived the doubled determinant, covariance sign and two-channel strictness
source: https://hexagonmath.org/pdf/2612.07262v1 Theorem 3.2 and Proposition 3.3, pp. 5–6
found: 2026-12-26
---

## Statement

PROVED (finite matrix form). For \(d>0,\ \kappa_j>0\), let \(P=\operatorname{diag}(e^{-d\kappa_j})_{j=1}^N\) and let \(R_1,R_2\) be **fixed** complex \(N\times N\) contractions. Then
\[
\partial_d\log|\det(I-PR_1PR_2)|\le
\sum_j\frac{2\kappa_j}{e^{2d\kappa_j}-1}.
\]
Equality holds precisely for \(R_1\) unitary commuting with \(P\) and \(R_2=R_1^*\).

## Why it works

PROVED. Vary one singular value in a complex disk. The derivative is harmonic there since \(\|P\|<1\), hence can only increase at some boundary point. Reduce to unitaries. Double \(P\) to \(\hat P\), let \(W\) have off-diagonal blocks \(R_1,R_2\) and zero diagonal, \(X=I+W,\ Y=I-W\). Both determinants \(\det(I\pm W\hat P)\) equal the original. Set \(t=(I-\hat P)/(I+\hat P)=e^{-2\theta}\), \(h=(-\theta,\theta)\). With \(A=(X\mid Y)\) define
\[
 Z(h)=\sum_{|S|=2N}|\det A_S|^2 e^{2\sum_{a\in S}h_a}.
\]
CHECKED. Since \(XY^*+YX^*=0\), \(|\det(Xt+Y)|^2/\det t=\det(XtX^*+Yt^{-1}Y^*)=Z(h)\). Reversing \(X,Y\) gives \(Z(-h)\). Thus subtracting the matched log determinant leaves \((\log Z(h)+\log Z(-h))/4\) plus a constant.

Under these weights the inclusion covariance \(C\) has off-diagonals \(-|K_{ab}|^2\), with \(K\) the row-space projection of \(A\operatorname{diag}(e^h)\), by differentiating Cauchy–Binet. Row sums vanish. Write \(v=-d\,h'\). Its entries increase with the corresponding \(h\) since on the positive branch \(v=x/(2\sinh x)\), \(x=d\kappa\), and the extension is odd. The matched derivative minus the actual one is
\[
\frac1{2d}\int_{-1}^1\sum_{a,b}|K_{ab}(sh)|^2(v_a-v_b)(h_a-h_b)\,ds\ge0.
\]
At equality \(K(0)=A^*A/4\) cannot mix different fields. The cross block forces \(W=W^*\) and the diagonal blocks force commutation. An interior singular value could be moved to two boundary points at equality, contradicting uniqueness of the inverse partner.

## Limits

Differentiating an energy inequality alone is invalid. A moving reflection contributes extra terms. No replay of the infinite-mode, zero-frequency or material hypotheses. CHECKED for two swapped channels of distinct rates, the projection mixes unequal fields at zero tilt, giving strict loss.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED failure of the simplest representation in transfer-sign-test. Independent sources for translates of a single spatial plaquette have positive off-diagonal covariances. ARGUED open for a comparison using opposite signs within a channel pair or a nonlocal observable. Check first whether the derivative of the proposed comparison has the right sign. A successful majorant still needs a small matched term in physical units and an SU(2)-specific reason for it.
- Optimal repulsive Casimir pressure (2026-12-26) · ARGUED open. The derivative comparison is one-sided. The paper's Theorem 3.4 gives a different bound on the opposite sign.
