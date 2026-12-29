---
name: A common uniform variable by balancing signed measure
does: Realizes an arbitrary bounded law under two atomless probabilities with one measurable function.
use_when: Two invariances allow changing a random variable or a probability law separately but not simultaneously.
kind: construction
field: Probability theory
status: proved
checked: CHECKED by Codex for the sign-set cancellation, absence of atoms and equal-measure case. No Lean replay.
source: https://doi.org/10.5281/zenodo.25652694 v53.41 archive, proofs/open-problems-solved/fadina-liu-wang-law-invariance/PROOF.md, Steps 1–4
found: 2026-12-26
---

## Statement

PROVED. On an arbitrary measurable space let probabilities \(P,Q\) each admit a measurable uniform variable on \([0,1]\). There is one such variable uniform under both. Consequently, if a functional \(F(X,P)\) on bounded real variables and such probabilities respects equality in distribution at fixed \(P\) and respects equality of the laws of a fixed \(X\) across probabilities, it respects equality of laws when both arguments change.

## Why it works

CHECKED. With densities \(p,q\) relative to \(P+Q\), partition into \(A=\{p>q\}, B=\{p<q\}, C=\{p=q\}\). The positive and negative parts of \(P-Q\) have equal mass \(d\). If zero, use the original uniform under \(P\). Otherwise normalize each part. On \(A\), a uniform variable under \(P\) has no atoms under the normalized positive part by domination. Apply its continuous distribution function under that part. Do the same on \(B\) with \(Q\). Paste these two variables and the original \(P\)-uniform on \(C\) to get \(Z\).

For every Borel set the two differences are \(d\) times its length in \([0,1]\), with opposite signs. The common distribution of \(Z\) has no atoms since the difference densities are strictly nonzero on their respective pieces. Its own distribution function makes \(Z\) simultaneously uniform. Apply a bounded quantile map to obtain \(W\) with the common target law. Then \(F(X,P)=F(W,P)=F(W,Q)=F(Y,Q)\).

## Limits

Uniformity is marginal only. The construction need not preserve a filtration, geometric locality or independence from other observables. More than two laws require another argument.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct use. Matching a scalar under two normalized finite-volume measures discards their normalizing constants and need not respect a common local observable.
