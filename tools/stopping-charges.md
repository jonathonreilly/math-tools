---
name: Two-sided stopping costs for read-once composition
does: Lift a cost-per-disagreement guarantee through arbitrary interleaving and transfer binary couplings to symmetric gates.
use_when: An algorithm may partially explore a child then switch blocks, and zero and one have different costs.
kind: bound
field: Randomized query complexity
status: proved
checked: Codex checked conditional simulation, the OR stopping cases, support weights and equal-child potential identity.
source: Hexagon 2612.05925v1 [Definition 3.1, Lemmas 3.2–6.1 and Theorem 1.1, pp. 3–9](https://hexagonmath.org/pdf/2612.05925v1#page=5)
found: 2026-12-22
---

## Statement

PROVED. For a nonconstant Boolean function couple inputs $X^0,X^1$ of opposite specified outputs. Each bit has positive charges depending on its value. A pair $(A,B)$ is guaranteed if for every deterministic adaptive query tree allowed to stop without answering and reading each coordinate at most once, expected costs on the two sides are at least $Ah,Bh$, respectively, where $h$ is the probability of querying a coordinate of disagreement. For $g(f_1,\ldots,f_m)$ on disjoint blocks, inner guarantees $(a_i,b_i)$ and an outer guarantee $(A,B)$ with those as bit charges give the same composite guarantee. A randomized algorithm with pointwise error $\epsilon<1/2$ then has worst-input expected cost $\ge(1-2\epsilon)\max(A,B)$.

With positive value-independent leaf costs $c_i$, read-once formulas of nonconstant symmetric gates and negations satisfy the bound $(1-2\epsilon)(\sum c_i^p)^{1/p}$, $p=1/\log_2((1+\sqrt{33})/4)$.

## Why it works

Sample the outer pair and independent inner pairs. Simulate each block from its common answers until a disagreement forces a logical query. CHECKED. Fix the logical input and every other block pair. Even an interleaved strategy induces a stopping tree on this block, paying its logical charge times the chance of a query. Sum, average and apply the outer bound. Shared random coins force disagreement with probability at least $1-2\epsilon$ by the union bound.

For OR couple $00$ to $10$ with probability $\rho$ and $01$ otherwise. With child charges $(a,b),(c,d)$ take
$$A=\min(a/\rho,c/(1-\rho)),\quad
B=\min\{b+a(1-\rho)/\rho,\ d+c\rho/(1-\rho),\ \rho b+(1-\rho)d+\min((1-\rho)a,\rho c)\}.$$
The three tests are stopping after one probe on either side or continuing after a miss. Use $\rho=a/(a+c)$ when $d-b\le c$ and $b-d\le a$. If $d-b>c$, scale charges to $c=1$ and take $\rho=x/(1+x)$ for the positive root $x(x+d-b-a)=a$. Swap children for the last case. Complement for AND.

The paper proves that on $a/2\le b\le2a$ and likewise for the second pair, outputs stay in this cone and $\Phi^p$ is superadditive for $\Phi(a,b)=\sqrt{4ab-a^2-b^2}$. The bridge to quadratic forms is Lemma 6.1. With $\lambda=2^{1/p}$ and $u,v>0$ it gives
$$(u^p+v^p)^{2/p}\le u^2+v^2+\tfrac{\lambda}{2}uv\left(1-\tfrac14\left(\tfrac{u-v}{u+v}\right)^2\right).$$
Scale to $u,v=1\pm\sqrt z$. The left side has nonnegative third derivative in $0<z<1$. The quadratic matching both endpoint values and the slope at zero is an upper bound by the sign of $z^2(z-1)$. The proposed right side has the same endpoint values and larger initial slope.

For a symmetric gate changing between weights $t-1,t$, pick any binary tree with $t-1$ AND nodes. Each supported OR has child sum equal to output, each AND one larger. Telescoping forces precisely these two weights. Reverse the sides if needed.

## Limits

Charges for early stops are essential. Disjointness licenses the conditioning. CHECKED at equal children the map is $(2a,b+a/2)$ and the quadratic potential excess over $\lambda^2\Phi^2$ is $(\lambda^2-1)(b-2a/\lambda)^2$ with $\lambda=2^{1/p}$. I did not rederive every rational inequality of §§6–8 or the small-gate table.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. Repeated boundary variables violate the disjoint-block simulation.
- **Read-once query lower bounds (2026-12-22)** Try nonsymmetric gates by testing agreement on the supported pairs, not by a global formula identity. The unrestricted Saks–Wigderson conjecture has counterexamples as discussed in §1.
