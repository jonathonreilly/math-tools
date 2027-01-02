---
name: Reversible truncation with a buffered proposal
does: Use posterior level sets to narrow a simulation domain while retaining a way to expand it.
use_when: A simulator is costly and premature truncation can discard a secondary mode.
kind: construction
field: Simulation-based inference
status: tested-only
checked: Codex checked the ideal density identities and a missed-mode example by hand. No training rerun.
source: https://arxiv.org/pdf/2612.37416v1 §IV A–B, Table II and Appendix C.2–4, PDF pp. 5–6 and 16–18
found: 2026-12-29
---

## Statement

ARGUED · Tested procedure. Take a prior density \(p\), simulator at parameter \(\theta\), fixed observation \(x\), fitted conditional density \(q=q_c(\cdot\mid x)\) and fitted marginal \(q_m\) covering the regions being estimated. Start with inner and outer regions \(I=O=\operatorname{supp}p\) and an empty stack. Refit on simulations targeting the prior restricted to \(O\). After an accepted fit use this order.

1. If \(q(I^c)> \operatorname{erfc}(3/\sqrt2)\), replace \(I\) by \(O\) and pop the previous outer region as \(O\), defaulting to prior support.
2. Otherwise form \(C=I\cap\{q>c\}\) where \(\log c\) is the lower \(\operatorname{erfc}(4/\sqrt2)\) quantile of \(\log q\) under \(q\). The implementation relaxes the threshold for at least 1% marginal-flow acceptance and freezes the region. If \(p(C)\le0.8p(I)\), push \(O\) and set \((I,O)=(C,I)\).
3. Otherwise retain both. Simulate on the new **outer** region. Estimate prior volumes with weights \(p/q_m\), posterior masses under a half-and-half mixture \(Q=(q+q_m)/2\) with weights \(q/Q\).

If the likelihood \(L\) is evaluable, a separate option is to double the base Gaussian standard deviation of the fitted flow, obtaining density \(b\). Retain proposals with probability \(\min(1,c'/b)\) where \(c'\) is its density's 30th percentile under \(b\). Train a fresh conditional proposal \(q_r\) on these simulations and finally weight draws by \(Lp/q_r\).

## Why it works

CHECKED · Conditional on a fixed cap and exact densities, the retained density is proportional to \(\min(b,c')\). On its plateau an ideal conditional fit learns a multiple of the likelihood. A mixture of priors restricted to sets containing \(I\) is proportional to the prior **on** \(I\), since every indicator there equals one. Neither identity ensures global posterior support.

## Limits

ARGUED · Thresholds are tunings. The paper tests 100 injections. I did not verify the coverage plots, flow errors or approximated likelihood. CHECKED · If a proposal equals the target conditioned on one of two disjoint equally weighted modes, all importance weights are equal yet the second mode is lost. Even full support with tiny proposal mass there gives the same symptom on samples that miss it.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No proof use seen. A truncated sampler cannot certify the partition ratio. A held-out flux sector tests the most immediate failure. Outcome untested.
