---
name: Locking a chain of approximate phases by a divisibility buffer
does: Predict when a lifted phase acquires a nonzero quarter turn and bound how long repeated delays can last.
use_when: Consecutive modular approximations have increasing precision and controlled real heights.
kind: multiscale
field: Arithmetic dynamics
status: proved
checked: CHECKED by Codex by eliminating the common power and separating the two parity cases
source: https://doi.org/10.5281/zenodo.25649796 §3 Lemmas 6–7 pp. 7–9
found: 2026-12-26
---

## Statement

PROVED, deterministic core. Fix \(R,m\ge1\), integers \(0\le D_s\le R,\ D_0=0\), and \(A_s\) satisfying \(3^{R-D_s}A_s\equiv1\bmod 2^{m+2s}\). Set \(\gamma_s=A_s/2^{m+2s}\). For odd q and integer p let \(B=qA_0-p2^m,\ E=3^RB-q\ne0,\ v=v_2(E)\). Up to but excluding \(s_*=\lfloor(v-m)/2\rfloor+1\),
\[
 q\gamma_s\equiv(3^{D_s}/4^s)(q\gamma_0-p)\pmod1.
\]
At \(s_*\) add a nonzero multiple of \(1/4\) modulo one, provided the sequence reaches that index.

For successive approximations indexed j with \(R_j\ge R_{j+1}\) and \(E_j=3^{R_j}B_j-q_j\ne0\), assume odd \(q_j\), \(2^{h_j}\mid E_j\), \(h_j\) nondecreasing. If
\[
 |q_j B_{j+1}|+3^{R_j-R_{j+1}}|q_{j+1}B_j|<2^{h_j},
\]
then \(v_2(E_j)=v_2(E_{j+1})\). If this holds along r transitions with \(h_{j+r}\ge 2^r h_j>0\) and \(v_2(E_j)\le H\), then \(r\le\log_2(H/h_j)\).

## Why it works

CHECKED. Multiplying \(qA_s-3^{D_s}B\) by the odd unit \(3^{R-D_s}\) gives \(-E\) modulo \(2^{m+2s}\). At the first failure the precision exceeds v by one or two bits. Thus the time is predictable from starting data even when the future increments are random. For neighbors subtract \(q_{j+1}E_j\) from \(q_j E_{j+1}\). After stripping an odd power the cross-difference is divisible by \(2^{h_j}\) and strictly smaller in absolute value. It vanishes, so the two errors differ by an odd rational factor.

## Limits

Equality at the height cutoff does not suffice. CITED Bugeaud–Laurent for the independent-power valuation cap in the paper. Neither this input nor the full probabilistic assembly is checked here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. There is no exact divisibility of pressure differences across scales.
- Collatz conjecture (2026-12-26) — PROVED local use in the paper. ARGUED, open for all orbits. A cap on resonant stretches need not eliminate every exceptional initial point.
