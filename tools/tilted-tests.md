---
name: Exponential weighting of overlapping local dual tests
does: Combine locally positive test vectors into one certificate despite adverse signs outside their good intervals.
use_when: The positive exponent loses quadratically with offset but the penalty for later centers can be chosen linear.
kind: computation-to-proof
field: Asymptotic linear programming bounds
status: proved
checked: CHECKED by Codex by deriving both uniform exponent margins and the endpoint cover
source: https://hexagonmath.org/2612.09478v1 §3 pp. 3–4, Propositions 3–4 and proof of Theorem 1
found: 2026-12-29
---

## Statement

PROVED as the assembly step. Fix \(0\le d<b<1,\ 0\le\beta<b,\ \rho,\sigma,C>0\). At each N a convex cone of tests gives triples of real functions E on the same grid in [0,1], closed under positive summation. For every fixed \(u\in[d,b]\) and \(0<s<\rho\) suppose for all large N one test satisfies componentwise
\[
 E\ge-e^{o(N)}\text{ everywhere},\quad E\ge-e^{-N\sigma}\ (x>u+\rho),\quad
 E_{1,2}\ge0\ (x\le u+\rho),\quad
 E\ge e^{-NC(x-u)^2-o(N)}\ (u+s\le x\le u+\rho).
\]
Suppose a far test has first two entries nonnegative everywhere, all entries at least \(-e^{o(N)}\), and all at least \(e^{-o(N)}\) for \(x\ge\beta\). Errors are uniform over the grid for fixed choices. For each \(\gamma>d\) there is eventually a combined test with first two entries nonnegative everywhere and all entries strictly positive for \(x\ge\gamma\).

## Why it works

Choose a small fixed a with \(2a<\min(\rho,\gamma-d),\ b+a<1,\ \epsilon=8Ca<\sigma\). Take centers including d,b at spacings at most a/2, \(s=a/4\), and weight by \(e^{-N\epsilon u}\), using b for the far test. For \(d+2a\le x\le b+a\) some center lies in \([x-2a,x-a]\). Its exponent per site is at least \(-\epsilon x+\epsilon a/2-o(1)\). Adverse local terms are exponentially small at rate \(\sigma\) or have \(u>x-a/4\), hence exponent at most \(-\epsilon x+\epsilon a/4+o(1)\). A negative far term requires \(x<\beta<b\). Beyond \(b+a\) only the negligible local tails can oppose the far test. Below \(d+2a\) the first two entries are safe.

## Limits

Only finitely many centers fixed before increasing N. Margins can be exponentially small, and shrinking the grid width with N requires new uniform estimates. I checked assembly, not construction of the source's local and far tests.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Open. For a linear dual certificate of pressure comparison try windows indexed by intensive plaquette energy, with coefficients fixed for both volumes. Kill it if the loss of a shifted positive window is linear with slope too large for the far-tail budget, or if the exponentially small margin must pay an absolute error. The needed Wilson tests are missing.
- Asymptotic bounds for quantum codes (2026-12-29) — applicable when the primal inequalities are linear and the local estimates hold with common exponents.
