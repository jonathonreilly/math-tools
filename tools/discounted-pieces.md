---
name: Irreducible tails from a discounted sequence of pieces
does: Recover joint reward and diameter bounds for one piece from fixed-height estimates on complete lists.
use_when: A concatenation has additive height and length but its width only dominates the width of each component.
kind: bound
field: Renewal theory
status: proved
checked: Codex checked the change of law and exponents for a general power range. The walk inputs are cited from 237.12.
source: 237.10 factorization and joint tails https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Renewal-and-changes-of-law-for-critical-honeycomb-walks-September-26-2026/build/sections/renewal.tex#L4-L116 · 237.12 finite walk estimates https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/introduction.tex#L12-L30
found: 2026-12-22
---

## Statement

**PROVED** at \(\beta=3/4,\ d=4/3\). **CHECKED** general form. Give a countable collection of pieces nonnegative weights \(p\), positive integer heights \(H\), nonnegative rewards \(L\), and sizes \(D\). All finite lists are allowed with product weights. Heights and rewards add. List size dominates all constituent sizes. Denote the total mass of lists of height \(h\) by \(B_h\) with \(B_0=1\), and let \(M_h\) be their reward integral. Suppose \(0<\beta<1,\ d>\beta\) and uniformly for all large heights
\[
 B_h\asymp h^{\beta-1},\quad M_h\lesssim h^{\beta+d-1},\quad
 B_h\{L\ge c h^d\}\gtrsim h^{\beta-1}.
\]
Assume finite smaller-height masses and moments, and \(B_h\{D>x\}\lesssim x^{\beta-1}\) for \(h,x\ge1\). Then \(\sum p=1\) and under this one-piece law
\[
 P(H>x)+P(D>x)\lesssim x^{-\beta},\quad
 E[L;H\le x]\lesssim x^{d-\beta},\quad P(L>n)\lesssim n^{-\beta/d},
 \quad 1-E e^{-uL}\asymp u^{\beta/d}
\]
for \(x,n\ge1\), small \(u>0\).

## Why it works

**CHECKED** Discount by \(e^{-sH}\). The full mass \(b(s)=(1-\sum p e^{-sH})^{-1}\asymp s^{-\beta}\) gives normalization and the height tail. For \(s=A/x\), large fixed \(A\), the fraction of lists exceeding size \(x\) is \(O(A^{\beta-1})\le1/2\) at large \(x\). The fraction containing a bad piece is exactly \(q/(q+1/b(s))\), \(q=E[e^{-sH};D>x]\), by deleting those pieces from the alphabet. Thus \(q\le1/b(s)\). Remove the discount on \(H\le x\) at cost \(e^A\), and pay the height tail elsewhere.

Mark a reward-bearing piece with height at most \(x\), retaining both outside lists with heights at most \(x\). This gives
\((\sum_{h\le x}B_h)^2 E[L;H\le x]\le\sum_{h\le3x}M_h\).
Split at \(x=n^{1/d}\) and integrate the resulting reward tail. Conversely set \(s=1/R,\ u=R^{-d}\). Discounting the reward as well loses a fixed fraction of \(b(s)\) from heights \([R,2R]\). That fraction equals \(w/(w+1/b(s))\) with \(w=E[e^{-sH}(1-e^{-uL})]\). It forces \(w\gtrsim R^{-\beta}\).

**CITED** The honeycomb input counts strict port bridges split at every once-crossed level. It gives truncated reward power \(7/12\) and length-deficit power \(9/16\).

## Limits

The diameter tail is not obtained from height alone. The lower deficit uses a positive mass of long lists, whereas an upper mean alone need not exclude rare extreme rewards. The argument needs exact free concatenation or a controlled substitute.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A transverse Wilson boundary carries an entire configuration. Integrating it independently on either side of a marked slab would change the weights. A scalar renewal identity is the first missing test.
