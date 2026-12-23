---
name: Affine-plane obstruction to packing rigid sets
does: Construct random translates less likely to be disjoint than independent points despite a small quadratic size budget.
use_when: A packing comparison would replace cubic costs by pair counts or neglect repeated intersections within a common flat.
kind: counterexample
field: Finite geometry and probability
status: proved
checked: Codex checked the conditional occupancy estimate, comparison of successive ratios and parameter example by hand.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000108-short-proof-mirror-theorem/short-proof-mirror-theorem.pdf §5.1, Theorem 5.3, pp. 12–13
found: 2026-12-22
---

## Statement

**PROVED** (Theorem 5.3 in translate notation). Let $N=2^n$, $q\ge64$ a power of two with $q^2\le N$. For a multiple $p=kq$ satisfying
$$
 \max(20N/q^2,4\sqrt N)\le p\le N/(2q),
$$
there are $k$ fixed $q$-point subgroups of the additive group $\mathbb F_2^n$, repetitions allowed, whose independent uniform translates are disjoint with probability at most
$$
 \exp[-q p^3/(50N^2)]\,(N)_{\underline p}/N^p .
$$
Here the last factor is the no-collision probability for $p$ independent points.

## Why it works

**CHECKED**. Partition the ambient group into $h=N/q^2$ cosets of a subgroup identified with $\mathbb F_q^2$. Choose each direction uniformly from its $q+1$ lines through zero and translate independently. Distinct directions in the same plane necessarily intersect. Let $Z_t$ denote the probability of disjointness for $t$ draws. Conditional on disjointness, fix the other $t-1$ lines. A redraw avoids them with probability at least $1-x$, $x=t/h$, and avoids them while sharing a plane with probability at most $x/(q+1)$. Since $x\le1/2$, the conditional sharing probability is at most $1/q$. Thus at least $t(1-1/q)$ planes are occupied in expectation, giving
$Z_{t+1}/Z_t\le 1-x(1-2/q)$.

For $J_t=(N)_{\underline{tq}}/N^{tq}$, put $y=x+1/h$. Then $J_{t+1}/J_t\ge(1-y/q)^q\ge e^{-y-y/(2q)}$. Expanding the upper log to second order gives a log-ratio difference at most $2.5x/q+1.01/h-0.469x^2$. Put $X=k/h$. The assumptions imply $k\ge32,\ X\ge20/q,\ X^2\ge16/h$. Summing the arithmetic progression and its squares gives
$$
 \log(Z_k/J_k)\le k(1.25X/q+1.01/h-0.149X^2)\le-kX^2/50.
$$
Averaging fixes the directions. No independence after conditioning on disjointness was assumed.

## Limits

**CHECKED**. Take $N=q^6,\ p=20q^4$. The cubic sum is $20N$, whereas the sum of sizes to any fixed power below three is $o(N)$. This shows the exponent obstruction, without pinning down the best constant in [greedy packing](greedy-packing.md). The intersections here are structured by a common finite plane.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, no direct application. This challenges proposed independent placement bounds for rigid defects. First look for different orientations forced to meet inside one cell. Without such an incidence structure the example gives no obstruction for the Wilson measure.
