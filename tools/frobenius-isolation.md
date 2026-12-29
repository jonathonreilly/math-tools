---
name: Isolating a Frobenius coefficient by differentiation
does: A single nonzero socle pairing certifies survival of a Frobenius power times a short linear power.
use_when: Generic parameters occur in blocks of degree p minus one and all unknown scalar factors are p-th powers.
kind: algebraic
field: Graded commutative algebra
status: proved
checked: CHECKED by Codex the derivative, residue isolation and nonperfect-field step assuming the volume identity. Resolution comparisons not rebuilt.
source: https://arxiv.org/pdf/2612.41352 §§4.2–5 (12)–(13), §8 Claim 8.4 pp. 24–25
found: 2026-12-26
---

## Statement

PROVED (extract of Claim 8.4). Work over a field \(k\) of prime characteristic \(p\). In \(R=k[x_1,\ldots,x_n]\) let \(R/I\) be standard graded Gorenstein of dimension \(d>0\). Pass to \(K=k(\mathbf t)\) with algebraically independent coefficients for \(d\) generic parameters \(\theta_i\) of positive degrees \(t_i\), and for a generic linear form \(l\). Write \(T=\sum t_i\), \(A=K[x]/(I,\theta)\), \(s\) its socle degree and \(X=(x_1\cdots x_n)^{p-1}\).

Use the following explicit hypothesis, proved in §4 for compatible top generators. A linear socle isomorphism \(V:A_s\to K\) and a polynomial \(F\in R\) of degree \((p-1)(n+s-T)\) satisfy for homogeneous \(h\) of degree \(s\)
\[
 V(h)=\sum_{\deg u=s}[Xu^p]\left(Fh\prod_i\theta_i^{p-1}\right)V(u)^p
\]
where \(u\) runs over monomials, brackets extract coefficients, and \(V\) includes reduction. Thus one may also apply the test directly given these data. The paper takes \(F\) from the top comparison of resolutions for \(R/I^{[p]}\to R/I\), with \(I^{[p]}=(g^p:g\in I)\).

Write \(F=\sum_{\lambda,e}\lambda e F_{\lambda,e}^p\) using a \(k^p\)-basis \(\lambda\) of \(k\) and monomials \(e\) with exponents below \(p\). For \(\alpha\in A_j\), suppose \(V(\alpha F_{\lambda_*,e_*}z)\ne0\) for some monomial \(z\) of complementary degree. Then \(\alpha^p l^r\ne0\) for every \(0\le r<p\) with \(pj+r\le s\).

## Why it works

CHECKED. Split the monomial \((X/e_*)z^p=yw\) with \(\deg w=s-pj-r\). Homogeneity gives \(\deg y=(p-1)T+r\). Split \(y\) into \(p-1\) monomials of each degree \(t_i\) and \(r\) linear factors. Differentiate the identity for \(h=l^r\alpha^p w\) once in each corresponding coefficient variable, counting repetitions. The \(p\)-th powers have zero derivatives even for rational representatives. The replacements cost \(((p-1)!)^d r!\ne0\).

Move each \((\alpha F_{\lambda,e})^p\) through the coefficient sum by expanding into monomials and using additivity of Frobenius. A remaining monomial \(v\) must satisfy \(e_* v^p=e z^p\), hence \(e=e_*\) by residues and \(v=z\). Up to the factorials the answer is \(\sum_\lambda\lambda V(\alpha F_{\lambda,e_*}z)^p\). This is nonzero since clearing denominators and comparing coefficients preserves independence over \(K^p\). Thus the original pairing was nonzero.

## Limits

The normalization of the volume identity matters. A generic representative without the Frobenius power would contribute product-rule errors. At \(r=p\) the factorial vanishes. Finding a complementary pairing for every class is additional input.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use. Real Wilson weights lack the Frobenius annihilation of derivatives. Modular nonvanishing would still give no size bound.
