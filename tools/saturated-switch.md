---
name: Forcing equality by a saturated component switch
does: Compare equality partitions before and after two independent group coordinates are identified.
use_when: Independent rigid clusters have uniform translations and exact conditioning on equality would cost a group-size factor.
kind: comparison
field: Finite group combinatorics
status: proved
checked: Codex checked the inverse on each displacement fiber and the cancellation of the conditioning factor, including the noncommutative order.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000105-six-round-luby-rackoff-bound/six-round-luby-rackoff-bound.pdf §6.2, Lemma 6.4, pp. 10–12
found: 2026-12-22
---

## Statement

**PROVED** (cluster form of Lemma 6.4). In a finite group $G$ take indexed clusters $K$ carrying fixed elements $a_i$, $i\in K$. Each cluster gets an independent uniform multiplier $g_K$ on the right, giving $X_i=a_i g_K$. Let $\alpha$ record the equality partition of the $X_i$. Choose two distinct clusters $D,D'$ with multipliers $g_0,g_1$ and fix $t\in D$. Form the hypergraph on $G$ with edges $X(K)g_\epsilon^{-1}$ for every $K$ and $\epsilon=0,1$, where $X(K)=\{X_i:i\in K\}$. Take the connected component $B$ of $a_t$.

Then
$$
 d_{\rm TV}(\mathcal L(\alpha),\mathcal L(\alpha\mid g_0=g_1))
 \le \Pr[B g_0\cap B g_1\ne\varnothing\ \text{or}\ X(D')\cap(Bg_0\cup Bg_1)\ne\varnothing].
$$
Multipliers can be reparametrized to impose a specified translated equality. A forest of deterministic left relations supplies the clusters by choosing one root per component.

## Why it works

**CHECKED**. On success interchange $xg_0,xg_1$ for every $x\in B$. Saturation puts each cluster entirely in one switched region or outside both. Thus this global permutation preserves $\alpha$ and acts by a single right translation on each cluster, sending $g_0$ to $g_1$ and fixing $D'$. For each fixed $\delta=g_0^{-1}g_1$ recover $g_1$ from $D'$, then $g_0=g_1\delta^{-1}$. The normalized hyperedges inside $B$ are merely exchanged, and every other edge still misses $B$. Hence the component from $a_t$ is recoverable and the switch injective on this fiber. For each partition its successful mass per fiber is at most its mass with equality. Sum over $|G|$ fibers, cancel $\Pr(g_0=g_1)=1/|G|$, and take the positive variation.

## Limits

Unlike exchanging two replicas, this changes the underlying constraint and preserves the observed partition. Nonuniform translating laws need a density comparison. Even a small seed cluster can initiate a large hypergraph component. A cycle of prescribed relations may already force or exclude the target equality.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, failed for raw continuous holonomies. Exact accidental coincidences have zero probability for independent Haar translates, while seam factors depend continuously on relative position. For discrete center variables first test the invariance of a single crossing plaquette under the proposed switch. If its trace changes sign with no compensating factor, uniform counting does not transfer.
