---
name: Delayed XOR reads for two-input gate elimination
does: Makes two gates constant without paying to compute the substitution and forces five gate deletions.
use_when: Complementary input pairs have the same residual function and ordinary restrictions save too few gates.
kind: bound
field: Boolean circuit complexity
status: proved
checked: Codex — checked the delay potential, substitution and sole shared reader case
source: https://hexagonmath.org/2612.08315v1 §4, three-or-five deletion lemma, §7 induction
found: 2026-12-26
---

## Statement

PROVED. Let \(C(n,r)\) be the minimum number of arbitrary two-input Boolean gates in an acyclic circuit testing whether Hamming weight is \(r\bmod4\). Constants, fan-out and wire negations are free. For at least five inputs, let \(A=\min_{b\in\{0,1\}}C(n-1,r-b)\) and \(B=C(n-2,r-1)\). Then
\[
 C(n,r)\ge\min\{A+3,B+5\}.
\]
With the paper’s construction and small cases this yields
\(\lfloor5n/2\rfloor-3-1_{\{n\equiv2r\bmod4\}}\).

## Why it works

PROVED. Three readers of an input suffice. With two including an AND up to negations, block that gate and propagate its constant. Otherwise repeated inputs feed only XORs. Two inputs read only at the first gate would allow only two residual functions, whereas weights zero, one, two leave three. Thus start with \(Q=x\oplus y\). Minimize the sum of remaining gate counts after each later read of \(x,y\) among minimum circuits starting this way.

CHECKED. The first such read is \(T=x\oplus w\), with \(w\) depending only on \(Q,z\) for other inputs \(z\). A sole XOR reader \(T\oplus v\) permits reassociation to delay the read of \(x\), decreasing the sum by at least one. Identical operands simplify, \(v=y\) gives \(Q\oplus w\), and \(v=x\) gives three reads. Thus a sole reader can be blocked. Set \(Q=1,T=\tau\) using \(x=w(1,z)\oplus\tau,\ y=\neg x\). The only possible later read of \(y\) reuses the existing wire up to negation.

Three distinct readers give five deletions. With two, at least one becomes constant and forces a further deletion. A sole common AND reader is impossible. Then \(w\) ignores the pair. Fix \(z\) with residual value one. The target is XOR on the pair, yet the unique exceptional entry of that reader leaves one row in \(y\) insensitive to \(x\).

## Limits

The recurrence does not determine the small cases. I did not replay the CITED Lean development or verify every base circuit.

## Tried on

- Explicit superlinear circuit lower bounds (2026-12-26) — ARGUED. Try a potential that forces more delayed reads per deleted variable. A constant deletion ratio alone remains linear.
- Yang–Mills (2026-12-26) — ARGUED. No direct use. Replacing a summed link by one adaptive value need not preserve the integral.
