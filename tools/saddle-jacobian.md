---
name: Normalizing a saddle by its Jacobian
does: Bounds a constrained real saddle action by zero without solving for the order parameters.
use_when: Completing a square leaves a nonpositive remainder and the derivative of the shifted coordinate.
kind: bound
field: Random dynamical systems
status: proved
checked: Codex rederived the sign by relative entropy at fixed parameters, without a contour argument
source: https://arxiv.org/pdf/2612.36818v1 Supplement D, pp. 60–62, (S236)–(S249)
found: 2026-12-28
---

## Statement

PROVED for the action in (S241). Fix \(g,Q>0,\ -1<\tau<0,\ G\ge0\) and \(C^1\) nondecreasing \(\phi:\mathbb R\to\mathbb R\). Write \(T(x)=x-\tau g^2G\phi(x)\), and let \(p\) be the centered Gaussian density of variance \(g^2 Q\). Define
\[
 S(t)=\log\int_{\mathbb R} T'(x)p(T(x))\exp[t(\phi(x)^2-Q)]\,dx .
\]
At every real stationary point in the interior of the interval of finiteness, \(S(t)\le0\), uniformly in the fixed parameters. The infimum is at most zero even if no stationary point exists.

## Why it works

PROVED. For the negative correlation sign the square remaining in (S236) has coefficient \(N\tau/(2(1+\tau)g^2)\le0\). Discard it in an upper bound. The product prefactor is now exactly the Jacobian. Since \(T'\ge1\), \(T\) is onto and \(S(0)=0\). The second derivative is a variance.

CHECKED independently. Under the normalized tilt \(P_t\) of \(P_0(dx)=T'p(T)dx\), the relative entropy is \(tS'(t)-S(t)\). At stationarity this is \(-S(t)\). Thus equality requires the tilt to leave the law unchanged.

## Limits

ARGUED only for the original stable count. Centered independent noise can disappear from the mean determinant by multilinearity. This does not remove it from the mean log determinant or from the law conditioned on a root. The paper assumes (S222), insignificant exceptions, ordinary saddle dominance and boundary control. I did not validate these, replica continuation or the simulations.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Open as a normalization check only. Try absorbing a local determinant before comparing two blocked tori. Kill the proposed bound if the shifted Haar density has a leftover factor per site without an identical extensive counterterm. The scalar sign also holds for abelian coordinates and gives no suppression of winding terms.
