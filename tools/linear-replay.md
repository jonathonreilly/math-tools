---
name: Linear circuits on occupied coordinates
does: Add the output of a linear circuit to a target while restoring every borrowed value.
use_when: An in-place factorization cannot count on clean auxiliary coordinates.
kind: construction
field: Linear circuits
status: proved
checked: CHECKED by Codex by block elimination and a compositional variant. Register identities checked in Lean, no verification of general circuit scheduling.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-power-saving-for-the-exact-discrete-Fourier-transform-September-25-2026/main.pdf §3, replay lemma. Also https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §3.
found: 2026-12-26
---

## Statement

PROVED · Let \(M:\mathbb C^e\to\mathbb C^a\) be computed by a linear acyclic circuit with \(g\) gates, depth \(H\), fan-in at most two and fan-out at most \(\delta\) including output uses. Outputs are reads of sources, gates or zero. On disjoint registers of sizes \(e,a,g\) one can implement
\[
 (x,y,z)\longmapsto(x,y+Mx,z)
\]
with at most \(8g+2a\) shears \(u_i\gets u_i+c u_j\), \(i\ne j\), in \(O((H+1)(\delta+1))\) layers of disjoint pairs. The initial \(z\) is arbitrary, even correlated with other registers.

## Why it works

PROVED · Topologically add each gate's input combination into its own coordinate. The sweep sends \(z\) to \(Uz+Tx\), \(U\) unit lower triangular. Read \(Fz_{\rm current}+Dx\) into \(y\), undo the sweep, then repeat with every source edge and direct source read suppressed and **subtract** the readout. Undo again. Four sweeps each cost at most \(2g\) shears. Within a depth level the bipartite multigraph of updates has maximum degree \(\max(2,\delta)\) or less. Greedy edge coloring needs at most twice this minus one, and within the level no destination is a predecessor. Treat the readout separately.

CHECKED · Block elimination leaves \(F(Uz+Tx)+Dx-FUz=(FT+D)x\), the clean computation. A useful variant for two maps \(f,g\) is to add \(f(x)\) to a live intermediate \(z\), add \(g(z)\) to \(y\), subtract \(f(x)\) from \(z\), then subtract \(g(z)\) from \(y\). Additivity of \(g\) suffices. This four-step identity is kernel checked as Replay.compose. For an invertible fast transform \(F\), \(z\gets z+Fu\) costs \(F^{-1}\) on \(z\), addition of \(u\), then \(F\). See [in-place convolution](toeplitz-space.md).

## Limits

The circuit theorem uses one extra coordinate per gate. Recursive use of the four-step variant doubles each constituent's cost per level and works best for a bounded number of factors. The target must not feed the computation. This is separate from finite-field polynomial interpolation with two occupied registers.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no gap estimate. Can save temporary memory for linear combinations of finite character coefficients. Discard this use if materializing the coefficient vector itself exceeds the memory budget.
