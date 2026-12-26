---
name: Triangular cluster columns for joint gluing
does: Bounds the probability of reaching both a relay set and a target by the chance of reaching the set times its worst relay probability.
use_when: Selecting the first connected relay biases its continuation and a union bound loses the relay count.
kind: local-to-global
field: Independent percolation
status: proved
checked: CHECKED here by coupling the deleted-set difference and deriving the last row of the inverse.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-bond-and-site-percolation-on-the-cubic-lattice-September-24-2026/paper.pdf — §2, joint comparison and cluster columns. Also https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/No-percolation-at-criticality-on-quasi-transitive-graphs-September-24-2026/paper.pdf — §6, joint gluing and countable exhaustion
found: 2026-12-22
---

## Statement

**PROVED.** In a finite undirected hypergraph with independent open hyperedges (arbitrary individual parameters in $[0,1]$), open edges join all their vertices and singleton paths count. For source $o$, nonempty vertex set $A$ and arbitrary $T$,
$$P(o\leftrightarrow A,\ o\leftrightarrow T)
\ge P(o\leftrightarrow A)\inf_{a\in A}P(a\leftrightarrow T).$$
The second paper proves this also for countable ordinary graphs with countably many edges. In the finite case there are weights $\alpha_a\ge0$ independent of $T$, summing to $P(o\leftrightarrow A)$, giving the stronger lower bound $\sum_a\alpha_a P(a\leftrightarrow T)$. For independent **site** percolation on finite graphs with open self-paths required, the first paper gives the failure bound $P(o\leftrightarrow A,o\not\leftrightarrow T)\le b$ when each relay succeeds with probability at least $1-b$.

## Why it works

**PROVED.** Initially use $p_e<1$ and $o\notin A$. Order the relays followed by $o$, as $x_i$. Let $S_k$ be the preceding nodes, $d_k=P(C(x_k)\cap S_k=\emptyset)$ and $\mu_k$ the law of that cluster given avoidance. With $U$ of law $\mu_k$ define $v_k^F(i)=\mathbb E[1_{x_i\in U}F(U)]$, $h_k=v_k^1$, $H=[h_k]$. For increasing nonnegative $F$,
$$v_k^F-\mu_k(F)h_k\in\mathrm{cone}(h_j:j>k).$$

To see the sign, delete vertices with every incident hyperedge. Put $s=x_k$, $W_U=C^{G\setminus U}(S_k)$ and $c(w)=\mathbb E F(C^{G\setminus w}(s))$ for $s\notin w$. Alternate resampling the prior clusters then the source, so $PF(U)=\mathbb E c(W_U)$ for $s\in U$. Partition the row vertex's cluster by its first listed node. Exact clusters leave untouched edges fresh. This gives
$v_k^F=v_k^{PF}+\sum_{j>k}(d_j/d_k)v_j^{R_F}$ with
$R_F(U)=\mathbb E[1_{s\notin W_U}(c(W_U)-c(W_U\cup U))]$ for later columns, zero integrand on exclusion.

**CHECKED.** Couple on one sample. As $U$ grows, $W_U$ shrinks. On avoidance the first source cluster grows while the second equals $C^{G\setminus U}(s)$ and shrinks. The residual is increasing and nonnegative. $P$ preserves monotonicity, has invariant law $\mu_k$, and every step has a common singleton mass at least $\prod_{e\ni s}(1-p_e)$. Iterate and induct from the last column for the cone. Apply to hitting a later node to get $H^{-1}=I-\Gamma$ for strictly lower triangular $\Gamma\ge0$. The first listed node partition gives $Hd=\mathbf1$. Applying the cone to hitting both sets gives $(I-\Gamma)y\ge0$ for the vector of joint probabilities. Its last row provides $\alpha_a=\Gamma_{o,a}$ with sum $1-d_o$. If $o\in A$ put all weight there. Continuity handles forced edges (extract weights by compactness). Exhaust the graph first for fixed finite $A$, then exhaust $A$.

## Limits

For sites, introduce an always-present node per vertex and per edge. A site bit opens one hyperedge joining its vertex node and incident edge nodes. A closed source still connects to itself in the hypergraph, hence use the event inclusion on the site failure event where the source is open. The proof needs the fresh exterior after cluster exposure. **CITED** the second paper acknowledges an earlier finite comparison. The conditional-column proof and hypergraph use motivate retention. Full infinite-volume applications were not checked.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** No direct Wilson cluster law. Check any proposed positive representation by revealing a complete cluster and comparing the remaining law with deletion. A shared plaquette constraint changing an exterior weight defeats the proof.
- **ARGUED · Dependent random-cluster criticality (2026-12-22), open.** Test the coupled residual with induced boundary wiring. Positive association alone does not establish its sign.
