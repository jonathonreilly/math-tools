---
name: Separate cluster flips and separate circuits for a product spin
does: Bound an odd product observable by simultaneous connections and glue those connections one sheet at a time.
use_when: Two coupled bond fields carry independent cluster signs after conditioning.
kind: comparison
field: Ashkin–Teller model
status: proved
checked: Codex checked the two involutions, association threshold and gluing event
source: https://hexagonmath.org/2612.08034v1 §5 Two sheets and gluing, especially the flip lemma and proof of gluing
found: 2026-12-26
---

## Statement

**PROVED** On a finite graph with optional wired boundary \(W\), take two bond sets \(\nu,\nu'\) of joint weight
\(2^{k(\nu)+k(\nu')}\prod_e a_{\nu_e,\nu'_e}\), where \(k\) counts components with wiring. Let \(1\le c\le2,\ a_{00}=c-1,\ a_{01}=a_{10}=2-c,\ a_{11}=2(c-1)\), with positive partition sum. In each sheet independently give every nonboundary cluster an independent fair sign and the boundary cluster sign \(+\). Call the spins \(\tau,\tau'\) and \(P=\tau\tau'\). Let disjoint \(A,B\) satisfy \(A\cap W=\emptyset\). For functions \(F,G\) of \(P\) on \(A,B\) respectively with modulus at most one, \(F\) odd under simultaneous reversal on \(A\),
\[
 |E(FG)|\le P_{\rm law}(A\leftrightarrow B\cup W\text{ in each sheet}).
\]
Additional internal marks are allowed if their joint conditional law on the two regions is invariant under each flip below. For \(c\ge\sqrt2\) the joint bonds are positively associated. In a planar annulus, if the inner and outer paths in each sheet both cross the annulus, the probability of gluing is at least the product of the probabilities of the two double path events and of a surrounding circuit in each sheet, for increasing path events.

## Why it works

**CHECKED** On failure in the first sheet, reverse all its clusters meeting \(A\). This preserves the bonds and the spins on \(B\), and changes the sign of \(F\). On first success and second failure flip the second sheet. The two canceled events are disjoint. For gluing, the one-edge determinant is \(2(c-1)^2-(2-c)^2=c^2-2\). Together with the **CITED** cluster FKG condition this gives the product bound. Each circuit need only meet the two paths of its own sheet.

## Limits

The flips work below the association threshold, but the product lower bound need not. The two paths need not use the same vertices. The exponent calculation also needs circuit and Gaussian-limit inputs which I did not verify.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). A center flip is invisible to a center-even plaquette. Applying this directly to energy correlations fails the oddness test and cannot see neutral excitations.
- **ARGUED** Ashkin–Teller exponents outside the positively associated regime. A gluing replacement must survive the negative determinant.
