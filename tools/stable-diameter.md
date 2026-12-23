---
name: Stable diameter weights at a two-vertex separator
does: Glues overlapping-set certificates for metric communication costs across a shared shortest edge.
use_when: Remote terminals can reach a component through either endpoint and termwise shortest routes disagree.
kind: local-to-global
field: Network coding
status: proved
checked: Codex checked the endpoint corrections, the minimax identity and the triangle failure of separate minimization.
source: https://arxiv.org/pdf/2612.33547 §IV-B–C pp. 5–7, Lemma 5 and Theorem 6, §V Lemma 8
found: 2026-12-22
---

## Statement

PROVED — In a finite connected undirected graph with nonnegative lengths and distance \(d\), take \(\kappa,q_S\ge0\) for all nonempty vertex sets \(S\). Require
\[
\lambda_v=\sum_{S\ni v}q_S-\kappa\ge0,\qquad
F(T)=\sum_{S\cap T\ne\varnothing}q_S-\sum_{v\in T}\lambda_v-\kappa\ge\operatorname{diam}_d T
\]
for nonempty \(T\), with \(F(\{u,v\})=\ell_{uv}\) on edges. Stability on a set of edges means feasibility survives any finite sequence of parallel paths \(uzv\) added on those edges, repetitions allowed. For length \(L\) and split \(a,L-a\), \(0\le a\le L\), insert the fresh \(z\) in sets containing both ends and add weights \(L-a,a\) on \(\{u,z\},\{v,z\}\).

If two such graphs intersect exactly in \(e=uv\) and its ends with \(L=d_i(u,v)\) on each side, and both stable edge sets contain \(e\), their union has weights stable on the union of the two sets. Extend every set containing \(e\) by the whole opposite side, add coincident weights and use \(\kappa_1+\kappa_2-L\). Each old \(F_i\) is preserved on its side.

## Why it works

CHECKED — Sets covering both ends weigh \(\kappa_i-L\), so off-edge corrections stay fixed and endpoint corrections become \(\lambda^1_w+\lambda^2_w+L\). For a test set \(T\) meeting both interiors, write \(T_i=T\cap V_i\). With one endpoint selected the answer is \(\sum F_i(T_i)\), covering the route through that endpoint. With both, subtract \(L\) from that sum. With neither, use \(\sum F_i^+(T_i\cup\{z_i\})-L\). In the latter two cases inserting the auxiliary vertex into the test set gives a value independent of \(a\). It dominates
\[
\max_a\min(d(x,u)+a,d(x,v)+L-a)=(d(x,u)+d(x,v)+L)/2
\]
by balancing the two terms. Summing and subtracting \(L\) covers the average route and hence the shorter. Adding paths commutes with gluing since no new pair covers the shared edge.

PROVED application — For deterministic zero-error protocols with independent messages, feasible weights bound the sum of message entropies times terminal distances by length-weighted transmitted bits. Integrate over sets of vertices whose individual conditional information exceeds a threshold. Both terminals belong, singleton subtractions integrate exactly. The transcript inequality is CITED.

## Limits

Separate minimization fails already when \(d(x,u)=d(x,v)=1,L=2\). In the two singleton cut metrics isolating \(u,v\), midpoint distances from \(x\) sum to 1, versus 2 in the combined metric. Stability for just one attachment need not license iteration. I did not replay the graph classification or formalization.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Even a single time interface has a growing number of boundary variables. A reduction to two exits must first preserve every cross-interface cost, including winding sectors. Untested outside the graph setting.
- Minimal undirected multiple-unicast obstructions (2026-12-22) — ARGUED prune candidates decomposable along a stable shortest edge for every metric under consideration. One split requiring an unstable side defeats this pruning rule. The paper leaves the explicit obstruction list open (§VI).
