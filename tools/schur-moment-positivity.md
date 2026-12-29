---
name: Detecting a surviving Taylor minor by a Schur Gram determinant
does: Certify strict positivity of a limiting polynomial moment form away from integer parameters.
use_when: The nominal leading determinant vanishes and cancellations among higher alternating terms matter.
kind: algebraic
field: Random partitions and scattering
status: proved
checked: CHECKED the determinant continuation logic and the degree-one Gram matrix by hand.
source: https://doi.org/10.5281/zenodo.25651426 pp. 25–26, Lemma 7.1, equations (7.2)–(7.5)
found: 2026-12-26
---

## Statement

PROVED. For real \(a\), let \(s_\lambda[a]\) denote a Schur function with every power sum \(p_j=a\). On partitions use probabilities \((1-z)^{a^2}z^{|\lambda|}s_\lambda[a]^2\), \(z=e^{-\eta}\in(0,1)\). Substitute for \(p_j\) the variable
\[
 \eta^j\sum_{i\ge1}[(\lambda_i-i+1/2)^j-(-i+1/2)^j].
\]
As \(\eta\downarrow0\) expectations of polynomials in finitely many \(p_j\) tend to a functional \(L_a\) given by
\(L_a(s_\mu)=s_\mu[a]\prod_{(i,j)\in\mu}(a+j-i)\).
On the Schur basis of weight at most \(D\) the Gram determinant of \(L_a(fg)\) is
\(\prod_{|\mu|\le D}\prod_{(i,j)\in\mu}(a+j-i)^2\).
Thus a nonzero real polynomial has strictly positive squared moment for nonintegral \(a\).

## Why it works

PROVED. At integers \(M\ge D\) shift to distinct particles \(\lambda_i+M-i\). The Vandermonde squared ensemble admits falling-factorial alternants. Their geometric sums are polynomials in \(z/(1-z)\) of bounded degree after normalization. Each series coefficient is polynomial in the parameter, so identities at all large integers extend. In the scaled exponential ensemble replace monomials by monic Laguerre polynomials. The triangular change preserves the determinant and each squared norm supplies a squared factorial ratio.

CHECKED. Positivity survives the probability limit. Polynomial continuation of the determinant alone would not justify that step. At degree one the mean is \(a^2\), second moment \(a^4+a^2\), giving determinant \(a^2\).

## Limits

Integer parameters can annihilate entire directions. Higher Taylor terms must first be expressed as a real square for the positivity conclusion. The source's integral-phase interpolation is a separate argument.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. Group rank is integral, exactly where extrapolation of strict positivity can fail.
