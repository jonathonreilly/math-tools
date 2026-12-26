---
name: Sign changes as random Hurwitz coefficients
does: Samples a uniform stable slice by independent one-dimensional draws and gives its coefficients as a conditional law.
use_when: A high power of the coefficient norm weights a stability volume.
kind: construction
field: Random polynomials
status: proved
checked: Codex — checked the triangular Jacobian and sign recursion
source: https://hexagonmath.org/2612.08333v1 §2 half-plane recursion and §5 random walk
found: 2026-12-26
---

## Statement

PROVED. On real polynomials \(P\) of exact degree \(n\ge1\), all zeros of negative real part and \(P(1)=1\), take uniform volume in the coefficients of degrees \(0,\dots,n-1\). Draw independent \(T_j\in(-1,1)\), \(1\le j\le n\), with densities proportional to
\((1+t)^{\lfloor j/2\rfloor}(1-t)^{\lfloor(j-1)/2\rfloor}\).
Given these, take independent signs \(S_j\) of means \(T_j\), with \(S_0=1\). Let \(K\) count adjacent sign changes. Then the polynomial with coefficients \(\Pr(K=i\mid T)\) has this uniform law. Its squared coefficient norm is the conditional collision probability of two independent counts.

## Why it works

PROVED. At step \(j\) form \(F=(1+x)P_{j-1}/2,\ P_j=F(x)+T_j F(-x)\), starting at one. On the closed right half-plane \(|F(-x)|\le |F(x)|\) by pairing reflected roots, strict inside. Thus stability survives. Invert with \(t=P_j(-1)\), \(F=(P_j(x)-tP_j(-x))/(1-t^2)\), then divide out the root at \(-1\).

CHECKED. Coefficient \(i\) is the sum of the two predecessor coefficients at \(i,i-1\) times \((1+(-1)^it)/2\). This is precisely the transition since the last sign equals the parity sign of the count. Replacing output \(j-1\) by the sum of its parity class gives derivative of modulus \(1/2\). Remaining diagonals give the displayed weight times \(2^{-j}\) for the full determinant.

## Limits

Uniform slicing differs from Gaussian direction sampling by a density proportional to \(\|P\|^{-n-1}\). I did not check uniform integrability in the final asymptotic.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Nonnegative transfer eigenvalues do not imply a Hurwitz polynomial with these normalized coefficients. Test real stability before attempting the sign representation.
