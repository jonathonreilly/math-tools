---
name: A tilted first-moment test for conditional errors
does: Turn conditional second-moment control with large spectral weights into a total variation bound without paying the number of indices.
use_when: Two nonnegative likelihoods have the same conditional mean and the variance weights telescope.
kind: comparison
field: Probability and quantum optics
status: proved
checked: Codex rederived the dyadic estimate and a capped bound by hand. Lean checked its integer Abel comparison.
source: https://hexagonmath.org/2612.08382v1 Part I.1–I.4, equations (3)–(11), pp. 4–6
found: 2026-12-26
---

## Statement

PROVED in the collision calculation, CHECKED abstraction. Let $P,Q\ge0$ have unit means and $\mathbb E(P\mid\mathcal F)=\mathbb E(Q\mid\mathcal F)=S$. Write $\mathbb E_*$ for expectation tilted by $S$. On a good event in $\mathcal F$ of tilted probability at least $1-\delta$, suppose
\[
 V=\mathbb E((P-Q)^2\mid\mathcal F)/S^2\le b+\eta\sum_{j=0}^J F_j(H_j-H_{j+1})
\]
with $b,\eta\ge0$, deterministic $F_j\ge0$, random $1=H_0\ge\cdots\ge H_{J+1}\ge0$ and $F_j\mathbb E_*\sqrt{H_j}\le C$ for every $j$. Ignore $S=0$. Then
\[
 \mathbb E|P-Q|\le 2\delta+\sqrt b+\sqrt\eta\left(1+\frac{\sqrt2 C}{1-2^{-1/2}}\right).
\]

CHECKED extension for a bounded loss. Under the same tail hypotheses, replace \(V\) by any nonnegative variable with the displayed upper bound on the good event. If \(t=\eta C\le1\), then
\[
 \mathbb E_*\min(1,V)\le \delta+b+t(2+\log(1/t)).
\]
Use zero for the last term at \(t=0\). This version is a local derivation motivated by the paper. It is useful when the observation already has a cap, as in [replica pairing](pairing-projection.md).

## Why it works

CHECKED. Conditional positivity and Cauchy–Schwarz give $\mathbb E|P-Q|\le\mathbb E_*\min(2,\sqrt V)$. Terms below weight one cost at most one inside the root. In each nonempty bin $[2^a,2^{a+1})$, $a\ge0$, take its first index $j_a$. All its differences sum to at most $H_{j_a}$, even for a disconnected bin. Its expected square-root contribution is at most $2^{(a+1)/2}C/2^a$.

PROVED. For photon occupations $H_j=h_{r+j}h_{r-j}/h_r^2$ with $h_d$ complete homogeneous, $S=h_r/\mathbb E h_r$. Cauchy–Schwarz gives $\mathbb E_*\sqrt{H_j}\le\sqrt{\mathbb E h_{r+j}\mathbb E h_{r-j}}/\mathbb E h_r$. The collision factor cancels the finite-mode factorial correction in this bound before summation.

CHECKED capped bound. Put \(z_j=\eta\max_{i\le j} F_i\), \(z_{-1}=0\), \(\Delta z_j=z_j-z_{j-1}\), \(r_j=\sqrt{H_j}\). Then \(z_j\mathbb E_* r_j\le t\) by looking at the index attaining the maximum. The weighted tail term including \(\eta\) is at most \(Y=\sum_j\Delta z_j r_j^2\) by summation by parts. Define \(g_j=r_j/\max(1,\sqrt Y)\), \(w(z)=\min(z,\sqrt z)\). Every prefix satisfies
\[
 \sum_{i\le j}\Delta z_i g_i\le w(z_j)
\]
by \(g_i\le1\) and Cauchy–Schwarz with \(\sum\Delta z_i g_i^2\le1\). Multiply the slack increments by decreasing \(g_j\) and sum. The result is nonnegative since it is a sum of prefix slacks times successive drops of \(g\), ending with a drop to zero. Thus
\[
 \min(1,Y)=\sum\Delta z_j g_j^2\le\sum\Delta w(z_j)g_j\le\sum\Delta w(z_j)r_j.
\]
In expectation the last sum is bounded by the integral of \(\min(1,t/z)\,dw(z)\) from zero to infinity, since the integrand decreases. The three intervals split at \(t,1\) cost \(t,t\log(1/t),t\). Charge bad events at one. [Lean](../work/2026-12-26/b00/Abel.lean) checks the finite signed-prefix comparison in integer units. The real inequalities are hand arguments.

## Limits

A rare event must be rare under the tilt. Signs can be discarded only in an upper bound. I did not verify the uniform Stirling and large-deviation estimates that set the paper's final rate.

CHECKED sharp order. Take a random integer \(0\le L\le J\) with \(\Pr(L\ge j)=2^{-j}\) for \(0\le j\le J\), \(H_j=\mathbf 1_{\{L\ge j\}}, F_j=2^j, C=1\), \(\eta=2^{-J}\), and \(V=\eta 2^L\). There are no bad events and \(b=0\). The capped mean is exactly \(\eta(1+J/2)\). A uniform linear bound in \(\eta\) fails.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing for two gluing laws conditioned on common boundary invariants. [Replica pairing](pairing-projection.md) supplies an exact cap and common tilt. First check a nonnegative tail decomposition. Reject a signed expansion with no control of the cancellations, or one for which the product \(\eta C\) outgrows its budget. The Wilson bound is open.
