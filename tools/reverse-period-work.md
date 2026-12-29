---
name: Entropy cost of reversing a period change
does: Compare two Gibbs normalizers by a computable path cost and test failed transports using the terminal law.
use_when: A sharp relative free energy must survive many simultaneous local changes of boundary identifications.
kind: decay-and-gaps
field: Lattice gauge theory and probability
status: conditional
checked: CHECKED by Codex by the path density identity and an old plaquette test. Lean checked scalar balance and four-axis arithmetic.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/counting.pdf §6, pp. 13–14 and https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/sparse.pdf §6, pp. 11–13 for reversal. Gibbs comparison and seam obstruction derived here.
found: 2026-12-28
---

## Statement

CHECKED by hand, conditional extension. Let $H_0,H_m$ be bounded real energies on a common probability space with normalizers $Z_i=\int e^{-H_i}$. Start forward law $P$ in the Gibbs law at 0 and run Markov kernels $K_1,\ldots,K_m$. Start $Q$ in the Gibbs law at $m$ and use backward kernels $R_m,\ldots,R_1$. Write paths in the same chronological order. Assume positive densities with respect to the product reference and integrable log ratios. The same identities hold with a common dominating path measure and mutually absolutely continuous forward and reverse path laws from reference starts. Put
\[
 W=H_m(X_m)-H_0(X_0)+\sum_t\log\frac{K_t(X_{t-1},X_t)}{R_t(X_t,X_{t-1})}.
\]
In the latter setting use the log ratio of the two reference-start path laws for the sum. Then
\[
 \log(Z_0/Z_m)=E_P W-D_{\rm KL}(P\Vert Q)\le E_P W.
\]
For any path event $G$ of positive probability, the same log ratio is at most $E_P[W\mid G]-\log P(G)$.

## Why it works

The log path ratio equals $W-\log(Z_0/Z_m)$. Integrate directly or under the conditional law, adding the conditioning cost. If the reverse step is the same kernel reversible for the new energy $H_t$, the work becomes $\sum_t(H_t-H_{t-1})(X_{t-1})$. No intermediate normalizers are needed. The omitted relative entropy dominates the terminal relative entropy. Thus any bounded terminal statistic in $[-1,1]$ with mean discrepancy $a$ costs at least $a^2/2$ in slack by Pinsker. These are Gibbs consequences of the path comparison used for counting in the source papers.

## Limits

A zero reverse probability on a possible forward transition can make the cost infinite. The expectation must use the actual forward law. Equilibrium averages at intermediate parameters require an additional argument. The bound can waste an entire seam area even when the log ratio is tiny.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED for raw relabeling and ARGUED for better paths. Reglue two identical rectangles by exchanging the heads of their temporal wrap links. Under unchanged links a new crossing plaquette has zero mean. This survives gauge randomization in the new geometry. If its true Gibbs mean is $m$, process the normalized trace $\tau$ into a bit with success probability $(1+\tau)/2$. The terminal divergence is at least $-\log(1-m^2)/2$, the cost of a fair bit against a bit of bias $m$. This diverges at weak coupling by [the uniform plaquette estimate](../coverage.md#reversing-a-change-of-period). Test reversible SU(2) block updates at progressively reconnected seams and measure the signed work. Uniform control is open.
