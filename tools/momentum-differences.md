---
name: Momentum densities by finite differences
does: Turns a local Wilson observable into one with uniformly summable translation correlations before proving a mass gap.
use_when: A few bad frequencies can spoil a finite-volume estimate and transfer positivity holds in every direction.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: CHECKED by hand the summable envelope, the local numerator and the open-window argument in the scan.
source: https://doi.org/10.5281/zenodo.25556008 §3 Prop. 2 and (7), §4 Thm. 4. Scan §§1.1–1.2 and 3 for the extension.
found: 2026-12-24
---

## Statement

**PROVED.** On periodic Wilson lattices of dimension $`d\ge2`$, compact metrizable group, finite-dimensional unitary representation, nonnegative fixed coupling, all even periods at least four tending to infinity, let $`U_i`$ be unit translations. For every continuous cylinder $`g`$ take $`r=\lfloor d/2\rfloor+1`$, $`F=\prod_i(1-U_i)^r g`$. For all sufficiently large tori $`|\langle F,U_xF\rangle|\le C_g(1+\|x\|_\infty)^{-2r}`$ in circular distance. Thus each momentum projection has squared norm at most $`C'_g/V`$ for volume $`V`$.

## Why it works

**PROVED.** Transfer in the longest direction makes two differences give $`(1-z)^{2r}`$ against $`z^{\lfloor(n-w)/2\rfloor}`$ at large distance $`n`$, with a fixed support allowance $`w`$ and eigenvalue ratio $`0\le z\le1`$. Positivity bounds the remaining traces. **CHECKED.** For a uniformly bounded translation-invariant sum or average $`B`$ of class redraw losses with fixed continuous local action, the two Fourier series for $`\langle F,U_xF\rangle`$ and $`\langle F,BU_xF\rangle`$ converge uniformly along a weakly convergent sequence, by polarization with $`Bg`$. For independent disjoint blocks the second series even vanishes outside block overlap. Nonnegativity of the second density minus $`b`$ times the first throughout an open off-axis set for every $`g`$ gives $`B\ge b`$ there by density.

## Limits

**CHECKED.** The multiplier is zero on any coordinate hyperplane. The cylinder constant need not be uniform in support or coupling. Take the thermodynamic limit at fixed cutoff and fixed probe. One negative limiting value persists on a box and on every late grid in that box.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Try the polarized inequality for small loops at physical block size. A negative generalized eigenvalue with controlled truncation errors kills the proposed constant. Open for the Wilson law.
