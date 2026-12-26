---
name: Endpoint amplification by a joint inverse
does: Combines independent endpoint steps in a single random cluster while bounding the norm of their conditional output kernel.
use_when: Individual switch counts grow exponentially but two separated inverse switches can be replayed together without recording their codes.
kind: construction
field: Nonamenable percolation
status: proved
checked: CHECKED here by the one-contact mask, replay condition, normalization and second-moment truncation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonuniqueness-of-percolation-on-nonamenable-quasi-transitive-graphs-September-24-2026/paper.pdf — §§3–5, pivotal diameter after deletion, splicing, joint inverse and truncation
found: 2026-12-22
---

## Statement

**PROVED** (§4, one-step form with explicit inputs). Consider critical independent bond percolation on an infinite connected bounded-degree simple nonamenable graph with a closed unimodular quasi-transitive automorphism group. Average over vertex orbits with weights proportional to inverse stabilizer Haar volumes, denoted by brackets. Fix $s=1/2+\epsilon<1$, $\epsilon>0$, $0<\beta<1-s$. Assume critical clusters finite a.s. Fix an orbit $O$ and an unbounded sequence of dyadic $n$ with
$$\pi=[P(n\le |C_o|<2n)]\ge n^{-\beta},\qquad
[P(n/2\le |C_o|<2n)]\le(1+2^\beta)\pi,$$
$$\mathbb E[|C_x\cap O|1_{n\le |C_x|<2n}]\ge c n\pi\quad(x\in O),\quad c>0.$$
The paper obtains such scales by contradiction from an infinite moment of order $\alpha<\beta$.

Call a cluster good at cap $M$ if it has at most $M$ vertices and, after deleting any subset, each remaining component with $l\ge1$ original open contacts to the deletion has at most $lM^s$ separating bridges between any two vertices inside it. A covariant randomized finite-radius rule rooted at $x\in O$ fails or returns a vertex of $C_x\cap O$ on a good cluster. Let success probability be $u>0$, conditional endpoint kernel $K$, $r=\|K\|_{\ell^2(O)}$, cap $M\ge2$.

For a fixed rule, $k\ge1$ with $k=O(\log n)$, $kM\le n/2$ and $n\ge(W/u)^k$, $W=1+\sum_{l=1}^M\min(1,2M^s/l)$, all sufficiently large selected $n$ admit such a rule with
$$M'=2n+kM,\qquad u'\ge c'\pi/Q(k,M),\qquad r'\le2r^k,$$
for $c'>0$ and a fixed polynomial $Q$ depending on the graph and fixed parameters. There is no uniform radius claim.

## Why it works

**PROVED.** Give mass $1/n$ to a distinguished cluster $A=C_x$ in the bin and $k$ successful independent steps from $z$ ending in $A$. List the step clusters in reverse order, from $A$ toward $z$. At each stage choose the last still eligible cluster touching the assembled set. Import its component beyond that set containing the next endpoint by exchanging field bits on internal and outer boundary edges outside the assembled set, plus one uniformly chosen open contact. Skip to later indices. **CHECKED** precisely one new bridge is open to the old set because every other contact retains its old closed bit. Later clusters missed the previous set. Consequently the pieces form a chain.

A reverse code records gaps between selected bridges. A gap $l$ through a piece with $j$ possible contacts satisfies $l\le1+jM^s$, so its choice costs at most $\min(1,2M^s/l)$ in probability. With skips the integrated inverse count is at most $W^k$. The endpoint density $L_x(z)$ after integrating auxiliary fields has total $L=\sum_z L_x(z)$. Its mean $b_0\asymp\pi u^k$ follows from column sums of $K$. The normalized mean kernel is a symmetric stochastic in-bin connection kernel times $(K^k)^*$, hence norm at most $r^k$.

**PROVED** $\mathbb E L^2\le Q(k,M)\pi u^{2k}$. A switch-free inverse has total density at most $2u^k$. For nested or adjacent hanging pieces there are at most $v+v^2+dv^3$ second endpoints given the first piece, $v=kM$, $d$ maximum degree. Pay $W^k/n$ per endpoint. For disjoint pieces **without even an underlying edge between them**, undo both and replay separately from the common remainder. Removing the other piece cannot change the last eligible hit, slit component or contact list. The switches have disjoint masks, so no codes need be retained. Conditional on the restored cluster the two fresh trajectory families have total hitting masses bounded by $C|A_{\rm restored}|vu^k$ each by mass transport. Its size lies in $[n-v,2n)$, paying only $O(\pi)$ in probability.

**CHECKED.** Drop $L>B=CQ u^k$ at loss $\le\mathbb E L^2/B\le b_0/4$ for large fixed $C$. Drop bad capped outputs at cost $\le B e^{-(M')^\epsilon}$ by §3. Divide retained weights by $B$. At least half the original mean remains and entrywise domination gives the factor two in the norm.

## Limits

The deletion-uniform tail in §3 is essential. Closing all but at most one contact preserves the internal bridges and costs $\exp(O(l\log M))$ possible preimages, paid by the marked pivotal-radius tail. That tail and the full auxiliary-field integrations were not independently verified. The heavy-tail premise is used reductively, not asserted to occur.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a multiplicity test only.** For two changes in independent replicas require nonadjacency in the plaquette interaction graph. Test whether undoing one changes the other's boundary action or selection rule. A single plaquette crossing a swap boundary generally changes the weight, so a Bernoulli exchange does not directly apply.
