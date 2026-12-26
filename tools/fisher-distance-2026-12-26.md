---
name: Hyperbolic distance past partition zeros
does: Converts the distance through a punctured coupling disk into a finite-size free-energy error.
use_when: Locality makes many Taylor coefficients cancel across periodic sizes.
kind: multiscale
field: Statistical mechanics and complex analysis
status: proved
checked: Codex checked the disk coefficient argument and the reverse test by hand. No proof replay.
source: https://hexagonmath.org/2612.08259v1 Theorem 1, pp. 1–3. Wilson antecedent https://doi.org/10.20944/preprints202611.1282.v4 Theorem 39
found: 2026-12-26
---

## Statement

**PROVED.** Put independent spins with common law on $(\mathbb Z/n)^d$. Take a finite list of bounded real interaction functions of spins on finite subsets of $\mathbb Z^d$, each with coordinate diameters at most $r\ge1$. Sum their translates once per site to get $H_n$, with $A$ the sum of their sup norms. For $n>r$, $Z_n(z)=E e^{zH_n}$, $0<\beta<R$, let $D$ be the distance from 0 to $\beta$ in the curvature $-1$ metric of $|z|<R$ minus the zeros of $Z_nZ_{2n}$. Then for $m=\lceil n/r\rceil$, $\rho=\tanh(D/2)$,
$$
 |2^d\log Z_n(\beta)-\log Z_{2n}(\beta)|\le 2^{d+2} A R n^d\,\rho^m/(1-\rho).
$$

## Why it works

**CHECKED.** Below order $m$ a nonzero joint cumulant has connected support and lifts without winding. Its translated copies cancel between the two volumes. Pull the logarithms to the disk by a covering based at zero. Their real parts are bounded above by $AR$ times volume. Carathéodory bounds each positive-order coefficient by twice that bound. Sum from order $m$ at a lift of minimum modulus. Branch periods disappear on taking real parts.

## Limits

**CHECKED.** A persistent nonzero error forces $D\ge\log n-\log\log n-O(1)$ for fixed parameters. A tiny bound on the nearest zero alone may give an unusably large distance. A moving outer radius costs a factor $R$.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · open.** Group outgoing Wilson links at each site, giving $r=1$ and $A\le12$ in four dimensions. A distance of order $2\log n$ makes this estimate useless. For a conditional alternative with sublinear distinct pole counts, see the scan §1.
