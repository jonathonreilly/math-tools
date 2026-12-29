---
name: Phase rigidity from one critical zero
does: Classify modulus uniqueness in a Fourier range by an Abel limit and changes of at most four coefficients.
use_when: An analysis map is division by a multiplier with one simple zero in two real dimensions.
kind: rigidity
field: Time–frequency analysis
status: proved
checked: Codex checked the critical scaling, monotone convergence and both finite changes.
source: https://hexagonmath.org/2612.07571v1 §§3–5, critical range through phase classification
found: 2026-12-28
---

## Statement

PROVED — On the unit two-torus let $d$ be distance to zero. Among $h$ with $h/d\in L^2$, a nonzero $h$ is determined up to a constant phase by $|\widehat h(k)|$ iff for some $j$,
$$|c_j|=\sum_{k\ne j}|c_k|,\qquad c_k=\widehat h(k).$$
Otherwise a competitor changes at most four entries. This applies to Gaussian Gabor magnitudes on any full lattice of covolume one in the time-frequency plane (modulation $e^{2\pi i\xi t}$) for $L^2(\mathbb R)$ signals.

## Why it works

CITED — Metaplectic covariance reduces the lattice to the integers with a chirped Gaussian. PROVED — The unitary Zak transform makes the coefficients Fourier coefficients of signal times conjugated window. The window's theta factor has one simple zero per cell by integrating its logarithmic derivative on opposite edges. Moving the zero to the origin only changes coefficient phases.

CHECKED — The heat kernel $K_t$ satisfies $\|dK_t\|_2=O(1)$ since $t^{-2}\int_0^\infty r^3e^{-r^2/(2t)}dr=O(1)$, with vanishing tails off zero. Split $h/d$ near and far to obtain $\sum e^{-4\pi^2t|k|^2}c_k\to0$. Any finite change summing to zero stays in range since its polynomial vanishes to first order or higher. Reflect two noncollinear entries across their sum. A third entry must exist and fixes phase. For collinear entries both signs occur. If one is a singleton, monotone convergence on the other sign gives the equality. Otherwise shorten the two positive and two negative pair resultants equally by less than twice the smallest length and realize by strict triangles. Conversely equality gives absolute convergence and forces equality of directions in the triangle inequality for every candidate.

## Limits

A zero Abel sum alone need not give membership. The finite-change property is separate. For $h=1$ the weighted integral diverges logarithmically, so dropping the weight loses the identity. I did not check the noncritical regimes or formal files.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use seen. A zero of a Zak multiplier and free phase changes of coefficients have no established counterpart in the positive transfer trace.
