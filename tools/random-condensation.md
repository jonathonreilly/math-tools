---
name: Condensation of pointwise divergence by continuous random weights
does: Turn arbitrarily large individual maximal responses into a single almost everywhere divergent datum.
use_when: Bad sets move with scale and summing their witnesses might cause cancellation.
kind: counterexample
field: Harmonic analysis
status: proved
checked: Hand check of conditioning, null sets and shift budget by Codex
source: https://arxiv.org/pdf/2612.40215v1 Lemma 2.8 p. 13 and §3.2 p. 19
found: 2026-12-26
---

## Statement

PROVED · Let \(U_t=e^{it\sqrt H}\) for a nonnegative self-adjoint operator on \(L^2(\mathbb R^n)\) as in the paper. Suppose \(\sum_j\|f_j\|_2<\infty\) and for every \(k\ge1\),
\[
 \sup_{j,\ t\in\mathbb Q\cap(0,1/k)} |U_tf_j(x)|=\infty
 \quad\text{a.e.}
\]
For independent uniform \([-1,1]\) coefficients, \(f=\sum_j\theta_jf_j\) almost surely has infinite supremum over those times a.e. for every \(k\). The same draw works for countably many such input sequences. CHECKED · Only bounded linearity at each of the countably many times is used.

## Why it works

Fix \(x\) outside the common null set where one of the time series fails to converge absolutely. Such a set suffices since \(\|\sum_j|U_tf_j|\|_2\le\|U_t\|\sum_j\|f_j\|_2\). At a single time condition on all but one coefficient. The allowed interval for the sum to land in a disk of radius \(h\) has length at most \(2h/|U_tf_j(x)|\). The event of boundedness by \(h\) at **all** times is contained in each such event. Take the infimum of these probability bounds, then Fubini and countable intersections.

PROVED · For translation-invariant evolution and norms, obtain the input by finding unit witnesses with arbitrarily high peaks on sets of measure \(\ge\eta_k>0\) inside a fixed cube \(C_k\) by time \(1/k\). On \(I=[-k,k]^n\), choose \(L\) shifts uniformly in a box \(D\supset I-C_k\). Expected missed volume is at most \(|I|(1-\eta_k/|D|)^L\). Make it below \(2^{-k}\), then select peak height above \(k2^kL\) and give each translate weight \(2^{-k}/L\). Summability of missed volumes supplies the hypothesis. Use rational times or continuous witness trajectories.

## Limits

One must control the witness norm including the L² cost. The shift argument needs a positive measure bound independent of height for each k. Discrete signs do not give the interval bound. I did not verify construction of the high-frequency patches or transfer to critical potentials.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use for the scalar pressure. For a proposed uniform maximal bound on smeared fields, look for growing individual responses to summable probes in one common space. Reject if the time maps or the almost-everywhere domain change with the cutoff. Untested.
