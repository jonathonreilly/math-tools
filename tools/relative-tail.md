---
name: Relative tail comparison at a stopping prefix
does: Bounds a farther tail by a small multiple of a nearer one without paying an additive concentration error.
use_when: Many rare false alarms must be reduced simultaneously.
kind: concentration
field: Probability and quantum tomography
status: proved
checked: Codex derived the stopped-prefix inequality and constants
source: https://hexagonmath.org/2612.05862v1 Appendix H.1, proof of Lemma H.2 (44)
found: 2026-12-22
---

## Statement

PROVED in the alarm argument · CHECKED standalone form. Let \(Y=c+K^{-1}\sum_{i=1}^K X_i\) for independent real variables each in an interval of length at most 2. Let \(\Delta>0,\ 2/K\le\Delta/32,\ 0\le h\le\Delta/32\) and \(E Y<\Delta/2\). Then with \(\beta=e^{-K\Delta^2/32}\),
\[
 \Pr(Y>\Delta-h)\le\frac{\beta}{1-\beta}\Pr(Y>h).
\]

## Why it works

CHECKED · Reveal summands until the conditional mean first reaches \(\Delta/2\). Overshoot is at most \(2/K\). At any such prefix both thresholds are at least \(\Delta/4\) from the conditional mean on opposite sides. Hoeffding on the remaining variables gives conditional near probability at least \(1-\beta\), far probability at most \(\beta\). Every far outcome must cross. Eliminate the crossing probability. This retains a multiplier even when crossing itself is rare.

## Limits

A large initial mean or a single large jump can invalidate the comparison. A dependent version needs the same overshoot and conditional tails after every admissible prefix. I did not check the full quantum alarm algorithm.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. Reveal coarse gauge-invariant blocks and compare nested large-field thresholds. First bound a single conditional-mean jump and the post-crossing tails uniformly in mesh and remaining boundary data. A macroscopic jump or a required margin shrinking faster than \(K^{-1/2}\) defeats this version. The comparison alone is group blind.
