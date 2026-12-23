---
name: "Absorbing signed overlap roundoff into truncation bounds"
does: "Merge a polynomial evaluation error and a discarded-state tail into the same one-sided norm budgets."
use_when: "A signed spin-network or tensor contraction already uses a Cauchy–Schwarz tail allowance."
kind: "computation-to-proof"
field: "Validated numerics"
status: "proved"
checked: "Scan author checked the polynomial perturbation inequality and the two-coordinate absorption. No numerical certificate was rerun."
source: "Canli, https://github.com/arhancanli/yang-mills-mass-gap/blob/f81981ce12f300b2d2bbd07cade68eb933ec13e2/seeds/v3/interval/INTERVAL.md §§1–2.4 and 7. Status applies to the error inequality."
found: 2026-12-23
---

## Statement

For a real sum-product expression assume each monomial in its expanded computation tree carries at most $N$ factors $1+\delta$ with $|\delta|\le u$, including input errors with multiplicities. Suppose $Nu<1$. Let $M$ be the same tree evaluated exactly with absolute leaves and all plus signs. The error is at most $gM$, $g=Nu/(1-Nu)$. If $M\le\sqrt d\, h_a h_b$ and the independent truncation allowance is $\sqrt{d\tau_a\tau_b}$ for nonnegative data, total error is at most $\sqrt{d(\tau_a+g h_a^2)(\tau_b+g h_b^2)}$.

## Why it works

Bound a monomial perturbation by $(1+u)^N-1\le g$, then sum. Apply Cauchy–Schwarz to $(\sqrt{\tau_i},\sqrt g h_i)$. If the majorant is itself computed at the same accuracy and $g<1$, use $\widehat M/(1-g)$ as its upper bound.

## Limits

Exclude exceptional floating-point values and underflow, justify elementary inputs and the actual summation algorithm. Squaring a reused value repeats its existing errors. Circuit depth alone need not bound $N$.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open. Test a rotated low-spin overlap using two genuinely different recouplings. Check whether a missing representation dimension is detectable at the available tail slack. The source reports some such errors went unnoticed in a loose check.
