---
name: Separating positive scale mixtures at a single Mellin frequency
does: Exclude a proposed limiting profile uniformly over positive weights of mean one.
use_when: A near-extremizer would have to approximate a fixed curve by rescaling one kernel.
kind: rigidity
field: Extremal polynomials
status: proved
checked: Codex checked the dilation factor, tails, beta integral and finite-expansion remainder by hand.
source: https://hexagonmath.org/2612.09435v1 §§4–6 derivative comparison, Mellin bounds and finite certificate
found: 2026-12-29
---

## Statement

**PROVED.** For \(w_i>0,\ \sum_{i=1}^n w_i=n\), define \(F(u)=n^{-1}\sum_i\log(\sinh(w_i u)/(w_i u))\), \(h(x)=x^{-1}-(e^x-1)^{-1}\), \(G'(u)=(\sqrt{1+4u^2}-1)/(2u)\). Set \(\alpha=1/2+i\gamma\), γ real, and \(I(F)=\int_0^\infty u^{\alpha-1}(F'(u)-1)\,du\). Then
\[
 |I(F)|\le\sqrt2\,\left|\int_0^\infty x^{\alpha-1}h(x)\,dx\right|,
\quad I(G)=-\frac{\Gamma((1+\alpha)/2)\Gamma(1-\alpha)}
 {2\alpha\,\Gamma((3-\alpha)/2)} .
\]
If \(|F-G-C|\le e+bu\) on \([1/T,T]\), T≥1, e,b≥0, then
\[
 |I(F)-I(G)|\le4/\sqrt T+2(1+|\alpha-1|)(e+b)\sqrt T .
\]

## Why it works

**CHECKED.** Differentiation leaves the common transform multiplied by \(-2^{1-\alpha}n^{-1}\sum w_i^{1-\alpha}\), bounded using concavity of the square root. For G integrate by parts and substitute \(u=v/(1-v^2)\), \(v=G'(u)\), then use \(v^2\). Both derivatives lie between \(\max(0,1-1/u)\) and one. Bound the two tails directly and integrate by parts against F−G−C on the middle interval.

## Limits

The paper uses \(\gamma=1413472514173469/10^{14}\). To certify a small kernel transform, use \(2h(2x)-h(x)=1/(e^x+1)\) and expand geometrically in \((1-e^{-x})/2\). The integrated remainder after k terms is ≤ \(2^{-k}\sqrt\pi\) before division by \(2^{1-\alpha}-1\). I did not verify the 64-term arithmetic or the earlier coefficient stability constants. No exact zeta zero is required.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open only as a test of a proposed representation. A positive mixture for a subtracted free energy would need both a common kernel and a bounded half moment. Subtraction can introduce signed weights, so check positivity first.
- Erdős–Szekeres product problem (2026-12-29) — ARGUED · The paper gives a fixed improvement. To force divergence after division by √n one would need a profile obstruction for every fixed norm ratio.
