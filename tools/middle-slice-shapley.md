---
name: Uniform Shapley error from two middle slices
does: Control every coalition’s additive residual by four averages and a marginal slack.
use_when: Only size averages of a set function are available but diminishing returns is justified separately.
kind: bound
field: Submodular analysis
status: proved
checked: CHECKED by Codex · checked both subset inclusions after the swap and the odd central position
source: https://hexagonmath.org/2612.09591v1 · §§1–2, uniform error theorem and two-position swap lemma
found: 2026-12-29
---

## Statement

PROVED. For real \(g\) on subsets of \(U,\ n=|U|\ge2\), let \(G(s)\) be the average over \(s\)-sets, \(m=\lfloor n/2\rfloor\), \(B=G(m)+G(n-m)-G(0)-G(n)\), and \(\phi_i\) the mean gain when adding \(i\) in a uniform random ordering. If \(\Delta_i g(Y)\le\Delta_i g(X)+\eta\) for **all** \(X\subseteq Y,\ i\notin Y,\ \eta\ge0\), then
\[
 -|A|\eta\le g(A)-g(\varnothing)-\sum_{i\in A}\phi_i\le B+m\eta.
\]
At zero slack, adding \(B/2\) to the intercept gives error at most twice the best affine uniform error.

## Why it works

CHECKED. Restrict an ordering to \(A\) for the lower bound. With prefixes \(P_j\) move from \(A\) to a middle subset via \(Z_t=(A\cap P_{n-t})\cup(A^c\cap P_t)\). Let \(\alpha_j,\beta_j\) be expected gains at step \(j\) multiplied by the membership indicator in \(A,A^c\) respectively. Exchange positions \(t+1,n-t\). The common base of the two successive sets contains the early prefix and lies inside the late pre-insertion prefix of the swapped ordering. The expected loss is at most \(\alpha_{t+1}-\beta_{n-t}+\eta\), since the two paying indicators have expected sum one. Telescope, retaining the middle gain \(\alpha_{m+1}\) for odd \(n\). Averaging any affine predictor by size makes a line whose four-point contrast is zero, so the optimum costs at least \(B/4\).

## Limits

A bound only for neighboring marginal comparisons can accumulate along a chain. Concavity of the observed mean curve alone does not imply submodularity. I did not verify all sharpness examples.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Test \(g(A)=\log Z\) with selected seam couplings enabled. Mixed differences are integrated covariances. Even a single positive difference breaks the exact version, and slack must beat the number of seam elements. CHECKED · [Two translated plaquettes](activation-curvature.md) give strict positivity with the other couplings at full strength. This defeats exact submodularity for any such pair. The required slack on a specific seam is still open.
