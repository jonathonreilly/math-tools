---
name: Sampling a permutation by nested rectangle counts
does: Generate consistent local marginals of a uniform permutation and locate all counts affected by a local change.
use_when: Both the domain and range admit prefix trees and only a few values or inverse values are needed.
kind: construction
field: Combinatorial probability
status: proved
checked: CHECKED by Codex for zero padding, the factorial cancellation and the queried ancestor set.
source: [127 · bijection, uniform law and locality](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000127-permutable-prp-from-owf/tex/tables.tex#L17-L92)
found: 2026-12-22
---

## Statement

**PROVED.** Label $N\ge1$ elements by the integers $0,\ldots,N-1$ padded to $n=\max(1,\lceil\log_2 N\rceil)$ bits. Write $N_u$ for the number under prefix $u$, and $C(u,v)$ for the number with prefix $u$ whose image has prefix $v$. Initialize $C(u,\emptyset)=C(\emptyset,u)=N_u$. In order of increasing $|u|+|v|$, for each pair of proper prefixes choose a nonnegative integer $2\times2$ table
$$
T_{ab}=C(ua,vb),\quad a,b\in\{0,1\}
$$
with row sums $r_a=C(ua,v)$ and column sums $c_b=C(u,vb)$. Independently given earlier choices, give each feasible table probability
$$
\frac{r_0!r_1!c_0!c_1!}{C(u,v)!\prod_{ab}T_{ab}!}.
$$
This gives exactly a uniform permutation. A forward or inverse query requires at most $n^2$ tables, with earlier draws retained. Replacing the permutation on a set $A$ while preserving its image set $B$ can change at most $|A||B|n^2$ tables.

## Why it works

**CHECKED.** Each count with two nonempty prefixes is assigned once. Each parent table already enforces the required additive identity, so the next margins agree. At depth $(n,n)$ the row and column sums are zero or one. The padded permutation matrix determines all earlier counts by summation. Write $P_{ij}$ for the product of factorials of counts at depths $(i,j)$. The joint probability factors into $P_{i+1,j}P_{i,j+1}/(P_{ij}P_{i+1,j+1})$ across the grid. All interior factors cancel, leaving $1/N!$.

To find the image of $x$, start with range prefix $v$ empty. For each next bit run through proper prefixes of $x$ shortest first paired with $v$. The last table has a unique unit in the row for $x$. Its column gives the next bit. The transposed algorithm gives the inverse. A changed rectangle must have ancestors of both a changed input and a changed output.

## Limits

This is lazy exact sampling with memory. Unrelated prefixes can share ancestors. Sampling independently without conditioning on margins or resampling a known parent changes the law. Uniformity depends on the hypergeometric weights. The argument does not extend automatically to a tilted matching law.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** A replicated seam with a genuinely uniform random matching could be exposed at several resolutions. First compare the conditional table law given the seam weights to the displayed law. A fixed torus gluing has no such randomness.
- **ARGUED · random permutation discrepancy.** Useful for exposing dyadic counts before a maximal deviation estimate. The dependencies between incomparable rectangles still have to be controlled.
