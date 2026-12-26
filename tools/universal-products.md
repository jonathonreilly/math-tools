---
name: Universal products from one-label moments
does: Eliminate a product over a finite domain using only powers glued at a common free label and ordinary sums.
use_when: A counting formalism allows one additional live variable but universal quantification appears to need many copies.
kind: logic
field: Weighted homomorphism counts
status: proved
checked: CHECKED by hand here via a generating-function derivation and the two-point formula.
source: https://arxiv.org/pdf/2612.39923 §4, Lemmas 4.6–4.7 and Appendix C, pp. 51–53
found: 2026-12-26
---

## Statement

**PROVED, algebraic form.** Fix a domain \(V\) of known size \(n\), parameters \(a\), and values \(f(a,b)\) in a commutative unital \(\mathbb Q\)-algebra. Let \(P_j(a)=\sum_{b\in V} f(a,b)^j\). Then
\[
 \prod_{b\in V}f(a,b)=\frac1{n!}\sum_{\pi\in\Pi_n}
 \prod_{B\in\pi}(-1)^{|B|-1}(|B|-1)!\,P_{|B|}(a).
\]
Here \(\Pi_n\) partitions the \(n\) positions. In a pattern calculus with rational linear combinations, pointwise multiplication by gluing common labels, and summation by forgetting a label, only the extra label \(b\) is needed. The same test works after embedding an additively cancellative, torsion-free commutative semiring into its rationalized difference ring.

## Why it works

**PROVED.** Sum over injective assignments by partition inversion. Since domain and tuple have equal size each injective term is the desired product. Glue each block at \(b\), sum out \(b\), then multiply at the remaining labels only. This is the useful part for controlling width.

**CHECKED.** Take coefficient \(z^n\) in \(\exp(\sum_{j=1}^n(-1)^{j-1}P_j z^j/j)\), which agrees with \(\prod_b(1+zf(a,b))\) modulo \(z^{n+1}\). Group by block sizes to get precisely the displayed coefficients. At \(n=2\) it gives \((P_1^2-P_2)/2\).

## Limits

**ARGUED.** Size must be fixed for a single formula. Direct expansion costs a Bell number of terms. Do not divide inside an arbitrary semiring. I did not verify all width and depth conventions for the source's syntax.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** A finite truncation would require an independent bound uniform in the truncation. The signed cancellation here gives none.
