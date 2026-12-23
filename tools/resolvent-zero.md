---
name: Rational spectral majorant with a prescribed double zero
does: Suppress a known fast band while upper bounding low spectral weight.
use_when: A resolvent and its squared norm are accessible and a contaminating band is localized.
kind: bound
field: Spectral theory
status: proved
checked: Scan author checked the vector version. Source count constants were not independently verified
source: [Lucian Jasper Domeisen's 22 December manuscript, Theorem 2 and §3](https://github.com/lucianjasperdomeisen/beat-lieb/blob/5c946c8e0774473e9f6eb89089029f5b9104500b/work/proof.tex#L55-L69) [commutator argument](https://github.com/lucianjasperdomeisen/beat-lieb/blob/5c946c8e0774473e9f6eb89089029f5b9104500b/work/proof.tex#L373-L391) [short certificate](https://github.com/lucianjasperdomeisen/beat-lieb/blob/5c946c8e0774473e9f6eb89089029f5b9104500b/work/proof.tex#L140-L162) [verification report](https://github.com/lucianjasperdomeisen/beat-lieb/blob/5c946c8e0774473e9f6eb89089029f5b9104500b/work/lean/TRUST_REPORT.md#L1-L15) [2026-12-22 L158–181](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L158-L181)
found: 2026-12-22
---

## Statement

For nonnegative self-adjoint $A$, $p>0$, $0\le\delta<b$, $R=(I+pA)^{-1}$, $\|1_{[0,\delta]}(A)f\|^2\le[(1+p\delta)/(1-\delta/b)]^2\|(I-A/b)Rf\|^2$. The right side uses only $\|f\|^2,\langle f,Rf\rangle,\|Rf\|^2$.

## Why it works

The scalar filter decreases to its value at $\delta$ then has a squared zero at $b$. Use $AR=(I-R)/p$. In the source count a related majorant is $(\kappa-28)^2/[\kappa(\kappa+4)^2(\kappa+36)^2]$ normalized at one. Favorable derivative signs there require a separate commutator identity.

## Limits

A broad band near a misplaced zero can cost more than a single pole. A single spectral atom already defeats a general monotonicity claim for $\sqrt t/[\kappa(\kappa+t)]$.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Try both actual guard forecasts. Two upper estimates cannot safely be subtracted to recover a signed pairing. Use [one-sided witnesses](signed-resolvent.md).
