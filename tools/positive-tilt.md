---
name: Attenuation of a large positive local weight
does: Two reference estimates control an arbitrarily large local tilt and its normalized insertions without exponential losses.
use_when: An isolated large perturbation has a clean collar and the reference kernel mixes on a suitable symmetry class.
kind: bound
field: Disordered Ising models
status: proved
checked: CHECKED by Codex — proved the conditional inequality directly with explicit constants. Did not verify reproduction of the random high-moment norms.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Relative-Fluctuations-in-the-Weakly-Disordered-Planar-Ising-Model-October-5-2026/build/sections/norms.tex#L158-L225 §4, positive-tilt attenuation | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE3-Universality-for-the-Weak-Random-Bond-Ising-Model-October-5-2026/build/sections/pure.tex#L606 §2, positive local weight | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Relative-Fluctuations-in-the-Weakly-Disordered-Planar-Ising-Model-October-5-2026/build/sections/blocking.tex#L198-L233 §3, exact cuts
found: 2026-12-22
---

## Statement

**PROVED, expressed with the reference inputs exposed.** Let \(\mu\) be a reference law and \(P_w,P_R\) nested conditional expectations through an intermediate and an outer collar, \(P_RP_w=P_R\). On an inner region take bounded real \(B,F\) invariant under spin reversal. Assume, for every nonnegative inner function \(G\),
\(c\mu G\le P_wG\le C\mu G\) with \(0<c\le1\le C\). For every bounded even intermediate function \(H\) assume
\(\|P_R H-\mu H\|_\infty\le d\|H\|_\infty\), and that \(P_w\) maps even functions to that class. Then
\[
 \left\|\frac{P_R(e^BF)}{P_Re^B}-\frac{\mu(e^BF)}{\mu e^B}\right\|_\infty
 \le 2Cd\|F\|_\infty/c,\quad
 \|\log P_Re^B-\log\mu e^B\|_\infty
 \le (2Cd/c)\min(1,\|B\|_\infty).
\]
**CITED in row 03.** In the critical planar reference with a proportional free collar on an inner square of radius \(w\), the even transfer gives \(d=O(w/R)\) for \(R\) larger than a fixed multiple of \(w\).

## Why it works

**CHECKED.** Divide both intermediate expectations by \(\mu e^B\). The denominator \(D\) is in \([c,C]\). For \(a=\mu(e^BF)/\mu e^B\), the centered numerator \(P_w(e^B(F-a))/\mu e^B\) has norm at most \(2C\|F\|\). Transfer once and divide by \(P_RD\ge c\). The log costs \(1/c\) times the deviation of \(P_RD\) from one. Integrating the first estimate with \(tB\) and test \(B\) also gives the linear bound.

## Limits

**CHECKED.** The mean \(\log\mu e^B\) itself can be arbitrarily large. In row 03 a separate local decision selects small isolated components, and an unattenuated term needs another distant large field. That probability argument needs genuine control of dependence, independent of spin support.

## Tried on

- **ARGUED · SU(2) (2026-12-22), open, priority.** Apply to one gauge-invariant large-field block surrounded by a regular annulus. Test the likelihood bounds on a near-flat holonomy event under two separated boundary data as the cutoff shrinks. An unbounded ratio rules out the uniform version. One can seek a restricted class or an averaged estimate instead. Keep the reference log scalar in both box accounts. This attenuation alone is group blind.
