---
name: Alternating conditional expectations and the active angle
does: Bounds the decay of a filtered average of two projections using only the angles seen by a selected observable.
use_when: Alternating redraws have finite propagation but most slow directions may be invisible to a measurement.
kind: decay-and-gaps
field: Operator theory
status: conditional
checked: CHECKED the polynomial and the spectral endpoints by a two-dimensional calculation. The gauge angle is open.
source: https://github.com/arivero/ym-gap/blob/76f14297cc0a089842701e1cfdf0850ea1cd31e2/notes/redraw-angle.md §§1–4.
found: 2026-12-24
---

## Statement

**CITED / CHECKED.** Let $`P,Q`$ be orthogonal projections, $`S=(P+Q)/2`$ and $`Qv=v`$. If the spectral measure of $`QPQ`$ in $`v`$ is supported in $`[0,c^2]`$, $`0<c<1`$, then for $`n\ge1`$, $`p_n(x)=xT_{n-1}((2x-1)/c)/T_{n-1}(1/c)`$ satisfies $`p_n(1)=1`$, $`\sup_{[0,1]}|p_n|\le1`$ and $`\|p_n(S)v\|\le\|v\|/\cosh((n-1)\operatorname{arcosh}(1/c))`$. Here $`T_j`$ denotes a Chebyshev polynomial of the first kind.

## Why it works

**CHECKED.** On a plane with range cosine $`z`$, the eigenvalues of $`S`$ are $`(1\pm z)/2`$. Equivalently $`(2S-1)^2`$ restricts to $`QPQ`$ on the range of $`Q`$. Thus the polynomial sees only the interval with $`|2x-1|\le c`$. A correlation $`\langle w,v\rangle`$ inherits the bound times $`\|w\|`$ if inserting any word of length at most $`n`$ leaves it unchanged by separation.

## Limits

**ARGUED.** An arbitrarily small component at cosine one ruins the hypothesis. Finitely many sweeps do not bound the top of the support. The word identity and spatial localization must be proved for the actual readings.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Use two interlaced families of time bands. A common centered component of either reading survives the filter and kills the estimate. The stress angle and extension to a dense set are open.
