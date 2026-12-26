---
name: Resolvent reconstruction of synchronized overlaps
does: Recovers every spectral-group overlap path and its diagonal from the total quantile and rotation identities.
use_when: Rotation gives coupled identities for hierarchical kernels and transforming just their increments loses a constant.
kind: algebraic
field: Spin glasses
status: proved
checked: CHECKED by Codex by the symbol jump and root equations, including zero symbol and tied eigenvalues. The perturbation and synchronization arguments were not independently established.
source: https://github.com/openai/math/blob/25d68c071b/preprints/All-temperature-pressure-for-orthogonally-invariant-Ising-spin-glasses-September-25-2026/paper.pdf §4, Haar rotation identities, replica product and projected-overlap paths
found: 2026-12-22
---

## Statement

**PROVED.** Let \(t\in[0,1]\), \(\lambda_a\in\mathbb R\), \(\rho_a>0,\ \sum_{a=1}^m\rho_a=1\). Write \(L_a=(d_a,p_a)\) with nondecreasing right-continuous \(0\le p_a(s)\le d_a\) on \(0<s<1\), \(\sum d_a=1,\ p=\sum p_a\). Define
\[
 \widehat L(s)=d-sl(s)-\int_s^1 l(u)\,du \quad(L=(d,l)).
\]
Suppose for every pair \(a,b\) that \(t(\lambda_a-\lambda_b)(L_a\star L_b)=\rho_b L_a-\rho_a L_b\), where the product has diagonal \(d_a d_b-\int_0^1p_a p_b\) and path
\[
 \widehat L_a p_b+p_a\widehat L_b+s p_a p_b-\int_0^s p_a p_b.
\]
Set \(D(r)=1-r-\int_0^1(p(s)-r)_+\,ds\). For \(x>0\) choose \(B>\max t\lambda_a\) by \(\sum_a\rho_a/(B-t\lambda_a)=x\), set \(f_a(x)=\rho_a/(B-t\lambda_a)\), and \(f_a(0)=0\). Then
\[
 p_a(s)=\int_0^{p(s)} f'_a(D(r))\,dr,\qquad
 d_a=\int_0^1 f'_a(D(r))\,dr .
\]
The derivative is the share of \(\rho_a/(B-t\lambda_a)^2\) in their sum, with value \(\rho_a\) at zero.

## Why it works

**PROVED.** For Haar-rotated spins \(x=U\sigma\) with exponent \(t\sum_a\lambda_a\|x_a\|^2/2\), differentiate a cross-group coordinate product of replicas times a test of total overlap by a plane rotation. The test is invariant. Differentiating the Gibbs normalization brings in a third replica. In synchronized limits with deterministic diagonals and the joint Ghirlanda–Guerra identities, conditioning on the first two replicas gives the product above. On a plateau \((u,v)\) of \(p\), twice the conditional cross term contributes \((2v-u)p_a p_b\) from the equal level in addition to the integrals below and above the plateau. No continuity of the overlap law is needed.

**CHECKED.** The symbol multiplies. Indeed \(d\widehat L=-s\,dl\), and the product path jumps by \(\widehat L_a^-\Delta p_b+\Delta p_a\widehat L_b^+\), which accounts for the mixed jump. Match at \(1-\). For \(x=\sum\widehat L_a=D(p(s))>0\), positivity and the identities force all symbols positive, and \(\rho_a/\widehat L_a+t\lambda_a\) is common. At \(x=0\) they all vanish. The symbol misses simultaneous shifts of diagonal and path. At \(s=0+\) the product path is \(\widehat L_a p_b+p_a\widehat L_b\). Substitution gives \(p_a(0+)=p(0+) f_a'(D(p(0+)))\), also at zero by proportionality. Fubini and \(D'(r)=-|\{s:p(s)\le r\}|\) almost everywhere give the required symbols for the displayed integrals. Equal symbols fix the increments and the root fixes the constant.

## Limits

The input is a closed pair of diagonal and off-diagonal identities. Group symmetry alone does not give synchronization. A vanishing group mass can destroy the smooth inverse at the spectral edge. This reconstruction uses no division by an eigenvalue difference.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, untested.** Test closure of a two-replica boundary identity by differentiating one shared link. If independent loop shapes enter at the same order, scalar overlap reconstruction fails. Local gauge rotations supply no Haar mixing across spectral groups.
- **Replica symmetry breaking in spin glasses · ARGUED.** For several coupled sectors first test synchronization and whether rotation produces this product with an independent diagonal equation.
