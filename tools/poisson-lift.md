---
name: First lifting obstruction from an ordered Poisson sum
does: Detects which classical product relations survive a quantum deformation to second order.
use_when: An ordered product degenerates, the factors are bar symmetric, and the bracket may fail to descend to a quotient.
kind: algebraic
field: Quantum cluster algebras
status: proved
checked: Codex derived the first obstruction and the elementary divisor differences
source: https://hexagonmath.org/2612.08084v1 §8, successive kernels and first derivative propositions
found: 2026-12-26
---

## Statement

**PROVED** for the paper's integral forms. **CHECKED** matrix version. Work over $\mathbb C[w^{\pm1}]_{(w-1)}$, $h=w-1$. Let $P=P_0+hP_1+\cdots$ be a square finite free matrix invertible over the fraction field. For $v\in\ker P_0$ the obstruction to finding $x\bmod h^2$ lifting $v$ with $Px=0\bmod h^2$ is $[P_1v]\in\operatorname{coker}P_0$. Its rank counts elementary divisors of order exactly one. More generally, if $a_j=\dim_{\mathbb C}\ker(P\bmod h^j)$ and $a_0=0$, $a_j-a_{j-1}$ counts orders at least $j$.

Suppose columns are ordered products of Laurent polynomials $x_p$ with coefficients invariant under $w\leftrightarrow w^{-1}$, in a monomial basis with $X^a X^b=w^{N\Lambda(a,b)}X^{a+b}$ for integral skew bilinear $\Lambda$ and integer $N$. Allow a fixed specialization $\pi$ forgetting auxiliary exponents after multiplication, and a bar-symmetric target basis regular and independent at one. On each tensor use
$$\frac12\sum_{p<q}\pi\!\left(\{x_p,x_q\}\,\prod_{j\notin\{p,q\}}x_j\right),\qquad
\{X^a,X^b\}=2N\Lambda(a,b)X^{a+b}$$
on classical representatives. Combine columns according to $v$ and reduce modulo the classical image.

## Why it works

**CHECKED.** A correction $hu$ changes the first term by $P_0u$. Infinitesimal basis changes contribute $AP_0+P_0B$ and disappear between kernel and cokernel. Symmetric coefficients have zero first derivative at one. The remaining exponent is the sum over ordered pairs. A Smith term $h^e$ contributes $\min(j,e)$ to $a_j$, proving both counts.

## Limits

**ARGUED.** Take brackets before specialization. Changing the lifts requires compatibility, for instance each auxiliary shift pairs constantly against each factor's exponent support, making the correction a multiple of its ordinary product. The global tensor identification and crystal comparisons were not verified.

## Tried on

- **Yang–Mills (2026-12-26), untested diagnostic.** For a truncated family of dependent loop observables project its first deformation from kernel to cokernel. If every correction is a basis change this finds nothing. A finite rank lift gives no uniform spectral lower bound.
