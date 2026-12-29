---
name: Joint threshold sensitivity in tournament recursion
does: Build a total Boolean function with many disjoint sensitive blocks while suppressing simultaneous boundary crossings.
use_when: A bit can repair several competing certificates and a worst-case sum over their sensitivities is too large.
kind: counterexample
field: Boolean function complexity
status: proved
checked: CHECKED by Codex — the candidate lists, label probability and normalization argument by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-superquadratic-separation-between-sensitivity-and-block-sensitivity-September-25-2026/paper.pdf §§2–4
found: 2026-12-27
---

## Statement

PROVED. Take integers $d\ge1$, $M\ge9^{d+1}$, $L=d+2$, $k=2M^2+1$, $r=\lceil\sqrt M\rceil$. Use a regular tournament on $k$ vertices with edge labels $a(i,j)\in[r]$ such that no 16 vertices have all internal incoming labels constant at each head. Such labels exist. Start on $LM$ bits with $M$ disjoint size-$L$ blocks. Put $P_{0,q}=1$ when the Hamming distance to the nearest block indicator is at most $d+1-q$, $1\le q\le d+1$.

At stage $\ell=1,\ldots,d$ use $kr$ disjoint children indexed by $(i,c)$ and $Q=d+2-\ell$. For $1\le q<Q$, accept $P_{\ell,q}$ if some row $i$ has $P_{\ell-1,Q}=1$ throughout and every edge $i\to j$ has $P_{\ell-1,Q-q}=0$ on child $(j,a(i,j))$. OR together $M$ disjoint copies of $P_{d,1}$. The maximum number of single-bit changes toggling this function is at most $2LM^{d+1}$. At zero at least $M^2 k^d$ disjoint blocks individually toggle it, giving a ratio to squared sensitivity at least $2^d/(4L^2)$.

## Why it works

PROVED. For the previous stage let $S_b$ maximize toggling bits over predicates at value $b$ and inputs, and $J_b$ maximize bits toggling two distinct fixed predicates both at $b$ at the same input. Empty maxima are zero. With primes denoting the new bounds,
$$S'_1\le M^2 S_0+rS_1,\quad J'_1\le M^2J_0+rS_1,$$
$$S'_0\le16S_0+S_1+3J_1,\quad J'_0\le16S_0+3J_1.$$
At a zero, rows short one target must agree on the missing column for every incoming edge in that list. Rows short one gate have induced outdegree at most one, hence at most three vertices. Only one can have outdegree zero. The others require simultaneous changes of a gate and its neighbor's target. For joint success even that exception must cross two gates. At a one, fix a winning row for the stronger predicate. The disjoint witness blocks propagate by copying each block across one whole row.

CHECKED. Independent labels fail with probability at most $k^{16}r^{-104}\le3^{16}M^{-20}$. Normalize both profiles at level $\ell$ by $M^{\ell+b}$ and take maxima $u,v$ respectively. Initially $u\le L,v=0$ by separated balls and unit changes of distance. For $\epsilon=\max(16,r)/M$, $u'\le(1+\epsilon)u+3v$, $v'\le\epsilon u+3v$. While $u\le2L$, $v_j\le L\epsilon(3^j-1)$, giving $u_\ell\le L+L\epsilon(3^{\ell+1}-3)/2$ by summing. For $d\ge2$, $\epsilon\le2/3^{d+1}$. For $d=1$ use $u_1\le(1+\epsilon)L$ directly.

## Limits

The labels are existential. Nesting is in the index, with no monotonicity assumed in the bits. I did not verify the separate fixed-exponent composition argument.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. Single-link sensitivity alone need not bound simultaneous block changes, but the tournament does not respect Wilson geometry.
- Optimal exponent in the sensitivity versus block sensitivity problem (2026-12-27) · ARGUED · Open direction. Try higher joint profiles only if the three-candidate term improves enough to offset the larger base.
