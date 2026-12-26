---
name: Endpoint interpolation for soft constraint errors
does: Bound spurious mass just outside long integer intervals without a penalty proportional to their lengths.
use_when: A soft model has log-concave marginals and both extrema of each hard constraint are attained.
kind: bound
field: Contingency tables and network flows
status: proved
checked: CHECKED by Codex by counting half-height integers and testing the loss of an endpoint
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Cell-Bounded-Contingency-Tables-September-24-2026/main.pdf §§2–3, forest estimates, tree marginals and contamination bound
found: 2026-12-22
---

## Statement

PROVED · Abstract form of the contamination estimate. Suppose a finite weighted ensemble has total $C\ge1$, at most $2^K$ assignments of weight at most one, $K\ge1$. Feasible assignments have weight one and count $Z$. Infeasible assignments either weigh at most $2^{-4K}$ or have one of at most $d$ integer coordinates at distance strictly between zero and $\gamma b_i$ from $[0,b_i]$, $b_i\ge1$ integral and $0<\gamma<1$. Each unnormalized coordinate marginal $a_i$ has interval support, is log-concave there and satisfies $a_i(0),a_i(b_i)\ge1$. Then
$$
 (C-Z)/C\le2^{-3K}+4d\gamma K .
$$
If the right side is $u<1$, this gives $Z\le C\le Z/(1-u)$.

## Why it works

CHECKED · From an exterior value $k<0$ interpolate toward $b_i$, or from $k>b_i$ toward zero. For the first fraction $1/K$ of that segment every mass is at least $a_i(k)/2$, since the endpoint is at least one and $a_i(k)\le2^K$. Counting the starting value gives at least $b_i/K$ such integers. Thus the point probability is at most $2K/b_i$. Each side has fewer than $\gamma b_i$ near-violation integers. Sum and add the far bound.

PROVED · In the table problem first tighten each capacity to its attained range and subtract minima. Solve the nonroot equations on a maximum-capacity spanning forest of the large cells. A free edge is no larger than any edge of its tree path, so its normalized motion costs a bounded amount in every affected constraint. Use [balanced summation](balanced-signature.md) on positive soft weights before taking the limit enforcing nonroot equations.

## Limits

CHECKED · Without a far endpoint, unit masses at $-1,0$ and zero elsewhere are log-concave and put half their mass outside, even for arbitrarily large $b_i$. Support gaps likewise invalidate the interpolation. The estimate uses the full soft marginal. I did not check all bin-chain or bit complexity constants.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No present application. The factor $dK$ can grow like the square of a regulated volume. First seek a fixed number of macroscopic integer constraints with a uniform log range.
- Counting bounded integer flows, PROVED · The paper passes through the bounded table model in §8.
