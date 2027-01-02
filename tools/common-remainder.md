---
name: Algebraic independence by ordered errors from a common tail
does: Separate several real numbers using synchronized algebraic approximants and one positive remainder.
use_when: Individual approximation is extremely accurate but polynomial dependence could cancel leading errors.
kind: rigidity
field: Transcendence theory
status: proved
checked: Codex checked derivative nonvanishing, the error hierarchy and the norm exponent.
source: https://hexagonmath.org/2612.09424v1 § Independent first degrees, separation lemma, lines 375–405
found: 2026-12-29
---

## Statement

**PROVED.** Let \(z_1>\cdots>z_k>0\), \(Dz_1<1\), D>0. Along a sequence of positive integer pairs (a,b) with \(a\to\infty\) and \(b/(a+1)^{k+1}\to\infty\), suppose each real \(\alpha_{i,a}\) solves a nonzero integer polynomial of degree \(O(a+1)\) and coefficient height \(\exp(O(a+1))\). Assume \(0<\alpha_{i,a}-z_i\asymp_i R_a(z_i)\) for one common series per pair with coefficients between 0 and \(K D^n\) in degree n and zero through b, K fixed. Then the z are algebraically independent over the rationals.

## Why it works

**CHECKED.** Later errors are smaller than earlier ones by factors \(O((z_i/z_j)^b)\) for i>j. For an integral relation P of least degree take the first variable j actually used. Its partial derivative cannot vanish at z by minimality in characteristic zero. Taylor expansion makes \(P(\alpha)\) nonzero of order at most \((Dz_j)^b\). Multiply by the product of leading coefficients to the power deg P to get an algebraic integer. Every conjugate has size ≤ \(\exp(O_P(a+1))\) by root bounds. The joint field degree is \(O((a+1)^k)\), so its norm forces \(|P(\alpha)|\ge\exp(-O_P((a+1)^{k+1}))\), a contradiction.

## Limits

Tiny errors alone do not give the ordered ratios. Independent tails of opposite sign could cancel. I did not check every recurrence producing the required simultaneous approximants.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No use seen. The pressure comparison seeks an inequality on a real family without algebraic height control.
