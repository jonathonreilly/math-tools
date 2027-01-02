---
name: Transferring vanishing fluctuations by bounded rotations
does: Transfer a small vector norm between different representations using local effects and a fourth moment on just the receiving side.
use_when: One-sided contiguity is known for growing local regions but observable norms grow with volume.
kind: comparison
field: Quantum statistical mechanics
status: proved
checked: CHECKED by Codex · checked the division by time and the order of the thresholds
source: https://hexagonmath.org/2612.09602v1 · Plane-to-Cylinder Transfer on Movable Squares, one-sided second-moment transfer lemma
found: 2026-12-29
---

## Statement

PROVED. Use unit vectors \(\Omega_1,\Omega_2\) in two Hilbert spaces, bounded operators \(X,Y\) on the first and \(B,D\) on the second, with \(X,B,D\) self-adjoint. Put \(M_t(A)=(e^{itA}-I)/2\). For \(u,\epsilon,t>0\) suppose
\[
 \|Y\Omega_1\|,\ \|Y-X\|\le\sqrt u/t,\quad
 \|D-B\|\le\epsilon/4,\quad t\|D^2\Omega_2\|\le\epsilon/2,
\]
and \(\|M_t(X)\Omega_1\|^2\le u\) implies \(\|M_t(B)\Omega_2\|^2\le(\epsilon t/8)^2\). Then \(\|D\Omega_2\|\le\epsilon\).

## Why it works

CHECKED. The first two errors give \(\|M_t(X)\Omega_1\|\le\sqrt u\). Duhamel and the scalar Taylor bound give
\[
 \|D\Omega_2\|\le 2\|M_t(B)\Omega_2\|/t+\|D-B\|+t\|D^2\Omega_2\|.
\]
For local images under a unital star homomorphism, transfer only the effect \(M_t^*M_t\). Choose \(t\) from the full receiving fourth moment first, then \(u\) from one-sided contiguity. Failure of an eventual uniform \(u\) produces a subsequence of effects with vanishing input and nonvanishing output.

## Limits

No uniform operator bound on \(D\) across sizes is required. A vanishing input alone gives no receiving tail control. I did not verify the cylinder localization estimates or the postulated contiguity in a specific model.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · Worth testing on the S3 comparison of two cutoff families, for a common bounded local algebra and a field with a receiving fourth-moment bound. CHECKED · A [conditional patch test](wilson-patch-separation.md) blocks unrestricted contiguity if the relative coupling mismatch times the squared patch side is unbounded. ARGUED · Restrict to the rotations of the smoothed observables actually required. A sequence of these effects with vanishing input but positive limiting output kills the proposal. Open. The implication only transfers a zero limit.
