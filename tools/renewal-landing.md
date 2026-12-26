---
name: Adaptive landing in a renewal window
does: Promote a wide interval of renewal lower bounds to each target with subpower loss.
use_when: A block advances a random positive distance with logarithmic probability and exact landing is too expensive.
kind: multiscale
field: Renewal theory
status: proved
checked: Codex checked the stopping rule, the logarithmic threshold and the difference-to-interval estimate. The calibrated geometric input is cited.
source: 237.10 exact lengths from a logarithmic window https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Renewal-and-changes-of-law-for-critical-honeycomb-walks-September-26-2026/build/sections/calibrated.tex#L129-L251 · 237.06 bridge window https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-amplitudes-and-logarithmic-bridge-length-windows-on-the-honeycomb-lattice-September-26-2026/build/sections/11.tex#L400-L422
found: 2026-12-22
---

## Statement

**PROVED** (stopping step). On the unit lattice after any required rescaling let \(S_k\) be sums of iid positive integer increments and \(u_j=\Pr(\exists k\ge0:S_k=j)\), \(S_0=0\). For all large \(n\) suppose an integer interval \([m,m+w]\subset[0,n/2]\) has \(w\ge c n(\log n)^{-P}\) and \(u_j\ge h_n>0\) throughout. For every sufficiently large remaining gap \(r\), suppose some deterministic count \(k(r)\) satisfies
\[
 \Pr\{r(\log r)^{-b}\le S_{k(r)}\le r/2\}\ge(\log r)^{-C},
 \qquad 0<b<1 .
\]
Then \(u_n\ge h_n\exp[-C'(\log n)^b(1+\log\log n)^2]=h_n n^{-o(1)}\).

## Why it works

**CHECKED** Aim for \(n-m\). While the gap exceeds \(w\), reveal exactly \(k(r)\) new increments. Successful stages avoid overshoot and multiply the gap by at most \(1-(\log n)^{-b}\). At most \(O((\log n)^b(1+\log\log n))\) successes suffice. The block ends are stopping times. Multiply conditional success lower bounds, declaring later stages successful after arrival. The remaining target lies in the original good interval. Use fresh increments once more.

**PROVED** One way to produce the interval is to sum the mass functions for \(c_0n^\alpha\le k\le2c_0n^\alpha\), \(0<\alpha<1\). If their total below \(n/3\) is \(\gtrsim n^\alpha\) and neighboring differences of the sum are \(O(n^{\alpha-2}\log^P n)\), averaging then telescoping gives \(h_n\asymp n^{\alpha-1}\) on the required interval. Fourier inversion of a difference gains a factor of frequency. **CITED** The window of 237.06 has lower-to-upper length ratio of order \((\log h)^{-5/8}\), allowing \(5/8<b<1\) after truncating the number of pieces by the height tail.

## Limits

At \(b=1\) this calculation loses more than a fixed power. The fresh block can depend on the gap but cannot be chosen by inspecting unrevealed increments. The denominator result gives no ratio limit by itself.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. It selects a remaining integer length after observing random increments. It cannot select a physical side after seeing the cutoff and keep the required quantifiers.
