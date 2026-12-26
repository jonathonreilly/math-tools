---
name: Two-sided recovery of trace purity from cut labels
does: Bracket the purity missed by a coarse table using conditional purities and marginal changes around its four-cycles.
use_when: Labels are available on both sides and small conditional dependence might hide a bit carried by a change of profile.
kind: decay-and-gaps
field: Transfer operators and information theory
status: claimed
checked: Hand derivation with rational path, aggregation and threshold steps checked in Lean (Codex)
source: https://hexagonmath.org/2612.08048v1 §2 Lemmas 4–5 for inspiration only, extension here and in ../work/Cycle.lean
found: 2026-12-26
---

## Statement

CHECKED by hand, derived here. Let $M\ge0$ be a real matrix or measurable kernel of Hilbert–Schmidt norm one on two probability spaces. Its pointwise square is a joint density. Use a finite partition of each side with cells $i,j$. Let $p_{ij}$ be the joint cell masses, $B_{ij}=\sqrt{p_{ij}}$, $K_{ij}=M|_{ij}/B_{ij}$ on occupied cells. For any such normalized amplitude set
\[
 R(A)=\mathrm{Tr}((AA^*)^2).
\]
Let $u_{ij},v_{ij}$ be the square roots of the two marginals of $K_{ij}^2$. They are unit vectors on their respective cells. Use $d(u,v)=1-\langle u,v\rangle$ on these unit vectors.

Sum over **ordered** $i,k,j,l$, including repeated labels, skipping zero weights. Write
\[
 w=B_{ij}B_{kl}B_{il}B_{kj},\qquad
 J=\sum_{ab\in(ij,kl,il,kj)}(1-R(K_{ab})),
\]
\[
 H=d(u_{ij},u_{il})+d(u_{kl},u_{kj})+d(v_{ij},v_{kj})+d(v_{kl},v_{il}),
 \qquad E=\sum w(J+H).
\]
Here $J$ counts repetitions. Then
\[
 \boxed{\quad E/8\le R(B)-R(M)\le3E.\quad}
\]
More sharply the lower bound is $\sum w\max(J/4,H/4)$. Thus omitted purity is zero exactly when the costs vanish on every positive-weight cycle. No minimum on nonzero cell probabilities enters.

## Why it works

CHECKED. For each cycle, use independent reference variables $x,x',y,y'$ on the four cells. Let $U=K_{ij}(x,y)K_{kl}(x',y')$ and $V=K_{il}(x,y')K_{kj}(x',y)$. Both have norm one. Put $z=\langle U,V\rangle$. Expansion and Tonelli give $R(M)=\sum wz$ and $R(B)=\sum w$. Marginalizing $U^2,V^2$ to one endpoint increases affinity by Cauchy–Schwarz, so each summand of $H$ is at most $1-z$. Also $2z\le\|K_{ij}K_{kj}^*\|_{HS}^2+\|K_{il}K_{kl}^*\|_{HS}^2$. Each square is the Hilbert–Schmidt pairing of the two right Gram operators, at most half the sum of their purities. Hence $4z\le4-J$.

For a single block $K$ put $u,v$ as above. The pointwise bounds $0\le(KK^*)(x,x')\le u(x)u(x')$ and $0\le K^*u\le v$ imply
\[
 R(K)\le\|K^*u\|^2\le\langle K,u\otimes v\rangle .
\]
Now travel from $U$ to the product of its four individual marginal square roots, then to the corresponding product for $V$, then to $V$. The first and last squared distances divided by two sum to at most $J$, since affinity multiplies on products and $1-\prod a_i\le\sum(1-a_i)$ on $[0,1]$. The middle cost is at most $H$. The three-step squared-distance bound gives $1-z\le3(J+H)$.

CHECKED coarsening test. Let $I,J'$ be independent fair bits. The two sides are $(I,J')$ and $J'$, labeled by $I$ and $J'$. Each conditional is a point mass, so $J=0$ and the coarse table is independent. But the left profile depends on $J'$, only the eight cycles with $j=l$ survive out of sixteen, and $R(M)=1/2$. Conversely constant labels give $H=0$ even for a perfectly copied bit.

CHECKED scope. [Lean source](../work/2026-12-26/b12/Cycle.lean) and kernel output check rational list inequalities, weighted aggregation given the per-cycle bounds, and a four-axis threshold. Hilbert space expansions, the bounds passed to aggregation and application to Wilson data are hand arguments. The source paper proves the related conditional block operator-norm inequality in [conditional-cut](conditional-cut.md). This extension uses both label sets together. The older label-recovery entry instead conditions on a single input label.

## Limits

The unnormalized weight sum is $R(B)$, so never replace it by uniform sampling of coarse rectangles. Norm-one kernels with signs lose the probability interpretation. If a conditional law factors over many regions the purities and marginal affinities each multiply. For an approximate product one must also bound the approximation error. Singleton labels trivialize the residual by moving the whole task into $R(B)$.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Shortlist, open. For even $D$ normalize each positive half-period kernel by the square root of its short-period partition function. In the four rectangles obtained by successive doublings, $1600(1-R(B)+3E)\le1$ in each would suffice. The test uses only short-box laws. Kill a label choice if it leaves an order-one profile change on cycles of positive total weight or needs a label alphabet growing like the microscopic boundary. No cutoff-uniform bound or group discrimination proved.
