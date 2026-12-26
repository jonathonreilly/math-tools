---
name: Density moments from a boundary sum of one-point responses
does: Control all fixed positive and negative moments of a change of measure using only a bulk increment and a summable boundary profile.
use_when: The partition function is an exponential tilt and boundary covariance bounds are missing.
kind: comparison
field: Planar random-cluster models
status: proved
checked: Codex checked the signed integral, shell sum and forward and reverse moment choices
source: https://hexagonmath.org/2612.08032v1 §§3–5, especially One-point functions and Moments of the density, input status in §1.6
found: 2026-12-26
---

## Statement

**CHECKED** General form of the finite-volume step **PROVED** in §§4–5. Take a nonzero finite positive base measure and bounded real observables \(X_e\). Put \(dP_u=e^{u\sum_e X_e-F(u)}d\mu\) with \(F\) the log normalizer. Let \(M=dP_{t+h}/dP_t\). Fix \(\alpha\in\mathbb R\). Suppose at most \(Cn\) indices lie at each integer depth \(d=0,\ldots,n\), \(n\ge1\). On the closed interval spanned by \(t,t+h,t+\alpha h\), assume
\[
 |E_u X_e-v(u)|\le C\Delta(d(e)),\qquad
 |v(u)-v(t)|\le C\Delta(n),
\]
where \(\Delta(0)=1,\ \Delta(n)\ge c n^{-\gamma}\) and \(\Delta(d)\le C(n/d)^\gamma\Delta(n)\) for \(1\le d\le n,\ 0<\gamma<1\). Then
\[
 |\log E_t M^\alpha|\le C'|\alpha h|n^2\Delta(n).
\]
The constant depends only on \(c,C,\gamma\). The square and torus applications use different choices of depth. On a torus use the bound at depth comparable to \(n\) directly on all \(O(n^2)\) terms, dispensing with the shell hypothesis.

**PROVED** Application in the paper, using **CITED** mixing estimates. Give a bond configuration weight \(e^{u\,\#\mathrm{open}}q^{\#\mathrm{clusters}}\) on the square \(\{0,\ldots,n\}^2\) with any fixed boundary partition, or on the periodic square of side \(n\). Use \(p=e^u/(1+e^u)\), \(p_c=\sqrt q/(1+\sqrt q)\), and compare \(p\) to \(p_c\). Define \(L(p)\) as the first radius where a left–right crossing of the centered square under the plane measure has probability outside \([\delta,1-\delta]\) for sufficiently small fixed \(\delta>0\), with empty infimum infinite. Let \(\Delta(d)\) be the wired minus free critical probability that a fixed edge at the origin is open in the centered square of radius \(d\).

For \(2<q<4,\ \kappa=4\pi/\arccos(-\sqrt q/2),\ 3\kappa/8-1<\gamma<1\), fixed \(A\ge1,\alpha\in\mathbb R\), \(p\) sufficiently near \(p_c\) on either side and \(1\le n\le A L(p)\), the absolute log moment under the critical law is at most \(C(q,\gamma,A,\alpha)(n/L(p))^{2-\gamma}\).

## Why it works

**CHECKED** Direct substitution, valid also for negative \(h,\alpha\), gives
\[
 \log E_t M^\alpha
 =F(t+\alpha h)-F(t)-\alpha[F(t+h)-F(t)]
 =\alpha h\int_0^1[F'(t+s\alpha h)-F'(t+sh)]\,ds.
\]
Subtract the common bulk reference before bounding either derivative. Since \(F'=\sum E_u X_e\), the boundary cost is \(O(n+n^{1+\gamma}\Delta(n)\sum_{d=1}^n d^{-\gamma})=O(n^2\Delta(n))\). Taking \(\alpha=2,-1\) bounds both directed second moments by change of measure. In the source, condition outside the local square and sandwich both expectations between free and wired. The bulk shift still uses plane covariances. The near-critical scaling relation supplies the last factor of \(h\).

## Limits

At \(\gamma=1\) the sum can lose \(\log n\). One must control the extended interval of tilts, even those outside the original pair. Restricting an infinite-volume law changes its boundary mixture with \(p\), so the finite tilt formula alone does not cover that case. I did not verify the mixing exponent. The paper describes a disputed loop argument and an alternative six-vertex route through unrefereed preprints.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). Interpolate between straight and crossed pairings of two replicas at one time cut. Subtract the response with the remote pairing changed before summing plaquettes. See the [finite-volume test](../coverage/2026-12-26.md). A surviving local bulk contribution or a bound losing the seam volume kills this estimate. Open.
- **ARGUED** Near-critical FK–Ising. The borderline sum points to a logarithm. To treat a single interface by this approach one would need cancellation after projecting the tilt to that interface.
