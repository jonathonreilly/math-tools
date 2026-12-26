---
name: Ordered Wick correctors with a first-mode cutoff
does: Cancel successive rising chaos terms while retaining the covariance drift and explicitly listing all descending terms.
use_when: The fast generator is diagonal on Wick products and correcting low frequencies would destroy smallness.
kind: multiscale
field: Stochastic transport
status: proved
checked: Codex by hand, finite recursion, first contraction and prefix denominator
source: https://arxiv.org/pdf/2612.40727v1, §4.1 eqs. (4.1)–(4.2), Prop. 4.5, §4.2 eq. (4.38) and Lemma 4.8
found: 2026-12-26
---

## Statement

PROVED in the transport setting. CHECKED finite algebra. Use independent centered stationary Gaussian coordinates u_i with variances v_i=λ_i q_i/2, λ_i>0, q_i>0, over a finite index set. Let L₀=Σλ_i(v_i ∂²_{u_i}−u_i∂_{u_i}), T=−Σu_i D_i with D_i acting on separate variables and commuting with u but not necessarily with each other. For smooth E independent of u, m≥1, and cutoff 0≤χ_i≤1 set φ₀=E and
$$\phi_n=(-1)^n\sum_{i_1,\ldots,i_n}
\frac{\chi_{i_1}:u_{i_1}\cdots u_{i_n}:\,D_{i_n}\cdots D_{i_1}E}
{\prod_{h=1}^n(\lambda_{i_1}+\cdots+\lambda_{i_h})}.$$
Colons denote the centered Gaussian Wick product. With P_j the orthogonal projection onto chaos degree j,
$$(L_0+T)\sum_{n=0}^m\phi_n
=-\sum_i(1-\chi_i)u_iD_iE+\tfrac12\sum_i\chi_i q_iD_i^2E
+\sum_{n=2}^m P_{n-1}T\phi_n+P_{m+1}T\phi_m.$$

## Why it works

CHECKED. L₀ cancels the last prefix sum with a minus sign, canceling the increasing degree part from the preceding corrector, except for the uncorrected initial modes. Multiplication by u_i also contracts against every equal index. The first contraction gives v_i/λ_i=q_i/2. Later contractions repeat an earlier index, so its λ_i in the variance is bounded by a denominator already present. Keep multiplicities when indices repeat.

PROVED. For energy near frequency 2^N the paper only cuts off the first index below L₀′2^{ηN}. Increasing m can pay for the last unpaired derivative. The lower-degree terms require a separate repeated-mode commutator bound.

CHECKED by [exact finite tests](../work/2026-12-25/b10/examples.py) with results. For two modes and m=1 through 5, differentiating ordinary monomials gave the same coefficients as enumerating the contractions, with the noncommuting words kept distinct.

## Limits

This is a finite identity. Summability, the sign of the covariance contribution and comparability of corrected energy require analytic estimates. I did not verify all of Appendix B or the infinite-dimensional Itô limit. Increasing order alone does not control the downward terms.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. Try a Gaussian high-mode integration in a single gauge-fixed block. Compute the second contraction first. Reject if its sign or its bound survives unchanged in the abelian model as the sole source of the gap, or if gauge fixing loses uniform control.
