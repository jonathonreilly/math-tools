---
name: Multiplicative minorants that preserve comparisons
does: Replace a submultiplicative cover cost by a multiplicative one while retaining every contextual inequality.
use_when: A cover infimum gives a good upper bound but tensor powers require equality under products.
kind: comparison
field: Tensor geometry
status: proved
checked: Codex reconstructed both minimizations and the random retraction extension, including the equality constraint.
source: https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf pp. 19–21, Definition A.1 and Propositions A.5, A.7
found: 2026-12-22
---

## Statement

**PROVED.** On a fixed finite set of parties over a field consider finite tensors up to basis isomorphism with factorwise tensor product. A cover of $s$ by $t_j$ expresses $s$ as a sum of images of the $t_j$ by local linear maps. Suppose $p\ge0$ is finite, $p(1)=1$ on the scalar unit, $p(st)\le p(s)p(t)$ and $p(s)\le\sum_j p(t_j)$ on every finite cover, including the empty cover of zero. There is a multiplicative $\varphi\le p$ with the same normalization and cover inequality, retaining every comparison
\[
 p(tx)\le c\,p(ty)\quad\text{for all }t
 \quad\Longrightarrow\quad
 \varphi(tx)\le c\,\varphi(ty)\quad\text{for all }t,\quad c\ge0 .
\]

A useful extension follows. Embed the parties by $\iota$ into a larger finite set and take finitely many retractions $\pi_i$ with positive weights $\theta_i$ summing to one. Push a tensor forward by grouping the factors over each image point, using trivial factors for empty fibers. For multiplicative $\varphi$ as above and a chosen old tensor $C$ there is a multiplicative cover cost on the larger set with
$\varphi'(t)\le\prod_i\varphi(\pi_i t)^{\theta_i}$ and $\varphi'(\iota C)=\varphi(C)$.

## Why it works

**CHECKED.** By Zorn choose a minimal admissible cost $q$ below $p$ retaining its comparisons. Chain infima work since each inequality has finitely many terms. Regularize to $r(t)=\lim q(t^n)^{1/n}$ by submultiplicativity. It retains comparisons by replacing one copy at a time. For a fixed cover, bound $q(t_j^a)\le C_\delta(r(t_j)+\delta)^a$ simultaneously for all $a,j$. Group equal letters in the length-$n$ cover words. The sum costs at most $C_\delta^{\#j}(\sum_j(r(t_j)+\delta))^n$. Take roots and send $\delta$ down to zero. Minimality gives $q=r$, hence exact powers. For $q(f)>0$ replace $q(t)$ by the decreasing limit of $q(tf^n)/q(f)^n$. This still qualifies, using separate exponents on each factor for submultiplicativity. Minimality gives equality already at $n=1$. Zero factors are immediate.

For extension, take the infimum of sums of the displayed geometric means over covers. The result is submultiplicative. A summand restricted to an old output has trivial new legs, so **every** retraction gives the same old summand. Its old cost is bounded by each factor and thus by their geometric mean. Consequently the infimum agrees with $\varphi$ on old tensors. Apply the same decreasing-limit construction with $f=\iota C$ before minimizing to preserve the reverse comparison with the unit. If $C=0$ no extra comparison is needed.

## Limits

A pointwise inequality at $t=1$ need not survive minimization. One prescribed equality is protected explicitly. The proof gives neither effective approximation nor monotonicity under an analytic norm.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, failed for raw amplitudes.** Free local rescaling violates norm monotonicity. A candidate cost would first have to survive every allowed local restriction, including scalar multiplication.
- Matrix multiplication exponent (2026-12-22) — **ARGUED, untested.** Encode a proposed obstruction by inequalities valid in every tensor context. Failure already on a small auxiliary factor precludes this extension.
