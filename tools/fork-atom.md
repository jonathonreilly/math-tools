---
name: Signed replica attachment at an occupied fork
does: Collapse a signed row at a cut and pay only the layer mass times two resampling errors.
use_when: A new path can follow an old path, leave between levels or coincide, with coefficients from differentiating real powers.
kind: multiscale
field: Spin glasses
status: proved
checked: CHECKED by Codex by telescoping over vertices and counting layer variation. The susceptibility iteration is outside this check.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-fluctuation-scale-September-24-2026/The-low-temperature-Sherrington-Kirkpatrick-fluctuation-scale-September-24-2026.pdf §2, attachment and cut lemmas, §4, truncation (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-fluctuation-scale-September-24-2026/build/sections/foundations.tex#L433-L497) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-free-energy-limiting-law-September-24-2026/The-low-temperature-Sherrington-Kirkpatrick-free-energy-limiting-law-September-24-2026.pdf §9, compression at a common cut (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-low-temperature-Sherrington-Kirkpatrick-free-energy-limiting-law-September-24-2026/build/sections/09-expansion.tex#L410-L467)
found: 2026-12-28
---

## Statement

PROVED. In a finite rooted tree with $q\ge1$ distinct occupied tips, coordinates increase from $a\in[0,1]$ at the root to $1$ at each tip. Use the real-power allocation rule at each step of mass $u$ with $d$ occupied next children of common mass $b$. Each occupied subtree retains its own row and the new-child coefficient is $u-db$. Refine to common levels as needed. A free label has signed weights

- $+1$ per tip for coincidence,
- $-dt$ along each occupied edge,
- $(1-d)u$ at each fork of degree $d$ at mass $u$, including a root fork.

The total is $a$, variation $2q-a$. At a cut $v$ replace each continuation still attached by an independent copy from its prefix. The sum of the deeper coefficients in each occupied block is then exactly $v$.

Suppose paths use normalized transition laws with independent continuations at forks. For $a\le v\le w\le\min(2v,1)$ compare cuts $v,w$ on a product $FP$. Conditional on the common prefix and unaffected old branches, $F$ uses the new continuation and $P$ the affected old subtree. Assume independent conditional resampling changes them by at most $A,B$ in unconditional conjugate $L^p,L^{p'}$ norms uniformly over the pairs. Freeze the old topology and all scalar coefficients before inserting the row, with multiplier of modulus at most one independent of its placement. The difference of the signed tests is at most $24qvAB$.

## Why it works

CHECKED. Write $u-db=d(u-b)+(1-d)u$. The edge lengths and fork costs sum to $q-a$ by counting each vertex as an endpoint. At $w$ the collapsed tails cost at most $qw$, intermediate edges $q(w-v)$ and forks $(q-1)w$. Earlier departures cancel. Pair each remaining law with its fresh continuation at $v$. Counting both signs, $12qv$ covers the layer, including terminal hits at $w=1$ counted as tails. Both conditional marginals agree, so replacing both factors by their conditional fluctuations preserves the difference. Jensen and Hölder give $2AB$ per pair. The crucial savings survive averaging over the prefix.

## Limits

For two tips splitting at $u$, omitting the fork adds $u$ to the row. A tiny root mass alone gives no small absolute variation. Deeper-placement-dependent coefficients, or conditioning on an observation in the affected future, defeat the collapse.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · untested as an auxiliary identity. For a nested interpolation of shared boundary data on two tori check the two-tip coefficient first. Ordinary independent block resampling has no negative fork atom. Even exact collapse would still need a Wilson-specific bound on $AB$.
