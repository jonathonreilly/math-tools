---
name: Parity test for cross-fitted reversal scores
does: Certify zero mean under a symmetry of fitted moments and expose spurious asymmetry from pooling.
use_when: Two fitted covariance matrices measure a symmetry defect through inverse-weighted cross terms.
kind: comparison
field: Statistical neuroscience
status: proved
checked: CHECKED by Codex by trace conjugation and an explicit two-coordinate example
source: https://hexagonmath.org/2612.06966v1 §2, first proposition (c)–(d)
found: 2026-12-26
---

## Statement

PROVED. Let \(P=P^T=P^{-1}\) swap two coordinate blocks. Take independent symmetric positive definite random matrices \(A,B\) in a fixed basis with integrable entries and integrable \(M(X)=PX^{-1}P-X^{-1}\) for \(X=A,B\). If \(P\,\mathbb E X\,P=\mathbb E X\) for both, then
\[
\mathbb E\,\tfrac14\operatorname{tr}(M(A)B+M(B)A)=0.
\]
For Gaussian forward and swapped zero-mean pairs this is the symmetrized held-out likelihood contrast with the indicated untruncated normalization.

## Why it works

CHECKED. Independence factors the expectation of each trace. Conjugating by \(P\) negates the inverse difference and preserves the other mean. For a failure take \(A=B\) equally likely to be \(\mathrm{diag}(2,1)\) or its swap. Both means are invariant but the score is always \(1/4\). Subtracting the joint mean of two trials similarly makes their residuals negatives of each other and their quadratic estimates identical.

## Limits

ARGUED. Swap symmetry of raw one-step pairs need not survive separate centering on overlapping samples. A marginal ridge need not regularize the full pair matrix. No conclusion for medians of dependent splits. The neural controls are empirical. I did not rerun them.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Time reflection symmetry can hold with massless spectrum. This can audit a diagnostic, without certifying decay.
