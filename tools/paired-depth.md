---
name: A two-sign activation test at minimum depth
does: Replace infinitely many asymmetric local score comparisons by one depth test and a limiting slope.
use_when: Two conjugate choices are both available but their usable depths and weights differ.
kind: bound
field: Diophantine inequalities
status: proved
checked: CHECKED by Codex by subtracting the limiting tangent and checking the odd-prime endpoint
source: https://doi.org/10.5281/zenodo.25649454 §2.2 pp. 7–8, §4.3 Lemmas 5–6 p. 14 and application p. 16
found: 2026-12-26
---

## Statement

PROVED, scalar step. Let \(q>1,\ \sigma_+\le\sigma_-,\ A_\pm=\sqrt q\,e^{-\sigma_\pm/2}\), with \(A_->1\). Define
\[
 S_\pm(c,d)=2(A_\pm\sqrt{d(2c-d)}-c)/(q-1),\quad 0\le d\le c.
\]
For \(r_0\ge2\) put \(4r=\sum_\pm S_\pm(1,1-1/r_0)\). If \(S_+(2,1)+S_-(2,1)>4r\), then for all real \(2\le c_1\le c_2\),
\[
 S_+(c_1,c_1-1)+S_-(c_2,c_2-1)>4r(c_1-1).
\]

## Why it works

CHECKED. Each derivative along \(d=c-1\) is \(2(A_\pm c/\sqrt{c^2-1}-1)/(q-1)>0\). Lower the second depth to the first. The combined derivative exceeds \(2(A_++A_--2)/(q-1)>4r\). The margin therefore increases from the tested endpoint.

The useful pairing occurs when \(v_\ell(x^2-1)\ge t>2v_\ell(2)\). One factor has valuation at most \(v_\ell(2)\), so for one sign \(\epsilon\), \(\epsilon x\) is close to 1 to depth at least \(t-v_\ell(2)\), and \(-\epsilon x\) is equally close to −1. For odd primes the loss here is zero. The source also needs CITED jet rules to control approximate derivatives.

## Limits

The scalar lemma does not prove positivity of the chosen numerical margins. The polynomial bounds are conditional on the upstream spectral inequality, prime-specific depth eligibility and the global height estimates. These and the interval optimizer were not replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Opposite contributions would need compatible signs and an independently known positive terminal slope. Merely pairing field orientations gives neither.
- Generalized Fermat equations (2026-12-26) — ARGUED, untested beyond the paper's setup. Compute the depth-two margin before invoking any global bound.
