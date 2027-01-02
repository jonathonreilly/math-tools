---
name: From nearly orthogonal votes to a hitting list
does: Converts conditional prediction accuracy into a short list hitting the observed data, with an obstruction from conditional resampling.
use_when: Many different samples can explain the same prediction but disjoint samples force nearly uncorrelated labels.
kind: counting
field: Statistical learning theory
status: proved
checked: Codex checked the second moment and the fixed point inequality for distinct hits
source: https://arxiv.org/pdf/2612.36889v1 §§4.1–4.3, Lemmas 1–3 and Corollary 1, pp. 11–16
found: 2026-12-28
---

## Statement

PROVED in the indicated parameters, CHECKED in this general form. Consider samples of length \(n\ge1\) on a finite vertex set. Write \(\bar S\) for the set of sampled vertices. For each total sign predictor \(g\), suppose samples with conditional error below \(\tau>0\) have votes \(Z_S\) in a common real \(L^2\), with \(\|g\|_2\le1,\ \langle g,Z_S\rangle\ge a>0,\ \|Z_S\|^2\le B\) and \(\langle Z_S,Z_T\rangle\le b<a^2\) for disjoint good samples. For \(B\ge a^2\) there is a list \(L(g)\) of size at most \(n(B-b)/(a^2-b)\) hitting every good sample.

Suppose for every list \(T\) this short, given any possible sample with item \(i\) removed, \(\Pr(X_i\in T\mid S_{-i})\le\lambda(1+|T\cap\bar S_{-i}|)/n\). Any replacement-\((\varepsilon,\delta)\)-differentially private predictor (one replacement changes any output event probability to at most \(e^\varepsilon\) times the old probability plus \(\delta\)) then has expected error at least
\[
 \tau\left(1-\frac{e^\varepsilon\lambda+n\delta}{1-e^\varepsilon\lambda}\right)
 \quad(e^\varepsilon\lambda<1).
\]
Use conditional error for a fresh test given the sample, with learner coins independent of the test.

## Why it works

CHECKED. For \(M\) disjoint good samples, \(a^2 M^2\le\|\sum Z_S\|^2\le BM+bM(M-1)\). Take the union of a maximal disjoint family. The hit probability is at least one minus expected error divided by \(\tau\). Fix the list selection in advance. Resample item \(i\) independently given the others. The new output list is then independent of the old item conditionally. Its expected number of hits on the remaining sample is at most \(H\), the original expected number of distinct hits, since the resampled full law is unchanged. Privacy and summation give \(H\le e^\varepsilon\lambda(1+H)+n\delta\).

The paper takes \(a=3/4,\ B=(1+\nu)2^{n-1}, b=\nu<1/64,\tau=1/64,\lambda=1/64,\varepsilon=1,\delta=1/(4n)\). Each sample of \(t\) distinct vertices votes only on compatible unseen vertices with magnitude \(2^{t-1}\). The four sign patterns of two disjoint samples almost cancel.

## Limits

Needs a common test measure and a conditional list bound, not a marginal rarity estimate. I checked the algebra, not all random graph or multiclass reductions.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Untested as a diagnostic only. Try using separated boundary probes as votes against a candidate persistent mode. A large common covariance kills the packing gain. No privacy condition or corresponding conditional hit bound for Wilson fields has been shown.
