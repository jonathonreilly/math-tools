---
name: Strict path loss outside an even graph’s core
does: Bounds the partition sum of omitted vertices by a transfer norm and gains a strict factor per excess edge.
use_when: Leaf elimination changes the fields on a retained subgraph and the original degrees are even.
kind: bound
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by counting path edges and deriving the endpoint loss and unused-edge constant.
source: https://hexagonmath.org/2612.08209v1, Section A tree with attached cycles, subsection The vertices outside the core, path lemma
found: 2026-12-26
---

## Statement

PROVED (the sheet model of the paper). Let $X$ be connected with one permutation per color $i=1,\ldots,r$ on $M$ vertices. Keep each directed edge once as an undirected occurrence, including multiplicities. At every vertex use states $x\in\{\pm1\}^V$ for finite nonempty $V$, common weight $w(x)>0$, and on color $i$ use
$D_i(x_{v_i},y_{v_i})=\exp(K_i(x_{v_i}y_{v_i}-1))$ for $v_i\in V$, $0<K_i<\infty$. Write $Z$ for the sum of these products. Delete loops (weight one). For a nonempty retained subgraph $C$ put $n=M-|V(C)|$, $b=|E(X)|-|E(C)|-n$ after loop removal.
Choose unit vectors $d_i(s)$ with Gram matrix $D_i$, and matrices $B_i$ with columns $\sqrt{w(x)}d_i(x_{v_i})$. Set
\[
\rho_i=\|B_i\|_{2\to2}^2,\quad
\gamma=\max_{i,s}\|B_i^*d_i(s)\|_2/\sqrt{\rho_i},\quad
a=\frac{\min w}{2^{|V|}\max w}(\min_{i,s,t}D_i(s,t))^{2r}.
\]
Then $Z_X\le Z_C(\max_i\rho_i)^n e^{-\delta b}$, where
$\delta=\min\{-2\log\gamma,-\log(1-a\min_i(1-e^{-2K_i}))\}>0$.
The paper uses a particular pruned core. CHECKED the same proof only needs a nonempty retained subgraph.

## Why it works

Every unreached component has an even positive number of boundary edges. Join two by a simple path inside it. Endpoints already reached may coincide. Repeat. CHECKED if there are $p$ paths, they consume $n+p$ edges, leaving $b-p$ unused. Remove those first. Conditional on all other states, one disagreeing state has probability at least $a$ with the edge omitted. Then sum paths in reverse. For $\ell$ new vertices the two ends contribute $\gamma^2\sqrt{\rho_{\rm first}\rho_{\rm last}}$ and the $\ell-1$ middle matrices $B_i^*B_i$ cost at most $\max\rho_i$ each. Strictness follows since $B_iB_i^*d_i(s)$ has a positive component along the other vector in this independent basis.

## Limits

The loss depends on local weights, degree and couplings. With a single state or a constant channel the strict comparison can disappear. The paper’s full pressure selection and Betti conclusions were not independently verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED test on a gauge-invariant block channel after factoring out vacuum weights. Compute the overlap of a fixed boundary vector with the top singular space and look for a uniform loss per winding path. The crude $a$ degenerates for large couplings, and Wilson plaquettes are not pair interactions. Direct use failed. A blocked version is open.
