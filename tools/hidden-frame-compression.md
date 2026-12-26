---
name: Compression using an unrevealed orthogonal frame
does: Reduces a positive covariance error to its trace density and a small multiple of its norm.
use_when: A coarse spectral plateau conceals the finer basis even after conditioning on a field.
kind: multiscale
field: Probability and matrix analysis
status: proved
checked: Codex checked the Schur complement, net estimate and dimension versus gain by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-mixing-in-the-Sherrington-Kirkpatrick-model-September-25-2026/paper.pdf §16, compression under the fresh refinement · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Functional-universality-of-critical-SK-autocorrelations-October-5-2026/critical-sk-autocorrelations.pdf §4, (19)–(22)
found: 2026-12-22
---

## Statement

**PROVED** for spectral caps, sharpened in row 02. **CHECKED** a sufficient matrix formulation. In dimension $k\ge3$ let $D=D^T$ have $\|D\|\le M$ and $e^TDe=-a\le-\varepsilon<0$ for a unit vector $e$. With transverse block $A$ on $e^\perp$ and $z=P_{e^\perp}De$, extend $E=(A+zz^T/a)_+$ by zero on $e$, taking the spectral positive part. Then
\[
 D\preceq E,\quad \|E\|\le(1+M^2/\varepsilon^2)\|D_+\|,\quad
 \operatorname{tr}E\le\sqrt{k}\|D\|_F+M^2/\varepsilon .
\]
Conditionally fix $D,e$ and an isometry $V:\mathbb R^l\to\mathbb R^k$, $1\le l\le k$, and let $O$ be Haar on the subgroup fixing $e$. With universal $C,c>0$ and $t\ge1$, except with probability at most $Ce^{-ct}$,
\[
 \|V^TO^TEOV\|\le C(\operatorname{tr}E+(l+t)\|E\|)/k.
\]

## Why it works

**CHECKED.** Maximize the quadratic form over the radial coordinate, whose maximizing magnitude on a unit transverse vector is at most $M/a$. Use the variational trace of the positive part. For a fixed unit input the transverse image is a uniform direction times a length at most one. Express it as a normalized Gaussian. The denominator is at least $(k-1)/2$ except with exponentially small probability. Diagonalizing $E$ and applying the Gaussian square moment generating function at $1/(4\|E\|)$ bounds the numerator by $C(\operatorname{tr}E+u\|E\|)$ with tail $e^{-u}$. A quarter-net of at most $9^l$ points costs $u=O(l+t)$. If $l+t$ is a large enough fraction of $k$, the deterministic norm bound suffices.

**PROVED** application. For a child cap with rank fraction of order $x^3$, choose $t$ comparable to $l$. Inverse-curvature transport costs order $x^{-2}$, leaving order $x$ multiplying the old norm. An integrated Frobenius estimate pays for the trace term. The second paper averages over neighboring parent scales before iterating.

## Limits

Define the error from revealed data before imposing a global good event. Selecting the child to contain a top error vector destroys the gain. I did not check the integrated score-to-Frobenius estimate or all field exceptional sets.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · failed for independent gauge rotations alone.** Local color frames rotate within each site. They need not scramble the subspace of invariant functions at all. Test compression on a single invariant rank-one projector retained at both scales. A unit eigenvalue there rules out a rank-fraction estimate from symmetry alone.
- **ARGUED · Edge universality (2026-12-22) · untested outside GOE.** Seek a conditional quadratic-form tail for a partially revealed eigenbasis of a non-Gaussian Wigner matrix. A marginal eigenvector law cannot pay the net cost.
