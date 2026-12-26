---
name: Undo missingness shifts after weighted calibration
does: Obtain marginal treatment-effect sets from a respondent model under a specified conditional location shift.
use_when: One counterfactual is missing and assignment at prediction time may depend on potential outcomes.
kind: bound
field: Nonparametric statistics
status: claimed
checked: Codex supplied a marginal proof by weighted ranks and total variation. Supplementary proof unavailable.
source: https://arxiv.org/pdf/2612.41200v1, pp. 6–7, 10–11 and 14, (3.3), Algorithm 1, Theorem 4.1
found: 2026-12-26
---

## Statement

CHECKED derivation of the claim in Theorem 4.1. Independent identically distributed trial units have covariates \(X\), real outcomes \(Y_a\), response indicators \(R_a\), \(a=0,1\), and independent Bernoulli assignment with probability strictly between zero and one. Observe the assigned response and outcome when available. Assume \(p_a(X)=P(R_a=1|X)\ge\epsilon>0\). Given \(X\), the respondent outcome law is the nonrespondent law translated by the specified \(\delta_a(X)\) wherever both exist. The independent test draw has the same joint law of \(X,Y_0,Y_1\), arbitrary assignment and one revealed assigned outcome.

On independent training data fit any arm predictor and \(\hat p_a\in[\epsilon_0,1]\), \(\epsilon_0>0\). For \(0<\alpha<1\) take the lower \(1-\alpha\) weighted quantile of absolute residuals of calibration respondents in arm \(a\), including an infinity score at the test point. Use weights \(1/\hat p_a(X)\), normalized together. Let \(B_a\) be the interval centered at the test prediction with that radius and \(C_a=B_a\cup(B_a-\delta_a(X_*))\). Return \(Y_1-C_0\) if treated, \(C_1-Y_0\) if control. Marginal coverage for \(Y_1-Y_0\) is at least \(1-2\alpha-\sum_a E|1-p_a/\hat p_a|\).

## Why it works

The adjusted outcome \(Y_a+(1-R_a)\delta_a\) has the respondent law given \(X\). Given training and calibration count, reweight respondents to a trial law tilted by \(b=p_a/\hat p_a\), normalized by \(Eb\). Among pooled unordered points the probability of being the tilted test point is proportional to the fitted weights, so the bad weighted ranks have mass at most \(\alpha\). Replacing the test score by infinity can only increase the quantile. CHECKED total variation from the trial law is \(\frac12 E|1-b/Eb|\le\frac12(E|1-b|+|Eb-1|)\). Undo either shift and union-bound both arms before choosing one. No joint assumption on test response indicators is needed since the union covers the original marginal mixture.

## Limits

The paper states the guarantee but defers proofs to a supplement absent from this arXiv package. The shift is a sensitivity input. The set may be disconnected or unbounded. No conditional coverage or pseudo-outcome quantile guarantee follows.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no use seen. A marginal prediction guarantee cannot certify uniform control of a cutoff family.
