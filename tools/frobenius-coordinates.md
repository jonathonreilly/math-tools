---
name: Polynomial avoidance for moving additive characters
does: Turn equality to a fixed nonzero character into a proper algebraic condition even for discontinuous characters.
use_when: A parameter multiplies an additive polynomial over an imperfect field of finite degree over its power subfield.
kind: algebraic
field: Positive characteristic dynamics
status: proved
checked: CHECKED by reader for the change of coordinates and pole orders. The paper uses characteristic two, the general prime version follows by the same algebra.
source: §7 grids https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/margulis-platonov-global-function-fields.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/build/paper/07-recurrence.tex#L104-L130 | §7 characteristic two https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/margulis-platonov-global-function-fields.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/build/paper/07-recurrence.tex#L310-L410
found: 2026-12-26
---

## Statement

PROVED · Characteristic two in the paper. CHECKED · Let \(k\) be an infinite countable field of characteristic \(p\), \([k:k^p]<\infty\). Let \(Q(y)=\sum_{i=0}^r a_i y^{p^i}\) over \(k\) and \(B:k\dashrightarrow k^n\) have rational components regular and zero at infinity. For any additive characters \(\chi\) of \(k^n\) and \(\lambda\ne1\) of \(k\), the set of nonpole \(x\) satisfying
\[
 \chi(B(x)Q(y))=\lambda(y)\quad\text{for every }y\in k
\]
has density zero on every increasing exhaustive sequence of finite additive subgroups of \(k\).

## Why it works

CHECKED · Regard characters as \(\mathbb F_p\)-linear functionals by choosing a primitive \(p\)-th root. Their space is a \(k\)-space under \((a\psi)(y)=\psi(ay)\). Write \(x=\sum_j e_j X_j^{p^r}\) using a basis over \(k^{p^r}\). This is an additive bijection \(k^N\to k\). In a basis \(f_{im}\) over \(k^{p^i}\), expand
\[
 a_i B_l(x)=\sum_m f_{im} R_{lim}(X)^{p^i}.
\]
Indeed the left side is rational in the \(X_j^{p^i}\). The varying functional is now \(\sum R_{lim}(X)\psi_{lim}\) in a fixed finite span, with \(\psi_{lim}(y)=\chi_l(f_{im}y^{p^i})\) in additive notation. Under \(X\mapsto tX\) each coefficient tends to zero at formal infinity. The largest Laurent terms cannot cancel by basis independence over \(k^{p^i}(X_1^{p^i},\ldots,X_N^{p^i})\). Thus the functional cannot be identically the nonzero target. Clearing denominators puts equality inside a proper polynomial locus.

PROVED · Any exhausting subgroup eventually contains \(H^N\) for a chosen finite additive \(H\subset k\). Split into cosets. A nonzero polynomial of degree \(D\) has zero proportion at most \(D/|H|\) on each translated grid. Let \(|H|\) grow.

## Limits

CHECKED · Equality on a single input \(y\) is insufficient. Without decay a constant nonzero functional may agree everywhere. The coordinate argument uses finite power-field degree.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. The Frobenius coordinate bijection does not exist over the real local gauge algebra.
