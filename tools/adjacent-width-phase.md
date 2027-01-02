---
name: Adjacent winding widths prevent phase resonance
does: Force a large connected correlation from two approximate phase laws sharing one expectation.
use_when: One translation width can have a phase arbitrarily close to one.
kind: rigidity
field: Many-body theory
status: proved
checked: CHECKED by Codex · subtracted the phase equations and checked the connected-error term
source: https://hexagonmath.org/2612.09602v1 · Quantitative two-width phase obstruction and Two-Width Winding Obstruction
found: 2026-12-29
---

## Statement

PROVED. In a complex inner-product space take unit vectors \(\Omega,x\), arbitrary \(y,w\) with equal overlaps \(\langle\Omega,y\rangle=\langle\Omega,w\rangle=\langle\Omega,x\rangle\), and \(|z|=1,\ |1-z|\ge\eta>0,\ m\) a nonnegative integer. Let \(e=\|y-z^m x\|,\ b=(e+\|w-z^{m+1}x\|)/\eta\). Then
\[
 |\langle\Omega,x\rangle|\le b,\quad
 \left||\langle x,y\rangle-\langle x,\Omega\rangle\langle\Omega,y\rangle|-1\right|\le e+b^2 .
\]

## Why it works

CHECKED. Subtract the two relations after taking the vacuum component. The phase difference has modulus \(|1-z|\) for every \(m\), including resonant \(m\). The second inequality follows by reverse triangle. The source builds a single correction near a band boundary so the very same \(x\) works for both widths.

## Limits

With different corrections one must also pay their mismatch. I did not verify the source’s construction of the common correction. No inference of a gap from the absence of such a phase.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Test a proposed uniform clustering statement in a twisted sector using adjacent slab widths. On neutral observables the central phase may be one, which kills the argument immediately. No direct untwisted estimate.
