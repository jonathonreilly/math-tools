---
name: Freeness from representative counts and paired colors
does: Excludes quotient stabilizers by summing sheet indices and pairing the colors of a local gluing word.
use_when: A group moves chamber labels freely before gluing but a face can have several representatives.
kind: construction
field: Hyperbolic geometry
status: proved
checked: CHECKED by Codex by summing indices modulo the sheet number and pairing a unique subset with its translate.
source: https://hexagonmath.org/2612.07635v1 §§3–4, especially Proposition 4.2, p. 11
found: 2026-12-28
---

## Statement

**PROVED** in the chamber construction. The following is the algebra it uses. A point has \(2^k\) representatives, each with cyclic index \(j\bmod 5m\), \(m\ge1\). A candidate stabilizer \(S_gU^r\) adds \(mr\) to every index, \(r\bmod5\). For the remaining \(S_g\), take colors in an \(\mathbb F_2\)-space \(E\). At a fixed point its incident color set \(J\) is stable under addition of \(g\). From one representative \(d\), all representatives are uniquely \(R_A d\) for \(A\subseteq J\), products of commuting involutions \(R_z\). Assume \(S_g^2=1,\ S_gR_z=R_{z+g}S_g\), and on labels \((a,x)\in\mathbb F_2\times E\), \(R_z\) adds \(z\) to \(x\), while \(S_g\) adds \((T+aI)g\) to \(x\) with \(T,T+I\) invertible. Then only \(r=0,g=0\) can stabilize the point.

## Why it works

**CHECKED.** The sum of all indices must be unchanged. Thus \(5\mid 2^k r\), killing the rotation. Write \(S_gd=R_A d\). Applying \(S_g\) again and cancelling the commuting involutions yields \(R_{A+g}d=R_A d\), hence \(A+g=A\). For \(g\ne0\), every pair in \(A\) sums to \(g\). Therefore \((T+aI)g\) equals 0 or \(g\), contradicting one of the two invertibilities.

## Limits

**ARGUED.** The local subset representation must be unique, even at deep faces. The odd-order part only needs coprimality to the representative count. Odd \(m\) enters the paper's distinct cusp-connectivity step, where four crossings shift the sheet by four. The metric and all gluing tables were not checked here.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use. Gauge configurations have genuine stabilizers. For prescribed-cusp hyperbolic manifold constructions the first check is the largest face stabilizer, before computing the cusp orbits.
