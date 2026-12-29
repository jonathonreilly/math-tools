---
name: Switching packing guarantees in clique rounding
does: Convert a packing approximation and a hereditary fractional bound into a coloring with logarithmic dependence on their ratio.
use_when: A fixed short list detects every residual clique number and each independent set hits a listed clique at most once.
kind: counting
field: Geometric graph coloring
status: proved
checked: Codex checked both potential drops, the switch point and the final ceiling losses.
source: https://hexagonmath.org/2612.07575v1 §6, weighted averaging and dependence on the packing ratio
found: 2026-12-28
---

## Statement

PROVED — Abstract form of the rounding proof. In a finite nonempty graph let $m\ge1$ fixed cliques detect the clique number $w$ after every induced deletion by the largest surviving size. Let $F=\chi_f$ of the original graph, the minimum total independent-set weight covering each vertex to weight at least one. Suppose a weighted independent-set oracle achieves $1/\rho$ of optimum on each residual graph and a second procedure attains at least total weight divided by $Kw$, for $1\le\rho<K$. Suppose one can finish each residual coloring in at most $Bw$ colors. For rational $r>1$ and $\eta>0$, put $\alpha=(1-1/r)/\log r$. One can color with at most
$$\frac{\rho F}{\alpha}(1+\log(K/\rho)+\eta)+2+B(1+1/\eta)\log_r m$$
colors. It suffices that the weight guarantees hold for nonnegative rational weights.

## Why it works

CHECKED — For surviving sizes $z_j$ put $Z=\sum_j r^{z_j}$, $P=\log_r(Z/m)$, $D=\log_r m$. Then $P\le w\le P+D$. Give each vertex the sum of $r^{z_j}$ over cliques containing it. The original fractional cover gives optimum at least total weight divided by $F$. Use the better returned set as a fresh class. Because each hit removes one vertex from its clique, the drop in $Z$ is exactly $1-1/r$ times the chosen weight. Convexity of $x\log x$ gives $\sum_j z_j r^{z_j}\ge ZP$, so $P$ drops by at least $\alpha P/\min(\rho F,Kw)$.

First use exponential decrease from $P\le F$ to $\rho F/K$ in at most $\lceil(\rho F/\alpha)\log(K/\rho)\rceil$ steps. While $P>D/\eta$, use $w\le(1+\eta)P$ to get a fixed decrease $\alpha/[K(1+\eta)]$. This costs at most $\lceil(1+\eta)\rho F/\alpha\rceil$ more steps. Try finishing after every prefix to avoid needing the exact value of $F$.

## Limits

Every surviving vertex must occur in the clique list, as follows by restricting to that vertex. A large list or $r$ too close to one makes the last term expensive. In the paper, pairing left and bottom endpoint coordinates of closed rectangles gives at most $n^2$ cliques. The specialized packing and finishing constants require separate proofs.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. There is no demonstrated cover by mutually independent transfer channels with residual oracle guarantees.
