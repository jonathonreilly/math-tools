---
name: Ghost wiring of a circuit made of several clusters
does: Turns single-scale planar cluster geometry into exponential mixing under an external field.
use_when: A field couples to cluster volume and an annulus can separate interior and exterior.
kind: decay-and-gaps
field: Planar random-cluster models
status: proved
checked: CHECKED the scale, event quantifiers and separation mechanism in the lattice result. No independent check of the continuum inputs.
source: https://hexagonmath.org/pdf/2612.06876v1 Yan Ru Pei, Theorem 1(i)–(ii), Propositions 9–10 and 12.
found: 2026-12-24
---

## Statement

**PROVED.** For the nearest-neighbor square-lattice Potts model with $`q=2,3`$, critical coupling and $`0<H\le1`$ adding $`H`$ per site of color one to the log weight, put $`L=\min\{r\ge1:Hr^2\pi(r)\ge1\}`$. Here $`\pi(r)`$ is the zero-field critical FK probability of connection from zero to max-distance $`r`$. Free and color-one boundaries have the same infinite-volume limit. Events on the radius-$`m`$ square and outside the radius-$`(m+d)`$ square have absolute covariance at most $`C(1+m/L)e^{-cd/L}`$ for nonnegative integers $`m,d`$, with constants depending only on $`q`$.

## Why it works

**PROVED.** On a sufficiently large multiple of the field scale find a circuit of vertices carried by a bounded number of large clusters. Consecutive vertices need not be connected by an open edge. Wiring each participating cluster to the field ghost pins every circuit color. Pack separated failed neighborhoods along a crossing, sum the Peierls bound and use monotonicity to bound boundary influence.

## Limits

**ARGUED.** The field, planar separation, positive order and a scale-dependent cluster-volume input all matter. The lattice covariance estimate can be used without accepting a proposed continuum scaling field.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Look for an analogous pinned separating set in a positive auxiliary representation. A loop in four dimensions can be bypassed. The literal transfer fails, and a random separating hypersurface remains open.
