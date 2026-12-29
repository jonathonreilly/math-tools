---
name: Recovering charge branches from a transformed neutral trace
does: Recovers the exact sector sums measured by neutral modular data and exhibits an invisible difference when phases collide.
use_when: Translation acts diagonally and a second transformation mixes charges through a known Fourier row.
kind: algebraic
field: Vector-valued modular forms
status: proved
checked: CHECKED by Codex the projection, the small moduli and the invisible vector. The physical modular law is input and the string models were not reconstructed.
source: https://arxiv.org/pdf/2612.41418 §§2.3–2.4 (2.12)–(2.15), PDF pp. 15–17 and §9.4 (9.12), PDF p. 42
found: 2026-12-26
---

## Statement

PROVED given the transformation law (CITED in the physical application). Index functions \(P_\mu\) on the upper half-plane by \(\mu\bmod k,\ k\ge1\). Assume \(P_\mu=P_{-\mu}\),
\[
 P_\mu(\tau+1)=e^{2\pi i\delta_\mu}P_\mu(\tau),\qquad
 P_\mu(-1/\tau)=\frac{\epsilon(-i\tau)^w}{\sqrt k}
 \sum_\nu e^{-2\pi i\mu\nu/k}P_\nu(\tau),
\]
with known consistent weight factor, \(\epsilon\in\{1,-1\}\) and \(\delta_\mu=\mu^2/(2k)+\mu/2\bmod1\). Put \(F(\tau)=(-i\tau)^{-w}P_0(-1/\tau)\), \(L=k\) for odd \(k\), \(2k\) otherwise. Then
\[
 \sum_{\nu:\delta_\nu=\delta_\mu}P_\nu(\tau)
 =\frac{\epsilon\sqrt k}{L}\sum_{j=0}^{L-1}e^{-2\pi i j\delta_\mu}F(\tau+j).
\]
For \(k=1,2,3,5\) this determines every component. For \(k=12\) a conjugation-even difference is invisible to the neutral row and its modular translates.

## Why it works

CHECKED. The zero row is constant, so a finite geometric sum isolates each translation eigenvalue. For odd \(k\) the numerator \(\mu(\mu+k)\) is even. Modulus one has only one class. For the odd primes \(3,5\), equality of squares modulo \(k\) forces equality up to sign. For \(2\) the phases are \(0,3/4\). Divide by the orbit size, one or two.

For \(12\), the residues \(0,\ldots,6\) give \(24\delta=0,13,4,21,16,13,12\). The difference \(v=e_1+e_{11}-e_5-e_7\) has zero neutral entry. Its normalized Fourier transform has components
\((2\cos(\pi j/6)-2\cos(5\pi j/6))/\sqrt{12}=v_j\).
It is also a translation eigenvector, hence no word in the two matrices detects it at row zero. One further measurement separating 1 from 5 removes this linear ambiguity.

## Limits

A collision alone need not be invisible under longer words. The invariant line is the obstruction here. Existence of scalar functions carrying its multiplier is extra analytic input. Evaluating an unprojected character at zero chemical potential generally sums different branches with multiplicities.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED as a diagnostic for neutral-to-full inference. For proposed twists form the span of rows actually measured under allowed axis changes. A common invariant subspace annihilated by these rows kills linear recovery. Fourier duality for a single twist is insufficient to assert the modular transformation law for four-dimensional Wilson traces. No gap implication.
