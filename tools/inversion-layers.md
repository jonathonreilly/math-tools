---
name: Charging prediction errors at crossing levels
does: Separate total completion time into an optimal baseline, simultaneous service and an inversion budget.
use_when: One leading job runs ahead of a synchronized waiting set ordered by an unreliable ranking.
kind: counting
field: Learning-augmented scheduling
status: proved
checked: Codex checked pair multiplicities, the integrated charge and profile rescaling
source: https://hexagonmath.org/2612.08022v1 §§4–7, Layer accounting for an arbitrary order through The smoothness bound
found: 2026-12-26
---

## Statement

**PROVED** For positive job sizes \(p_i\) available at zero in predicted order \(1,\ldots,n\), consider the unit-speed preemptive nonidling rule with earliest unfinished job committed. Other unfinished jobs have common service level \(\ell\), continuous and nondecreasing, held fixed when fewer than two jobs remain. Committed service is at least \(\ell\). Assume finitely many piecewise constant rate intervals and completion of all jobs. At almost every service level \(s\), let \(U_s\) count unfinished jobs when \(\ell\) first reaches \(s\), zero if never. Let \(C_s\) count pairs \((a,b)\) with \(p_b\le s<p_a\) and \(b\) unfinished when \(a\) crosses \(s\). For total completion time \(F\) and shortest-first optimum \(O\),
\[
 F=O+\int_0^\infty\binom{U_s}2ds+\int_0^\infty C_sds,\qquad
 \int C_sds\le\eta=\sum_{a<b}(p_a-p_b)_+ .
\]

## Why it works

**CHECKED** Charge a service increment the number of unfinished jobs. At layer \(s\), the \(m\) jobs larger than \(s\) contribute themselves and each mutual pair at least once, giving \(m(m+1)/2\), the optimum density. A pair counts twice exactly when both survive to the common level. An earlier crossing below that level is by the committed job, so another large job cannot cross earlier while still present at such a crossing. Each short survivor forces \(a<b\) and costs at most the interval \([p_b,p_a)\).

**PROVED** For maximal robust commitment with parameter \(R>2\), normalize layer mass by \(dw=m(m+1)ds/(2O)\). Prepend a zero segment of length \(w_0=2\eta/((R-2)O)<1\) to the ideal profile and compress it onto the remaining interval. **CHECKED** The old zero balance gains \(-\eta/O\) since the integrand at zero is \(-(R-2)/2\). A squared deficit integral \(c-1\) becomes \(c-1+(2-c)w_0\).

## Limits

The latter application uses **CITED** ideal-profile and scheduler facts. The first-violation estimate charges a short survivor twice and gives at most twice the proposed optimal error multiple. I did not verify the cited scheduler analysis.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No natural monotone service level or ordered inversion cost.
- **ARGUED** Sharp smoothness for maximal robust commitment. Look for instances saturating both charges on the same layers.
