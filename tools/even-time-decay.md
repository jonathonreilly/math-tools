---
name: Removing prefactors by even-time decay
does: Converts a common exponential rate on a total set into a transfer-norm bound even when the constants are unbounded.
use_when: A path expansion gives a volume or probe prefactor and can run for arbitrarily long times at each fixed volume.
kind: decay-and-gaps
field: Hilbert space methods in lattice gauge theory
status: proved
checked: CHECKED by hand in this scan using the spectral theorem as a second derivation. No verification package was run.
source: https://doi.org/10.5281/zenodo.25550816 §7, Lemma 9 and Thm. 10, pp. 8–9.
found: 2026-12-24
---

## Statement

**PROVED.** Let $`T`$ be bounded symmetric on a real Hilbert space, $`T\Omega=\Omega`$, $`\|\Omega\|=1`$, and fix $`r>0`$. For every $`v`$ in a set with dense linear span suppose $`|\langle v,T^{2j}v\rangle-\langle v,\Omega\rangle^2|\le C_v r^{2j}`$ for all sufficiently large integers $`j`$, with finite $`C_v`$ and onset depending on $`v`$. Then $`\|T-P_\Omega\|\le r`$.

## Why it works

**PROVED.** For $`S=T-P_\Omega`$ the left side equals $`\|S^jv\|^2`$ for $`j\ge1`$. Boundedness of $`M_v=\sup_{j\ge0}\|S^jv\|/r^j`$ extends to the span. Cauchy–Schwarz gives $`M_v^2\le\|v\|M_v`$ by doubling each time. Use $`j=1`$ and density. **CHECKED.** Any spectral mass on $`|S|\ge r+\epsilon`$ contradicts even a probe-dependent unbounded sequence of such estimates.

## Limits

**CHECKED.** Self-adjointness matters. A nonzero nilpotent shift on the vacuum complement kills all late powers and can have arbitrarily large norm. A fixed time horizon gives no such bound. Multiplicity can make the relative trace large at a fixed time even if the norm bound holds.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Useful for a dense set of reconstructed observables or a uniform finite-volume rate. A diagonal operator with arbitrarily many copies of the same excited eigenvalue defeats direct use on the one-fold partition ratio. The physical-scale rate remains open.
