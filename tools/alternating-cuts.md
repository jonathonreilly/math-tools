---
name: Excluding connections in alternating reflection partitions
does: Count return intervals by assigning each boundary a unique first cut and ruling out unused cuts by signed support.
use_when: An interval exchange alternates two families of reflections whose formal centers overlap in one coordinate.
kind: counting
field: Polygonal billiards
status: proved
checked: CHECKED by Codex (separating low and high coefficients for even and odd chains).
source: https://hexagonmath.org/2612.07487v1 §4.1–4.4, staying system, cut count, no-chain lemma and count theorem
found: 2026-12-27
---

## Statement

PROVED in the panel setting. CHECKED abstract version. Take rationally independent reals $u_0,\ldots,u_m$, $1\le j<m$, with $u_m<u_0<\cdots<u_j$ and $u_m<u_{m-1}<\cdots<u_j$, $u_{m-1}\ge u_0$. Use two copies O,E of $(u_m,u_j)$. From O reflect each interval with endpoints $u_J,u_{J-1}$, $j<J\le m$, to the other copy. From E do likewise on $(u_{K-1},u_K)$ for $1\le K\le j$, and transfer $(u_m,u_0)$ unchanged to O. Ignore cut points. The first return to $I=(u_m,u_0)$ in O has exactly $m$ open itinerary intervals. Their orbit pieces cover both copies except finitely many points.

## Why it works

PROVED. Measure recurrence and injectivity suffice for the upper bound. Remove from $I$ each interior cut's first backward entry, if any. Each component moves intact until return, which occurs by recurrence. Two boundaries cannot hit the same first cut because the later path would already have returned.

CHECKED. Put $v_i=u_{i-1}+u_i$. An O-to-O pair shifts by $v_K-v_J$, adding at least one unit on indices below $j$ and subtracting at least one above $j$. The reverse stage reverses the signs. Hence no nonreturn periodic orbit, and no even path from a partition endpoint to a same-stage interior cut. For an odd O-to-E path ending at $u_s$, $s<j$, the sum of high $v_J$ would have to equal the starting endpoint plus $u_s$ plus low $v_K$ terms. Compare the coefficient of $u_s$. The reverse case uses $s>j$.

Any missed open components have a finite invariant boundary away from discontinuities. Following a boundary in both directions gives a repetition or a forbidden connection. Thus only finitely many points are missed. Each interior cut tracked backwards must then hit $I$, since otherwise it repeats or connects. There are $m-1$ such cuts.

## Limits

The source specializes to $u_n=1+2\sum_{k=1}^n\cos(2k\alpha)$, independent when $\cos(2\alpha)$ is not algebraic of degree at most $m$ by triangularity. The one-window case is elementary. No uniform return-time bound. I did not check the full unfolding or higher pairs.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no use seen. Blocking is many-to-one, while tracing a cut back to a single launch requires invertibility.
