---
name: Fourier concentration of positive matrix squares
does: Turn scalar variance bounds on independent channels into a factorization with a weighted Fourier tail.
use_when: Taking a pointwise square root after smoothing would destroy information about previously processed coordinates.
kind: concentration
field: Harmonic analysis and semidefinite complexity
status: proved
checked: CHECKED by Codex for the tagged-stack overlap and by giving a separate single-factor derivation. Scalar remainders only checked in Lean.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exponential-PSD-rank-of-positively-shifted-matching-matrices-October-5-2026/shifted-matching-psd.pdf §4, Fourier smoothing of matrix squares, with §3 and §6.
found: 2026-12-26
---

## Statement

PROVED · Let \(t,r,a\ge1\) be integers. Each \(X_i,\mathcal M_i\) is finite nonempty, \(Y_i=\mathbb F_2^a\) of size \(L\), all with uniform product measures. For each \(y\in Y_i,\ m\in\mathcal M_i\), \(T_y^m\) averages functions on \(X_i\) with a probability vector. Assume \(\mathbb E_m T_y^m g=\mathbb E_x g\) and \(\mathbb E_m|T_y^m g-\mathbb E_xg|^2\le\theta\mathbb E_x g^2\) for every real \(g\), uniformly in \(i,y\). Let \(F(x)\) be real symmetric PSD of order \(r\), \(\operatorname{tr}F\le B\). Write \(\bar F_m(y)=(\bigotimes_i T_{y_i}^{m_i})F\). For \(1<\lambda,\ L\lambda^2 2^{L-1}\theta\le1\), the paper constructs real rectangular factors
\[
 \bar F_m=\sum_q H_q^\top H_q,\quad
 \mathbb E_m\sum_q\left\|\sum_p\lambda^{d(p,q)}
 \widehat H_q(p)\widehat H_q(p)^\top\right\|_F^2\le2^tB^2.
\]
Dependence on \(m\) is implicit, \(p,q\) are block Walsh frequencies, hats use uniform probability, and \(d\) counts unequal blocks. For some \(m\), the total \(\sum_{q,p}\lambda^{d(p,q)}\|\widehat H_q(p)\|_F^2\) is at most \(L^t\sqrt r\,2^{t/2} B\).

CHECKED · A separate construction below gives **one** factor \(H^\top H=\bar F_m\) centered at zero, for every \(\lambda\ge1\), with
\[
 \mathbb E_m\left\|\sum_p\lambda^{|p|}\widehat H(p)\widehat H(p)^\top\right\|_F^2
 \le [1+(\lambda^2-1)\theta]^t B^2 .
\]
Here \(|p|=d(p,0)\). For some \(m\) the weighted Fourier mass is at most
\(\sqrt{rL^{t-1}}[1+(\lambda^2-1)\theta]^{t/2}B\).
This strengthens the stated parameter range for the factorization, without changing the scalar channel assumptions.

## Why it works

PROVED · The source stacks a new block \(\mathbf1_{y'=y}\sqrt{\pi_y^m(x)}H_q(x)\) for each tagged pair \((y',x)\), with \(\pi\) the averaging probabilities. For old weighted coefficient concatenation \(U(x)\), put \(Z=U^\top U\). New frequency stacks \(V_z\) satisfy
\(V_z^\top V_{z'}=L^{-2}\sum_y\chi_{z+z'}(y)T_y^m Z\).
The tag kills cross products. Different frequencies cancel the mean, so their expected squared overlaps cost at most \(\theta L^{-2}\mathbb E\|Z\|_F^2\). Apply [orthogonal splitting](orthogonal-split.md) to \(V_zV_z^\top\). Squared Gram cost grows by at most \(1+(L-1)\lambda^2 2^{L-1}\theta\) per step. Multiplying each truncated factor by its center character preserves its square and shifts its support to low degree.

CHECKED · For the alternative start with \(F^{1/2}\). At stage \(i\) concatenate \(U(x)=[\lambda^{|p|/2}\widehat H(p;x)]_p\) over the processed \(i\) blocks. Fix all later inputs except the next \(x\), and all past channel choices. Put \(A_y=T_y^m(U^\top U)\). **Replace the entire concatenation by \(\sqrt{A_y}\)**, split it back into \(r\)-column blocks and undo each weight, then invert the old Walsh transform. Indeed if \(V\) stacks \(\lambda^{-|p|/2}\chi_p(y_{\rm old})I_r\) vertically, the new factor is \(\sqrt{A_y}V\). Its square is \(V^\top A_y V=T_y^m(H^\top H)\) exactly.

The new weighted row Gram is \(U_0^2+\lambda D\) in [root-lift](root-lift.md), with \(U_0=\mathbb E_y\sqrt{A_y}\) and \(D=\mathbb E_y A_y-U_0^2\), by Parseval and symmetry. Apply (1) there. Jensen and the uniform marginal bound \(\mathbb E_m\|\mathbb E_y A_y\|_F^2\) by \(\mathbb E_x\|Z\|_F^2\). The variance about the \(y\)-mean costs at most the error about \(\mathbb E_x Z\), hence at most \(\theta\mathbb E_x\|Z\|_F^2\) after averaging \(m\). Also \(\|Z\|_F=\|UU^\top\|_F\). Iterate using fresh \(m\) each time. The final factor has \(rL^{t-1}\) rows. Bound the trace of its weighted row Gram by the square root of the row count times its Frobenius norm.

**CHECKED · Removing the bare row-count factor.** In the construction above use a possibly different weight \(\mu\ge1\) on the first \(t-1\) coordinates, and \(\lambda\) on the last. We can still ask for the final Fourier mass at the original \(\lambda\). Write \(c(s)=1+(s^2-1)\theta\). For some \(m\) the mass satisfies
\[
 \sum_p\lambda^{|p|}\|\widehat H(p)\|_F^2
 \le B\sqrt{r\,c(\lambda)}
 \left[\big(1+(L-1)(\lambda/\mu)^2\big)c(\mu)\right]^{(t-1)/2}.
\]
Indeed \(G=U_0^2+\lambda D\) at the last step has \(\mathbb E\|G\|_F^2\le c(\lambda)c(\mu)^{t-1}B^2\). The coefficients of the unsplit final root in the last frequency alone are symmetric. Thus the column and row Grams with last-frequency weights agree. Undoing the old weights and charging \(\lambda\) gives exactly \(\operatorname{tr}(RG)\), where \(R\) is block diagonal with blocks \((\lambda/\mu)^{|p_{\rm old}|}I_r\). Compute \(\|R\|_F^2=r(1+(L-1)(\lambda/\mu)^2)^{t-1}\) by counting supports. Apply Cauchy–Schwarz and average.

For \(0<\theta<1\) and \(\mu^2=\lambda\sqrt{(L-1)(1-\theta)/\theta}\ge1\), the exponential factor becomes
\((\sqrt{1-\theta}+\lambda\sqrt{(L-1)\theta})^{t-1}\).
This follows by balancing the terms in \(\mu^2\) and \(1/\mu^2\). For \(\theta=0\) all channels are constant on average with zero variance, so a constant factor suffices. This is a hand refinement of the single-root construction.

## Limits

The factor depends on the price \(\lambda\). A degree cutoff \(D_0\) suppresses the unweighted tail by at least the factor \(\lambda^{-D_0}\) relative to the displayed weighted bound. The row count can still grow exponentially. The new construction and matrix inequality are hand mathematics. The Lean scalar identity averageStep only checks the slack accounting.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open for coarse seam labels. Check whether a gauge-invariant block channel satisfies the variance hypothesis **after** all past choices. At fixed \(\lambda>1\), the optimized estimate stays bounded relative to \(B\sqrt r\) if \(t\sqrt{(L-1)\theta}\) stays bounded as \(\theta\) shrinks. Fixed noise at growing seam area can still cost exponentially. A growing rank needs a separate trace estimate. See [the one-boundary test](seam-roots.md).
