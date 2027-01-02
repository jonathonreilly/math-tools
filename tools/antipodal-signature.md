---
name: Antipodal signature tests at fixed boundary slope
does: Classifies finite signature combinations controlled by the topology and slope of a spanning surface.
use_when: Ordinary signature is too weak and satellite terms must cancel at selected angles.
kind: bound
field: Knot theory
status: proved
checked: Codex checked the Schur limit, interior coefficient necessity, endpoint freedom and sufficiency from the stated signature inequality
source: https://arxiv.org/pdf/2612.36847v1 Theorem 2.1, Corollary 2.7, Theorem 3.1 and Lemma 3.2, pp. 7–14
found: 2026-12-28
---

## Statement

PROVED. For a knot \(K\) in \(S^3\), use \(\sigma(\theta)=\operatorname{sign}((1-e^{i\theta})V+(1-e^{-i\theta})V^T)\) for a Seifert matrix, ignoring zero eigenvalues. For a compact connected nonorientable spanning surface \(F\), put \(b=b_1(F)\), \(2m=\operatorname{lk}(K,K')\) with push-off along \(F\). At \(0<\theta<\pi\),
\[
 |\sigma(\theta)-\sigma(\pi-\theta)-m+\lfloor m\theta/\pi\rfloor+\lceil m\theta/\pi\rceil|\le b-1 .
\]
For finitely supported complex \(\beta\) on \((0,\pi]\), \(\sum\beta(\theta)\sigma(\theta)\) is bounded at each fixed \((b,m)\) iff \(\beta(\pi-\theta)=-\beta(\theta)\) in the interior. Then subtracting \(m\sum_{\theta>\pi/2}\beta(\theta)(1-2\theta/\pi)\) leaves modulus at most \(b\sum_{\theta>\pi/2}|\beta(\theta)|\).

## Why it works

PROVED. The form on the inclusion kernel from the orientation cover pairs one argument with the deck translate of the other. Stabilization removes an isotropic core. Comparison to a Seifert surface summed with a slope-carrying unknot gives the floor and ceiling correction and the rank bound gives the inequality.

CHECKED necessity. For any finite angle list avoiding \(\cos\theta=t\), \(-1<t<1\), take integers \(Q>0,\ g\ge2\), \(D=\mathrm{diag}(-1,1,\ldots,1)\) and \(B\) unit upper bidiagonal with superdiagonal \(\lfloor Q\sqrt{2-2t}\rfloor\). The block upper triangular matrix with diagonal \(QI,QD\) and upper block \(B\) has unimodular skew part, hence is realizable (CITED). For \(s=2-2\cos\theta>0\) the scaled Hermitian Schur complement tends to \((-s)\oplus 2(t-\cos\theta)I_{g-1}\). Thus signatures are \(2g-2\) below the cosine cut and zero above for large \(Q\). A \((2,1)\) cable has \((b,m)=(1,1)\) and doubles angles (satellite formula, CITED). Taking \(t=\cos(2x)\) forces the sum on each \((x,\pi-x)\) to vanish as \(g\) grows. Difference of nested cuts forces antisymmetry. The endpoint doubles to zero. Sufficiency pairs angles and uses the rounding error below one and \(|\sigma(\pi)+m|\le b\).

## Limits

Raw singular signatures matter. I did not verify the full twisted homology comparison, Appendix A or sharp Fourier constants. The result constrains embedded spanning surfaces, with the specified slope convention.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. No comparable signature bound on a positive Wilson partition function is supplied.
