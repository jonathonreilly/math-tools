---
name: Bounding a circle orbit through neutral runs
does: Certify finitely many circle supports for inversion and lattice subtraction even without one-step contraction.
use_when: Almost neutral digits are real and the trajectory stays in a strip away from real unit points.
kind: multiscale
field: Complex continued fractions
status: proved
checked: Reader checked the denominator product, block recurrence and integrality. No full coding or pressure audit.
source: https://arxiv.org/pdf/2612.40070v1 §2.1, Lemma 2.1 and Proposition 2.2(ii), pp. 6–10
found: 2026-12-26
---

## Statement

PROVED in a version allowing word reduction. CHECKED sufficient case. Let O be an imaginary quadratic integer ring. Start with \(A|z|^2+2\Re(bz)+C=0\), A,C integers, b∈O and \(D=|b|^2-AC>0\). Transport by \(g_a(z)=1/z-a,\ a\in O\), along any finite orbit on the initial support with all orbit points in \(|z|\le1, |\Re z|\le b_0<\rho<1\), and no division by zero. Require a real digit whenever both endpoints of a step have modulus >ρ. Then only finitely many image supports occur. Write \(\eta=\sqrt{\rho^2-b_0^2}, B=2\sqrt D(1+1/\eta)\). Every leading coefficient has modulus at most
\[
 \max\{|A|,(\rho^2 B+2\rho\sqrt D)/(1-\rho^2)\}+B.
\]

## Why it works

CHECKED. Substitute \(z=1/(w+a)\) and clear \(|w+a|^2\). The triple becomes \((C,\bar b+C\bar a,A+2\Re(b\bar a)+C|a|^2)\) with D unchanged. On the circle \(|Az+\bar b|=\sqrt D\), so \(|C|\le |A||z|^2+2|z|\sqrt D\). A real-digit run with both endpoints high at every step has determinant ±1 matrix with bottom row (s,t). Its denominator modulus is the product of incoming moduli, hence ≤1, while \(|sz+t|\ge |s|\eta\). Expanding the inverse substitution bounds the new leading coefficient by \(|A||sz+t|^2+2\sqrt D|s||sz+t|\). This charges the entire run at most \(2\sqrt D/\eta\), and its exit at most \(2\sqrt D\) more. A low incoming step resets the stated bound by the one-step inequality. Bound C by the same point identity, then b by D and use discreteness.

## Limits

Needs a common surviving orbit. Intersecting the window independently at each prefix need not give one. Finiteness of supports alone does not make arbitrary endpoints finite.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A long near-neutral renormalization trajectory would need a fixed invariant and an entire product estimate of this strength.
