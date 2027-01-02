---
name: Fourfold Jacobian test for weakly null kernels
does: Turn a nonaffinity condition on a slope ratio into operator-norm decay.
use_when: The kernel samples a weakly convergent function along a curved translation.
kind: decay-and-gaps
field: Harmonic analysis
status: proved
checked: Codex recomputed the determinant, the overlap argument and the uniform tail removal.
source: https://hexagonmath.org/2612.09441v1 §3 additive lemma and fourfold integral, lines 405–507
found: 2026-12-29
---

## Statement

**PROVED.** Use a circle of length L with Haar probability. In a lifted short interval of differences of length < L/10 take a real \(C^1\) function β with \(|\beta'|,|1-\beta'|\) bounded below by positive constants. Work in a compact coordinate patch with bounded derivatives. Let w be bounded and zero outside a measurable subset S of that interval. If
\[
 F=\log|\beta'/(1-\beta')|
\]
agrees with no affine function on a positive-measure subset of S, then \(f_j\rightharpoonup0\) in \(L^2\) implies the integral operators with kernels \(w(z-x) f_j(x+\beta(z-x))\) tend to zero in \(2\to2\) norm.

## Why it works

**CHECKED.** Bound the fourth power by the trace of \((KK^*)^2\). The four image coordinates have derivative rows with two entries \(1-\beta',\beta'\). The only two determinant terms cancel only if the F-values have equal diagonal sums. A positive-measure family of such parallelograms gives a small cube with error fraction below \(10^{-6}\). For all but a thousandth of shifts t there, a section gives the increment d(t) on all but a thousandth of the base interval. Subtract equations for t+s and t on overlapping translates. Each sufficiently small s has a unique increment on most points. Triple overlap makes it additive, continuity makes it linear and Fubini gives an affine subset.

Normalize the inputs. A tail above M has \(L^1\) norm at most 1/M, hence operator norm \(O(1/M)\) by both changes of variable and Schur. Use two Hilbert–Schmidt factors and one more bounded operator. Bounded inputs cost \(O(M^4\delta)\) on a discarded set of measure δ. On a compact regular remainder, finitely many inverse charts give an \(L^2\) density against the original weakly null fourfold tensor.

## Limits

No quantitative rate follows. Atoms of the slope distribution require separate analysis. I did not recheck the random-phase examples.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open as a diagnostic only. For a gauge-fixed slice kernel, compute the rank of the four-output map after quotienting the gauge directions. Persistent rank loss or Schur costs growing with the mesh defeat this approach. Decay for each weakly null sequence alone leaves low modes uncontrolled.
