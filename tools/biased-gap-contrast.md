---
name: Recovering a signed mass outside a cancellation window
does: Read a signed parameter from two biased spectral gaps even if the unbiased asymptotic has no relative accuracy.
use_when: A spectral edge is proportional to an absolute value and one has an additive control parameter.
kind: comparison
field: Quantum spin systems
status: conditional
checked: CHECKED by Codex · checked transposition of the spin terms and the two error scales
source: https://hexagonmath.org/2612.09606v1 · Differential Fourth-Gap Spectroscopy, mirror proposition and shifted comparison
found: 2026-12-29
---

## Statement

PROVED as an implication. Let \(q,K>0,\ 1\le S\le3,\ |z|\le25q^3,\ 0<\eta<1\). Suppose a scalar bias changes \(z\) to \(z_\pm=z\pm27q^3\) with the same \(K,S\), and gaps measured at a common size obey
\[
 |\Delta_\pm-4KS|z_\pm||\le A\,4KS |z_\pm|^{1+(1-\eta)/3}.
\]
Then \(D=(\Delta_+-\Delta_-)/2\) obeys
\(|D-4KSz|\le 12KA(52q^3)^{1+(1-\eta)/3}\).
If the observed contrast exceeds this error in absolute value it determines the sign of \(z\).

## Why it works

CHECKED. Each shifted magnitude lies between \(2q^3\) and \(52q^3\), with opposite signs before taking absolute values. Even at perturbation size \(4q\), the lower endpoint is \((4q)^3/32\). Half-subtraction cancels the known bias and the error becomes order \(Kq^{4-\eta}\). In the source a transpose changes the sign of precisely the Pauli words containing an odd number of \(Y\)'s. This reverses the \(y\)-field and three-spin perturbation without changing the spectrum. Applying the same bias to both mirrors breaks that ambiguity.

## Limits

The source asserts the required estimates for a fourth-minus-third gap via filtered conjugation, matching on successively smaller spectral subspaces and a volume-independent relative form bound. The key lifting and relative form steps are summarized in prose and attributed to a separate Lean development (CITED). I did not replay it. The contrast alone gives no lower bound at the unbiased point of cancellation.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No corresponding additive signed tuning of a Wilson mass is known here. An even response to the putative bias kills the test.
