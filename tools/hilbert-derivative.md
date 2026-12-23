---
name: Differentiating a free module by adding a square-zero variable
does: Compare normalized Hilbert series by constructing a derivative inside a larger class of commuting tuples.
use_when: A formal derivative has positive multiplicities but no scalar object of the required rank.
kind: algebraic
field: Commutative algebra
status: proved
checked: Codex checked the missing-variable repair, quotient dimension estimate and direction of the ratio induction.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000212-weak-froberg-conjecture/weak-froberg-conjecture.pdf (§§5–6, pp. 11–14, Lemmas 5.4 and 6.3–6.7, Proposition 6.8)
found: 2026-12-22
---

## Statement

**PROVED.** Over an infinite field set \(R=F[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2)\), \(n\ge1\). Let \(A_i\) be pairwise commuting \(r\times r\) homogeneous matrices over \(R\) of degrees \(d_i\ge1\). Write \(H_A\) for the Hilbert series of \(R^r/\sum A_i R^r\) divided by \(r\). There is a commuting tuple of the same degrees and size \(n2^n r\) satisfying coefficientwise
\[
 n H_{\widehat A}\le (1+z)\left(H_A'+G H_A\right),\qquad
 G=\sum_i\frac{d_i z^{d_i-1}}{1-z^{d_i}} .
\]
Consequently \(H_A\ge[(1+z)^n\prod_i(1-z^{d_i})]_+\), retaining only the initial strictly positive coefficients. This last assertion descends to any field by scalar extension.

## Why it works

**PROVED.** For \(B=R^r\) let \(B'_e=B_{e+1}\otimes F[t]_{\le e}\). Use actions \(x'_j=x_j\otimes(t-p_j)\) at distinct \(p_j\) and \(A'_i=A_i\otimes q_i\) for pairwise coprime univariate \(q_i\) of degrees \(d_i\). Interpolation splits \(B'\) into summands \(R^r/(x_j)\), one per missing variable. Tensor with \(F[\eta]/(\eta^2)\) and \(n\) two-dimensional factors. Replace \(x'_j\) by \(x'_j Z_j+\eta X_j\), where \(Z=\mathrm{diag}(1,-1)\), \(X\) interchanges basis vectors.

**CHECKED.** Anticommutation kills the square and distinct slots commute. On the summand missing \(j\), the \(j\)-action generates \(\eta\) times the module, hence all original actions are recovered modulo its image. Degree-zero generation and the Hilbert series now give freeness. In the derivative quotient, univariate division leaves at most \(d_i\) remainders per image of \(A_i\). Mixed images disappear because \(A_iA_l=A_lA_i\) and \(q_i,q_l\) together span the required degree range by Bézout and dimension. Thus the extra cost uses the quotient omitting \(i\), bounded by \(H_A/(1-z^{d_i})\), yielding \(G\).

Generic Kronecker sums of two tuples attain normalized coefficients no larger than either, by specializing at both ends and using openness of rank lower bounds. This realizes the coefficientwise infimum \(H\) as a limit. Compare \(nH\le(1+z)(H'+GH)\) with equality for the product \(K\) above. In the lower bound for \(eH_e\) all earlier terms other than the preceding one have nonpositive coefficients. Replacing \(H_i\) by \(K_i H_{e-1}/K_{e-1}\) therefore gives a lower bound inductively. The ratios increase until the first nonpositive denominator.

## Limits

This gives the square-zero version. Ordinary forms in arbitrary degrees require additional arguments later in the paper, which I did not audit. Matrix size grows exponentially and commutation is essential.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No direct application. An analogous extremal comparison would require closure of the Wilson family under the derivative construction. The matrix enlargement has no such interpretation.
- **Strong Fröberg conjecture (2026-12-22), ARGUED, open.** Test whether near-minimizing matrix tuples can be replaced by scalar tuples in the degrees before truncation. Normalized matrix attainability alone does not prove scalar attainability.
