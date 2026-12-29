---
name: Recover graph incidence from invariant Gaussian chaos
does: Recovers a connected graph inside a product from a graded pullback of sign-invariant observables.
use_when: Many systems have the same spectral multiplicities but multiplication is also visible.
kind: rigidity
field: Ergodic theory
status: proved
checked: CHECKED by Codex — rank-one cumulants and cubic eigenspace by hand
source: https://hexagonmath.org/2612.09722v1 §4, recognition without equivariance, and §5
found: 2026-12-28
---

## Statement

PROVED. Here is the scalar finite-direction specialization of the recognition argument. On each vertex and each edge of a connected countable simple bipartite graph take independent standard real Gaussian coordinates $X_i,Y_{ij}$. Keep the algebra invariant under $X_i\mapsto s_iX_i$, $Y_{ij}\mapsto s_i s_jY_{ij}$ for arbitrary vertex signs. Grade by total vertex and total edge Hermite degrees separately. A measure-preserving factor map from a countable product of such quotients to this quotient whose pullback preserves each bidegree forces an injective graph homomorphism into one product component. A graded isomorphism with graded inverse between individual factors forces graph isomorphism.

## Why it works

CHECKED. Distinct coordinate characters exclude mixed quadratic terms. A centered unit square must become $\sum a_k(Z_k^2-1)$. Its second and fourth cumulants give $\sum a_k^2=\sum a_k^4=1$, forcing one nonzero term, and the third gives sign $+$. Orthogonality separates coordinates. For an incident triple $X_iX_jY_{ij}$ multiply by each of its three centered squares and project back onto bidegree $(2,1)$. Multiplying Hermite degree $r$ by $Z^2-1$ leaves coefficient $2r$ at that degree. The three eigenvalue-two conditions force one copy of each coordinate. This product is invariant exactly at the correct incidence. Connectedness finishes. Graded pullback intertwines these operations since the products involve only finitely many bidegrees.

## Limits

In the paper whole processes replace scalars. There one needs clopen spectral localization and matching finite fiber dimensions to force surjectivity within each coordinate. Spectral equivalence alone has no multiplication information. The coinduction and entropy comparisons were not rechecked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open as a warning about scalar reconstruction. In a Gaussian approximation, test whether products of the available scalar observables can detect incident invariant cubics. Loss of a grading or a missing invariant sector defeats this route. No Wilson gap estimate.
