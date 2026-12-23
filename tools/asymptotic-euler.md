---
name: Asymptotic Euler comparison by normalized length
does: Replaces a truncated alternating Tor sum by a positive normalized tensor length up to sublinear error.
use_when: Finite approximations have small high Betti numbers but no uniform finite free resolution.
kind: comparison
field: Commutative algebra and supported K-theory
status: proved
checked: Codex checked the degree cut, the normalization on the base and the residue-field lower bound.
source: https://arxiv.org/pdf/2612.34277 Corollary 3.9 p. 17, §5.4 Theorem 5.24 and Corollary 5.26 pp. 44–46, Theorem 6.6
found: 2026-12-22
---

## Statement

PROVED in this exposition of [Ope26] — Let \(A\) be a complete unramified regular local ring of dimension \(d>0\) with perfect residue field of characteristic \(p>0\). Take a regular parameter system starting with \(p\) in mixed characteristic. Let \(\Gamma\) be a finite normal local domain extension with the same residue field and Galois extension of fraction fields. There is a tower \(\Gamma=\Gamma_0\to\Gamma_1\to\cdots\) of finite free local extensions preserving the residue field, with colimit \(\Gamma_\infty\), normalized length \(\lambda\) and a perfectoid \(\Gamma_\infty\)-algebra \(C\) as in Corollary 3.9. Length is additive on maximal-ideal-power torsion, continuous under directed unions, and on a finite-length module extended from stage \(j\) is its length there divided by \(\operatorname{rank}_\Gamma\Gamma_j\). For this choice the following holds.

Let \(B\to\Gamma\) be a finite local map from a noetherian local ring with the same residue field. Let \(s_n\) be positive integers. Suppose \(M_n\) are finite-length \(B\)-modules of length \(O(s_n)\) killed by one fixed power of \(\mathfrak m_B\), and for every fixed \(i>d\), \(\dim_k\operatorname{Tor}^B_i(M_n,k)=o(s_n)\), where \(k\) is the common residue field. Then
\[
\sum_{i=0}^d(-1)^i\ell_\Gamma\operatorname{Tor}^B_i(M_n,\Gamma)
=\lambda(M_n\otimes_B C)+o(s_n).
\]

## Why it works

Take minimal resolutions. The \(i\)-th ranks are \(O(s_n)\) by a composition series and the Tor exact sequence. Retain through degree \(d+1\) so the incoming differential at \(d\) survives. The extra top term is negligible in rank. A separate support argument (Lemma 5.18 and Corollary 5.20) uses uniform parameter annihilation to make this truncation valid in the quotient.

Compare the two Euler characteristics in bounded sequences modulo sequences tending to zero, dividing by \(s_n\) first. Supported rational K-theory transfer and derived Morita equivalence reduce invariant functionals to extensions from \(A\). On residue-field factors, normalized higher Tor vanishes and degree zero has length \(\operatorname{rank}_A\Gamma\), exactly the transfer factor. This is the source of the comparison, beyond the formal truncation.

CHECKED — The surjection onto \((C/\mathfrak m_\Gamma C)^{\oplus\dim_k M_n/\mathfrak m_BM_n}\) gives a positive lower bound after normalization if generator counts have positive lower density and the residue length is positive.

## Limits

A small top rank alone does not keep ordinary support after truncation. I did not rebuild perfectoid existence, the categorical transfer or the support lemma. The comparison gives an error modulo \(o(s_n)\), with no effective rate.

## Tried on

- Yang–Mills (2026-12-22) — Failed at the natural scale. Taking \(s_n=D^4\) would discard the order-one signal. Even changing \(\log Z(D)\) by a constant \(c\) changes the defect by \(15c\). No additive invariant with the required finer control is supplied.
