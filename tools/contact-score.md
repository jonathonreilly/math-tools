---
name: Counting hidden contacts by subtracting exploration scores
does: Detects an interface between distinct random clusters by comparing two individually concentrated searches.
use_when: A random boundary consists of forced bits and a union bound over its possible locations is too large.
kind: bound
field: Percolation and concentration
status: proved
checked: CHECKED here by identifying the symmetric difference of the queried sets and deriving explicit constants.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-of-percolation-on-nonamenable-quasi-transitive-graphs-September-24-2026/paper.pdf — §6, contact tail estimate in the triangle trace argument
found: 2026-12-22
---

## Statement

**PROVED** (§6, finite-bin form with explicit constants). Let edges of a locally finite countable undirected graph of maximum degree $d$ be independent Bernoulli($p$), $0<p<1$. Assume the endpoint clusters are a.s. finite. Fix neighbors $x,v$, integer $n\ge1$, $N=\lceil2dn\rceil$. On $H_n$ the clusters $A=C_x,B=C_v$ are distinct with $n\le\min(|A|,|B|)<2n$. Let $K$ count all underlying edges between them. For $t>0$,
$$P(H_n,\ K>2t/p)\le 8\exp(-2t^2/N).$$
If uniformly $P(|C_z|\ge n)\le C n^{-\alpha}$, $p\ge p_0>0$, then for $0<\epsilon<2\alpha-1/2$,
$\mathbb E[K1_{H_n}]\le C' n^{1/2+\epsilon-2\alpha}$. Constants can depend on $d,C,p_0,\alpha,\epsilon$.

## Why it works

**CHECKED.** Explore from $v$ counting every incident bit once, even edges to already discovered vertices. Cap at $N$, padding with zeros after termination. Sum bit minus $p$. Each live query is fresh, so each score tail is bounded by $2e^{-2t^2/N}$ from the conditional Hoeffding bound. Repeat in the same sample after exposing all of $A$ with its boundary, working on the induced complement and assigning score zero if $v\in A$. That tail holds conditionally on $A$ and hence unconditionally.

On $H_n$ with $B$ smaller both searches finish, with the same internal edges. The only missing bits in the second are the $K$ contacts, all closed, so the difference equals $-pK$. Union over the two tails and the two orientations. **CITED** BK for the two disjoint size witnesses gives $P(H_n)\le C^2n^{-2\alpha}$. Split at $t=n^{1/2+\epsilon}$ and use $K\le 2dn$ on the exponential tail.

## Limits

Do not condition the first concentration estimate on the smaller-cluster event. The two scores need no independence. If the missing bits have different signs, this controls signed flux only. The later conversion by rerooting to the paper's averaged squared-contact estimate is a separate use of mass transport, not checked here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** On two replicas compare centered local scores before and after exchanging half-box endpoints. First check whether untouched conditional scores agree exactly, including their centering terms. A sign-changing plaquette contribution or a cost of order the square root of the microscopic interface size kills the direct bound. This does not remove the need for a physical-scale estimate.
