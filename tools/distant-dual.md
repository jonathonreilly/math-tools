---
name: Dual lower bound from dilute distant copies
does: Converts an upper bound for adding positive tests into a sharp lower bound on the original energy.
use_when: Negative test directions are forbidden, but broad positive backgrounds are almost invisible to a comparison form.
kind: bound
field: Harmonic analysis and arithmetic geometry
status: proved
checked: CHECKED by hand here, separating the fixed-copy limit from dilution and the final background limit.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L17402-L17532 (§27, distant translates and lower bound)
found: 2026-12-27
---

## Statement

**PROVED in §27. CHECKED portable form.** On a cone stable under sums, positive scaling and translations \(U_t\), let \(E\ge0\) be finite and \(Q\) a nonnegative quadratic form with translation-invariant polarization. Fix \(F\). Suppose a symmetric translation-invariant bilinear comparison \(S\) satisfies
\((S-Q)(A,U_t B)\to0\) as \(|t|\to\infty\) for each fixed pair. For every auxiliary \(H\) used below and every \(n\), assume there are sequences of \(n\) shifts \(t_i\) tending to infinity in absolute value with all pairwise distances tending to infinity, \(Q(U_{t_i}H-H)\to0\), and, with \(Y=n^{-1}\sum_i U_{t_i}H\),
\[
 0\le E(F+Y)\le E(F)+2S(F,Y)+S(Y,Y)+C(F,H)/n.
\]
Then \(E(F)\ge Q(F)-Q(F+H)\). If admissible \(H\) make \(Q(F+H)\) arbitrarily small, \(E(F)\ge Q(F)\). No quadraticity of \(E\) is required.

## Why it works

**CHECKED.** For fixed \(n\) only the diagonal error \((S-Q)(H,H)/n\) survives. Cauchy–Schwarz for \(Q\) sends the remaining terms to \(2Q(F,H)+Q(H)\). Let \(n\) increase and complete the square. Only then vary \(H\). Neither the threshold for separation nor \(C(F,H)\) needs to be uniform across the backgrounds.

**PROVED.** For compactly supported nonnegative bounded-variation signals with finitely many colors choose a smooth nonnegative plateau \(\phi=1\) near zero and \(H=b\phi(\cdot/L)-F\), \(b\ge\|F\|_\infty\), \(L\) large. The plateau is constant across colors. Only the trivial representation remains, where the frequency list avoids zero. The transform \(bL\hat\phi(Lu)\) then decays uniformly with a summable squared envelope under the logarithmic local counting bound. Returns follow by simultaneous phase recurrence and a summable spectral tail. Take multiples of one large near-return for fixed \(n\).

**CITED.** The additional-condition bound comes from [H], the Dec 19 symmetric-powers paper, Prop. 9.46 and Lemma 11.9. The Artin paper supplies the real ordinates. The reverse comparison uses [triple convolutions](common-triple.md).

## Limits

A constant mode with positive mass blocks this padding. In a continuous spectral measure, approximate nullity of the plateau alone does not give recurrence. If \(d\mu(u)\) is comparable to \(|u|^\alpha du\) near zero with \(\alpha>-1\), the local squared plateau cost scales as \(L^{1-\alpha}\) by substitution, even without an atom.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** First center observables to remove the vacuum, fix a box and test the upper increment inequality on separated real-time probes. A known two-slice lower bound alone supplies neither this estimate nor the choice of comparison form. Test a free finite-volume photon oscillator. Its nonzero discrete modes admit both recurrence and broad padding, so only the comparison input could distinguish the theories.
