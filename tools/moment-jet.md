---
name: Moment tests of polynomial patches in semidefinite shadows
does: Forces high-order proximity to the feasible set after a finite positive moment test.
use_when: A low-degree parametrization lies on a boundary and pseudoexpectation moves it to the wrong side.
kind: counterexample
field: Real algebraic geometry
status: proved
checked: Codex checked the common-kernel repair, extension and inverse loss by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hyperbolicity-Cones-Without-Semidefinite-Lifts-October-5-2026/nonliftable-hyperbolicity.pdf §5, Moment tests of analytic lift data and The contradiction
found: 2026-12-26
---

## Statement

**PROVED.** Suppose $C=\{x\in\mathbb R^a:\exists u\in\mathbb R^k,\ L(x,u)\succeq0\}$ for a finite real symmetric affine pencil. Let $p:\mathbb R^n\to\mathbb R^a$ be polynomial with $p(\Omega)\subset C$ on a nonempty semialgebraic open set. For an integer $b\ge\max(1,\deg p)$, let $\lambda$ be real linear through degree $2b$, with $\lambda(1)=1$ and $\lambda(q^2)\ge0$ for $\deg q\le b$. On some nonempty open $\Omega'\subset\Omega$, for each fixed $c\in\Omega'$ and all small $\epsilon>0$ there is $x'\in C$ with
\[
\|x'-\lambda_z p(c+\epsilon z)\|=O_c(\epsilon^b).
\]
Data given only through $2j\ge\deg p$ extend for any $b\ge\max(j,\deg p,1)$ if positive **strictly** on nonzero squares through level $j$.

## Why it works

**CITED** analytic stratification and Sard give an open patch on which the projection of the graph $L(p(s),u)=FF^T$ has a local analytic section. **PROVED** truncate $u,F$ at order $b$. Testing the product of truncated factors gives a PSD matrix. Testing the pencil gives $P_\epsilon$ differing by $O(\epsilon^{b+1})$ since all lower coefficients agree.

**CHECKED.** The common kernel of all feasible pencil values is killed by every Taylor coefficient of the selected pencil. A maximum-rank feasible value is strictly positive on the complement, since averaging two PSD matrices intersects their kernels. Mixing it in with weight $\epsilon^b$ repairs the error there, leaving the kernel intact. For extension, choose the next odd moments arbitrarily, then set the next even layer to a large common multiple of Gaussian moments. Only the new diagonal block uses that layer, so its Schur complement becomes positive definite while repeated moments stay consistent.

## Limits

The center is chosen on an open set. One exceptional center cannot refute a lift. Semidefinite truncations need not extend. For example $\lambda(1)=1$, moments 1 through 3 zero, fourth moment 1 give PSD through degree two but the zero norm of $z$ forbids its nonzero pairing with $z^3$ at level three.

**CHECKED** in the paper's application $A\gtrsim\epsilon^4 I$ and the bounded data violate $t\ge\operatorname{tr}(A^{-1}Q(y))$ by order four, with $Q$ quadratic. An order-$b$ repair loses at most eight powers from the two inverse factors, so $b>12$ suffices. The paper takes 16. See [tangent-rank](tangent-rank.md) for the independent seed check.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a falsifier only. For a proposed exact finite SDP description of attainable Wilson moments, find a polynomial family of actual data and a moment deformation violating a valid inequality on an open set. Discard this test immediately if the construction needs only one-sided outer bounds. It gives no gap by itself.
