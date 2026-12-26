---
name: Relative change of measure from exposure variance
does: Transfer a bounded nonnegative expectation without paying the reciprocal of its rarity.
use_when: The likelihood martingale only accumulates variance when the observable records exposure.
kind: comparison
field: Sequential probability
status: proved
checked: Reader checked the adapted Gaussian example and derived the stronger size-biased Jensen form. No claim about Wilson estimates.
source: https://arxiv.org/pdf/2612.40129v1 Appendix C.2, equations (C.4)–(C.7) and Remark C.2, pp. 19–21
found: 2026-12-26
---

## Statement

PROVED in the adaptive Gaussian case. CHECKED generalization. Let P≪Q be probabilities, 0≤X≤T with T>0, m=E_P X. Suppose P-almost surely \(\log(dP/dQ)\le a+M\), with a constant a and \(E_P M^2\le v m\) for v≥0. Then for any b>√(Tv)
\[
 E_Q X\ge e^{-a-b}(1-Tv/b^2)m .
\]
In fact \(E_Q X\ge m\exp(-a-\sqrt{Tv})\). More generally for an integrable log ratio L, \(E_P[XL]\le a m+c,\ c\ge0\) suffices for \(m\le e^a E_Q X+c\).

## Why it works

CHECKED. Restrict to M≤b and bound the discarded P-expectation by \(TE_PM^2/b^2\). For the stronger bound, if m>0 use the law X dP/m. Jensen gives \(E_Q X\ge m\exp(-E_P[XL]/m)\), with the same argument using a+M directly. Cauchy gives \(E_P[XM]\le\sqrt{Tm\,vm}\). Use \(e^{-c/m}\ge1-c/m\) for the additive variant. For independent standard Gaussian innovations under P, shift means under Q by −Δ only on predictable selected trials with unchanged decision rule. With X their count in T trials, the log ratio is \(\Delta^2 X/2+\Delta\sum_{\rm selected}\xi_i\). Cross terms vanish by conditioning, giving v=Δ², a=TΔ²/2. At Δ=1/(2√T) the cost is constant even for a very rare selection.

## Limits

The relevant moment is under P and must scale with m. A second moment of order one unrelated to m gives no such relative bound. A pathwise cost proportional to the number of lattice sites is prohibitive.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Take X to be a normalized squared two-row minor under two independent boundary rows. Try a reference law that makes the minor cheap and pay the likelihood only on the defect. Reject if changing the boundary costs a fixed amount per lattice face or the reference excludes any positive-defect sector.
