---
name: Two correlated splittings of a uniform monomial
does: Lower-bound the dimension of a product using two chances to realize the same random exponent vector.
use_when: Complementary spaces have equal codimension and one degree is small relative to the variable count.
kind: algebraic
field: Commutative algebra
status: proved
checked: CHECKED by Codex on the simplex marginal, eigenvalue ratio and union calculation.
source: https://hexagonmath.org/pdf/2612.08168v1 pp. 12–13, Lemma 6.1
found: 2026-12-26
---

## Statement

PROVED. In a polynomial ring over any field on \(n\ge2\) variables, let \(U\subseteq R_e,\ V\subseteq R_D\) have common codimension \(q\), with \(0\le e<D\). Put \(N(j)=\binom{j+n-1}{n-1}\), \(p=q/N(e),\ x=N(e)/N(D),\ \rho=e/(e+n)\). Then
\[
 \frac{\operatorname{codim}_{R_{e+D}}\operatorname{span}(UV)}{N(e+D)}
 \le p+\min(x,2x+\rho-1)p(1-p).
\]

## Why it works

Compress leading monomial sets toward lower variable indices by initial intervals on two-variable fibers, preserving input sizes and only decreasing their sumset. Denote them by \(A,B\) of densities \(\alpha=1-p,\beta=1-xp\). Split the unit interval at \(n-1\) independent uniforms. Given these random spacings, draw three independent count vectors \(X,Y,Z\) of sizes \(e,e,D-e\) using the spacings as probabilities. Simplex integration cancels the multinomial factorials, making every block union uniform in its degree. Conditional probabilities of compressed events increase in every cut. Product association gives \(P(X\in A,Y+Z\in B)\ge\alpha\beta\).

Swap \(X,Y\). Both successes require \(X,Y\in A\). The conditional operator from \(X\) to \(Y\) is self-adjoint. On falling-factorial monomials of degree \(j\) the posterior simplex integral gives top coefficient \((e)_{\rm falling,j}/(e+n)_{\rm rising,j}\), with lower-degree remainder. CHECKED. Polynomial layers exhaust the functions at degree \(e\), and each successive ratio is \((e-j)/(e+n+j)\). Thus joint membership is at most \(\alpha^2+\rho\alpha(1-\alpha)\). Subtract from \(2\alpha\beta\) and take the better of this and one split.

## Limits

The second split improves the first only for \(x+\rho<1\) and \(0<p<1\). Independence without conditioning would give the wrong distribution of the total. I did not check the subsequent Lefschetz estimates.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A representation-ring product has fusion multiplicities and signs beyond exponent addition.
- Fröberg's conjecture (2026-12-26). ARGUED, open beyond the covered regime. More splittings need overlap estimates for three or more successes. Test the first-degree eigenfunctions for saturation first.
