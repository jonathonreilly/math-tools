---
name: Relative mixing from coupling on annuli
does: Upgrade coalescence to multiplicative accuracy for arbitrarily rare positive tests.
use_when: Annular couplings work with fixed probability but total variation dwarfs the observable.
kind: decay-and-gaps
field: Critical random-cluster models
status: proved
checked: CHECKED by Codex — conditioned on paired histories and checked the cancellation of local factors.
source: https://hexagonmath.org/2612.05713v1 — appendix on arm-conditioned mixing and the disc-to-point replacement lemma
found: 2026-12-22
---

## Statement

PROVED (coupling argument in abstract form). Two exterior explorations admit a coupling through $k$ stages with correct conditional transitions given the joint past. Until coalescence the conditional chance to coalesce at each stage is at least $p>0$. On success the residual inner laws coincide. For every terminal history the two residual laws lie between $aQ$ and $bQ$ as measures for one probability $Q$, $0<a\le b$. For any nonnegative inner $X$ with $QX<\infty$,
$$|E_1 X-E_2 X|\le (b/a-1)(1-p)^k E_2 X.$$
The paper applies this to critical square-lattice FK, $1\le q<4$, conditioned on a common nonempty inner set connecting to a remote target of positive connection probability. A logarithmic number of annuli gives a power of the radius ratio.

## Why it works

CHECKED. Failure has probability at most $(1-p)^k$ by successive conditioning. Conditional expectations then differ by at most $(b-a)QX$. Divide using $E_2X\ge aQX$. One must defer the final inner draw. In FK the common part of the annulus laws on an enclosing open circuit wires its interior identically. For a configuration of separated marked discs, condition on the exterior target and use the same local arm multiplier to replace a disc by a point in the numerator and in a reference arm probability. Their quotient loses only the two relative errors.

## Limits

The common lower comparison must survive arm conditioning. Unconditional ratio mixing and crossing estimates are CITED. I did not check the continuum loop matching or the gasket exponent. Signed tests require a control on cancellation.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open. Try matching coarse boundary laws on gauge orbits before probing rare flux sectors. Check whether the terminal density ratio stays bounded at fixed physical buffer as the lattice refines. A product of local comparisons growing with slice area defeats this approach.
