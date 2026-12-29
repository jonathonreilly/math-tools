---
name: Two-sided patch differences of a transfer amplitude
does: Bound a doubling defect within a factor two by orthogonal patch energies under independent draws from the original slice law.
use_when: The half-period operator is positive semidefinite and only its full-period one-slice law is affordable.
kind: decay-and-gaps
field: Transfer operators and statistical mechanics
status: conditional
checked: CHECKED by Codex by hand, with abstract centering, Gram inequalities and scalar budgets kernel-checked in Lean 4.37.1
source: https://hexagonmath.org/2612.07015v1 §4 and Appendix B for the separator idea only. Local derivation below and ../work/Budget.lean
found: 2026-12-26
---

## Statement

CHECKED local extension. The paper uses conditional probabilities on a separating layer. Here we reveal **both endpoints of the amplitude**. Let \(K\) be real symmetric, positive semidefinite, pointwise nonnegative and Hilbert–Schmidt on a standard probability space with base measure \(dx\). Normalize \(\operatorname{Tr}K^2=1\). Write
\[
r(x)=\int K(x,y)^2dy,\quad \mu(dx)=r(x)dx,\quad
k(x,y)=K(x,y)/\sqrt{r(x)r(y)}.
\]
Drop zero rows. Use \(\mu\otimes\mu\). Take any finite filtration from trivial to full on a single slice, and write \(D_i\) for successive conditional expectation differences, excluding the initial constant. Set
\[
J=\sum_{i,j}\|D_i^xD_j^y k\|_2^2,\qquad m=1-\operatorname{Tr}K^4.
\]
Then
\[
\boxed{\quad J\le m\le 2J,\qquad
J\le\left(\sum_i\|D_i^xD_i^y k\|_2\right)^2 .\quad}
\]
In particular each diagonal patch can be estimated separately. The last display uses the same filtration on both ends.

## Why it works

CHECKED. With respect to \(\mu\), the operator \(A\) of kernel \(k\) is unitarily equivalent to \(K\) on its support. Every row has unit norm. Let \(Q\) project off constants. Orthogonal telescoping gives \(J=\|QAQ\|_{HS}^2=1-2c+a^2\) with \(a=\langle1,A1\rangle,\ c=\|A1\|^2\). The kernel \(H\) of \(A^2\) is a Gram kernel in \([0,1]\). Thus \(1-m=\int H^2\le\int H=c\), and \(a^2\le c\). This proves \(J\le m\). For \(t=\|A\|\), positivity gives \(c\le ta\) and \(1-m\ge t^4\). Thus \(J\ge1-t^2+(a-t)^2\), proving the other direction. Finally
\(\|D_i A D_j\|_{HS}^2=\operatorname{Tr}(B_iB_j)\) for \(B_i=A^{1/2}D_i A^{1/2}\). Hilbert–Schmidt Cauchy gives the diagonal estimate since \(\|B_i\|_{HS}=\|D_i A D_i\|_{HS}\).

CHECKED different calculation. On uniform signs use kernel \((1+u xy)/\sqrt{1+u^2}\) with \(0<u<1\). The only patch has \(J=u^2/(1+u^2)\). The four-cycle integral has only the empty and full edge selections, giving \(m=2u^2/(1+u^2)^2\). Both constants are limiting sharp. For many reveals take uniform independent signs and \(k=(1+u f(x)f(y))/\sqrt{1+u^2}\) with \(f\) their product. Every proper prefix sees zero centered amplitude. Omitting the last reveal gives a false certificate.

## Limits

CHECKED. The lower bound uses the genuine squared-kernel marginal. The upper bound works for any equivalent reference after the unitary change of density. That extension needs care with negative spectrum. For the two-by-two off-diagonal swap divided by \(\sqrt2\), choose a reference with masses \(1-\delta,\delta\). The compressed squared norm is \(2\delta(1-\delta)\) while \(m=1/2\). The extension fails as \(\delta\downarrow0\).

The library's independent-boundaries.md centers a logarithm at half period. Its amplitude-prefix.md bounds one-sided ratios. Here the amplitude uses the original full-period slice marginal. Its normalization still needs control.

CHECKED in Lean 4.37.1. [Gram.lean](../work/Gram.lean) and [log](../work/Gram.log) prove the centering identity, the two Gram inequalities, the neutral scalar threshold and the sign-example arithmetic. The expectation interface assumes a normalized positive linear mean on all functions with interchangeable product averages, appropriate to finite spaces. [Budget.lean](../work/Budget.lean) and [log](../work/Budget.log) give the ordered-ring comparison and four-axis arithmetic. Spectral inequalities, the conditional expectation decomposition, continuous integration, logarithms and Wilson inputs are hand arguments or open estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open and worth testing. On an even side \(D\) take \(K=T^{D/2}/\sqrt{Z(D)}\) for the current transverse rectangle, where \(Z(t)=\operatorname{Tr}T^t\), at common coupling. Then \(1-m=Z(2D)/Z(D)^2\). If \(3002J\le1\) on each of the four successive doublings, then \(-\log(1-m)\le m/(1-m)\le1/1500\). Weights \(8,4,2,1\) total 15. This suffices for the requested \(1/100\). Choose physical-size patches before the cutoff. If there are \(p\), a sufficient diagonal norm per patch is \(1/(p\sqrt{3002})\). A centered unit test \(f\) gives \(J\ge|\langle f,Af\rangle|^2\). Try a spatial winding trace and an even energy smear separately. Either exceeding \(1/\sqrt{3002}\) in absolute pairing rejects this calibration. The identities also hold for U(1). A selective uniform SU(2) estimate remains missing. Equivalence up to constants is no advance on that estimate.
- Neutral entrance S1c (2026-12-26) — CHECKED conversion, Wilson input open. Let \(P_0\) average over the spatial center flips. For a positive semidefinite transfer with strictly positive kernel commuting with these flips, its simple leading vector is invariant by positivity and uniqueness. Write \(u=\lfloor n/512\rfloor\ge2,\ h=\lfloor u/2\rfloor\). Apply the same construction to \(K=P_0T^h/\sqrt{\operatorname{Tr}(P_0T^{2h})}\) with its own marginal. Then \(t^2=\lambda_0^{2h}/\operatorname{Tr}(P_0T^{2h})\ge1-J\). If \(J\le1/3\), the normalized neutral excited sum at \(2h\) is at most \(1/t^2-1\le1/2\). Every eigenvalue ratio belongs to \([0,1]\), so this persists at \(u\), including odd \(u\). Keep S1c's original physical scale, period and mesh requirements. This uses shorter time than the four-axis test. A larger allowed cost alone does not make it easier.
- SU(2) check (2026-12-26) — CHECKED. The [relative loop angle](relative-loop-angle.md) proves that even two elementary loops have a positive unresolved block when their individual traces are retained. Test this block before assuming any cutoff-independent tail.
