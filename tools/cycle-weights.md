---
name: Frobenius weights on invariant jets
does: Excludes eigenvalue one on a singular quotient by adding local weight bounds on balanced monomials.
use_when: Individual arrows may have weight zero or less and the quotient has higher degree tangent generators.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: Codex derived the weight estimate from the central torus and checked the finite jet passage by hand
source: https://arxiv.org/pdf/2612.37293 §7.3 pp. 69–72, especially (7.3.2)
found: 2026-12-29
---

## Statement

PROVED in the deformation setting of §7.3. Here is the linear algebra used there. Work over an algebraically closed characteristic-zero field with a chosen embedding into ℂ, with \(Q>1\). Write
\(H=\bigoplus_{ij} E_{ij}\otimes\operatorname{Hom}(V_i,V_j)\)
for finitely many finite dimensional spaces. The product of the general linear groups of the \(V_i\) acts by base change. An endomorphism \(F\) acts only on the \(E_{ij}\). Suppose every eigenvalue there has modulus at least \(Q^{(1+w_j-w_i)/2}\) for real \(w_i\). On invariant homogeneous polynomials of degree \(m>0\), pullback by \(F\) has all eigenvalue moduli at least \(Q^{m/2}\).

This excludes 1 also on the cotangent space of a fixed point if that space is an equivariant subquotient of a finite filtered space whose graded pieces are equivariant quotients of the above invariants in positive degrees. It suffices to have the hypotheses for a positive iterate.

## Why it works

PROVED. After fixing the stable factors by iteration, the paper uses trace generators along oriented cycles. The field weights on successive Hom spaces cancel, leaving a contribution of one per arrow. CITED inputs include rigid cohomology weight bounds and quiver invariant theory.

CHECKED. Just use central scalars at each vertex. A fixed monomial must have equal in- and out-degree there. Triangularize each arrow action separately. The eigenvalues on this balanced part are diagonal products with exponent at least \((m+\sum_{ij}m_{ij}(w_j-w_i))/2=m/2\). Pullback uses a transpose, without inversion. On the formal slice with maximal ideal \(\mathfrak m\), if \((\mathfrak m^N)^G\subseteq(\mathfrak m^G)^2\), then the invariant cotangent space is a quotient of \(\mathfrak m^G/(\mathfrak m^N)^G\). Exact invariants and the equivariant graded surjections (7.3.2) suffice. A filtration preserves the list of eigenvalues with multiplicity.

## Limits

ARGUED. Equivariance on the graded pieces matters. Linear functions alone miss generators such as \(xy\) for opposite scalar charges. The geometric comparison, finite jet containment in this moduli problem and Lefschetz theorem were not independently verified.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), untested. Look for costs differing by endpoint potentials in a charged expansion. Kill the direct transfer on a single unsuppressed neutral loop. Gauge invariance alone permits such a loop even for U(1), and no positive per-edge cost or sum over multiplicities follows.
