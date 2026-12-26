---
name: A candidate-side certificate for covariance regret
does: Bound constrained quadratic regret from the covariance discrepancy at the fitted decision without solving the reference problem.
use_when: A large covariance error can lie in directions irrelevant to the chosen position.
kind: bound
field: Quadratic optimization
status: proved
checked: CHECKED the sign of the optimality term and the slack by completing the square.
source: https://arxiv.org/pdf/2612.40368v1 §4.2, Proposition 1, pp. 9–10
found: 2026-12-26
---

## Statement

**PROVED.** Let $C,\widehat C$ be real positive semidefinite covariance matrices, $s$ a fixed vector, $H$ a fixed linear map and $P$ symmetric positive definite. Minimize $J_C(x)=(s+Hx)^t C(s+Hx)+x^tPx$ over the same nonempty closed convex set for both inputs. Write $x,y$ for the minimizers at $C,\widehat C$, $A=H^tCH+P$, $\delta=y-x$, and $e=H^t(\widehat C-C)(s+Hy)$. Then
\[
 \|\delta\|_A^2\le J_C(y)-J_C(x)
 \le -2e^t\delta-\|\delta\|_A^2\le e^t A^{-1}e .
\]
The final upper bound equals regret if both half-gradients vanish. On a common box face use only the free coordinates and the corresponding principal submatrix of $A$ for equality when both positions are in its relative interior.

## Why it works

**CHECKED.** Expand at the two endpoints. Reference optimality gives the lower bound. At the candidate, $\nabla J_C(y)/2=\nabla J_{\widehat C}(y)/2-e$ and $\nabla J_{\widehat C}(y)^t\delta\le0$. The slack against the final bound is $\|\delta+A^{-1}e\|_A^2-\nabla J_{\widehat C}(y)^t\delta$. Replacing the exposure at $y$ by that at $x$ changes the certificate.

## Limits

The result needs the reference covariance on the decision space. It bounds loss in the stated objective only. A change of active constraints can make the slack large. **CITED** the empirical comparisons are retrospective. I did not validate their data.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** Could certify the loss of a fitted quadratic variational test when its true Gram matrix is known. Check the inverse on a near-null direction first. If its norm grows with refinement and the discrepancy has a component there, the certificate can lose uniformity. No route to a full trace bound identified.
