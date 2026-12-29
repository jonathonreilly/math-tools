---
name: Removing an inseparable genus error by index divisibility
does: Turn independent absolute differential conditions into an exact ramification bound by rounding in a divisor-degree subgroup.
use_when: An additive loss is bounded independently of the number of marks and the geometric terms descend before splitting.
kind: bound
field: Algebraic geometry in positive characteristic
status: proved
checked: Codex checked full multiplicity at a mark, exterior rank loss, tower weights and divisibility of both rounded terms.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Blockwise-Alperin-Weight-Conjecture-September-23-2026/paper.pdf §5, height-one kernels, full divisor vanishing and exact rounding
found: 2026-12-28
---

## Statement

**PROVED.** Take \(\kappa=\overline{\mathbb F}_p,\ n=p^s\), an ordinary elliptic curve \(A/\kappa\), \(P\) of order \(n\), and the projection points \(t_i\) in \(F'=\kappa(A^n)\). Let \(F_0\) be fixed by \(\sigma(t_i)=t_{i+1}-P\) cyclically and descend \(A\) by \(\sigma+P\) as in [marked index](marked-index.md), obtaining \(E,\mathcal B\). Let \(s\ge h\ge1\), \(F/F_0\) finite with \([F:F_0]_p\le p^h\), and \(Z\) the normalization of \(E_F\) in a purely inseparable function field extension of degree \(d\le m\). Require \(p^{s-h}>m(h+\log_p m)\). Over \(S=FF'\) denote the ramification index at the unique point above \(t_i\) by \(r_i\). Then
\[
 \frac{-2\chi_F(\mathcal O_Z)}d\ge\sum_i(1-1/r_i).
\]
Use dimensions over \(F\), retaining any extra constants. No geometric reducedness of \(Z\) is assumed.

## Why it works

Let \(M=S(Z), L=S(E)\). Normalize in \(LM^{p^j}\) to get \(Y_j\to E_S\) of degrees \(d_j\), stopping at \(E_S\). Put \(d_j/d_{j+1}=p^{m_j}\), \(H_j\) the image of the absolute tangent map to the pulled-back tangent bundle of \(E_S\), and \(b_j=-\deg H_j\). The height-one determinant identity gives, for \(\nu=-2\chi\),
\[
 \nu(Y_j)/d_j=p^{-1}\nu(Y_{j+1})/d_{j+1}+(1-p^{-1})b_j/d_j .
\]
The kernel equals that of the map to the next stage because derivations kill \(p\)-powers. The paper presents the height-one DVR by adjoining \(p\)th roots of residue generators and, when ramified, a uniformizer. The tangent cokernel determinant is the \(p\)th tensor power of the kernel determinant.

**CHECKED.** At a ramified mark a local parameter pulls back to \(u\tau^e\) with \(p\mid e\). Its differential is \(\tau^e du\), so the normal covector \((1,-t_i^*\eta)\), using an invariant \(\eta\ne0\), vanishes on \(H_j\) along the *whole* pulled-back divisor. If \(l_j\) marks ramify, at least \(l_j-h\) independent coordinates therefore cost \(d_j\) each. The determinant of rank \(n+1-m_j\) in a trivial rank \(n+1\) bundle can omit only \(m_j\) coordinates. Hence \(b_j/d_j\ge l_j-h-m_j\). A mark of index \(p^u\) is charged for at least the first \(u\) stages, giving \(1-p^{-u}\) after summing geometric weights. Total loss is at most \(h+\log_p d\).

Multiply by \(d\). The genus term is the degree of the absolute cotangent determinant over \(F\). The other term is the degree of the pullback of \(\mathcal B_F\) minus its reduction, since each reduced point after separable splitting has degree \(d/r_i\). Both divisors exist before splitting. Their difference is a multiple of \(p^{s-h}\) strictly greater than its negative, hence nonnegative.

## Limits

Without the strict threshold one full negative step may survive. Counting geometric points instead of residue degrees breaks the congruence. I did not independently reconstruct absolute duality or all transition functions for the height-one determinant.

## Tried on

- **Yang–Mills (2026-12-28), failed as direct rounding.** Even integral character multiplicities are multiplied by continuously varying eigenvalues. Test a single contribution \(q^D\), \(0<q<1\), which has no positive quantization step.
