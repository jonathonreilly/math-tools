---
name: Two-ended centering of multilinear path products
does: Reduces a path product to endpoint predictors with at most one raw label plus explicit double-centered errors.
use_when: Directly replacing every factor by a conditional mean fails on rare coordinates.
kind: comparison
field: Spin glass dynamics and random matrices
status: proved
checked: Codex rederived the double telescope and the finite gradient evolution by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cutoff-throughout-the-high-temperature-Sherrington-Kirkpatrick-phase-September-24-2026/paper.pdf §7, Wick strings and two-ended centering, proof of averaging, §4 for the vector generator
found: 2026-12-22
---

## Statement

**PROVED** for the paper's Wick products. **CHECKED** algebraic version. Let $B$ be any multilinear form in ordered slots $0,\ldots,k$ and $a_i,l_i,r_i$ compatible inputs. Write $l_{<i}$ for the ordered prefix and similarly for other ranges. Then
\[
\begin{aligned}
 B(a)={}&\sum_{i=0}^k B(l_{<i},a_i,r_{>i})
 -\sum_{i=0}^{k-1} B(l_{\le i},r_{>i})\\
 &+\sum_{i<j}B(l_{<i},a_i-l_i,a_{i<\cdot<j},a_j-r_j,r_{>j}).
\end{aligned}
\]
For integrable tested products choose $l_i=E[a_i\mid X_0]$, $r_i=E[a_i\mid X_t]$. If each expected doubly centered term after a linear test has magnitude at most $\epsilon_{ij}$, the first line has error at most $\sum_{i<j}\epsilon_{ij}$ in that test. No independence of the labels is assumed.

## Why it works

**CHECKED.** Telescope the first mismatch from the left, then telescope its suffix from the right. The all-left term cancels. There is no cost in the number of intermediate raw slots beyond the actual double-error estimates.

**PROVED** application. For heat-bath signs with means $m_j$ conditional on the other spins and half-flip differences $d_i f=(f(x)-f(x^{(i)}))/(2x_i)$, let $L=\sum(m_j-x_j)d_j$. The product rule gives $dL=\mathscr G d$ where
\[
 (\mathscr G p)_i=(L-I)p_i+\sum_j(d_i m_j)(p_j-2x_i d_jp_i).
\]
Its path expansion yields time-ordered products. The paper represents the right predictor by an independent stationary continuation from the endpoint. It centers before differentiating, retaining the derivative reaching the terminal gradient. This lets an initial vector orthogonal in the limit to the prescribed finite calculations suppress the double errors in pairings with exact gradients.

## Limits

Conditional centering does not imply double cancellation. With trivial endpoints, two equal centered signs and ordinary multiplication the error is one. The SK estimate uses polynomial bounds, subexponential initial density, a terminal Hessian bound and fixed times before large-time limits. I did not check its full path-network estimates. No operator-norm replacement follows from the identity.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · open.** Expand a blocked boundary response from both faces. Keep deterministic gauge-invariant projections and test the centered terms on a pair of neighboring plaquettes sharing a link. An order-one connected term repeated across the face kills independent per-site replacement. A trace application needs summation over all boundary modes.
