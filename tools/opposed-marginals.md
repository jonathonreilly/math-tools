---
name: Opposite perturbations of successive matching marginals
does: Exploit a zero-sum direction twice to gain a sign-independent quadratic improvement in coverage.
use_when: Two rounds can be sampled from polytopes and a tight constraint in round one controls every possible second input.
kind: counting
field: Extremal graph theory
status: proved
checked: Codex checked all odd-cut cases, the linear coefficient and the dimension-to-energy bound. Jet.opposed also checks the scalar identity in Lean.
source: https://arxiv.org/pdf/2612.35967v1 §3 Eq. (3)–(4), Lemma 8 and §4 Lemma 13, pp. 6–9, 14–15
found: 2026-12-26
---

## Statement

PROVED. Let $G$ be a finite simple cyclically 4-edge-connected cubic graph on $n$ vertices (no cut of fewer than four edges has cycles on both sides), with perfect matching $N_1$. Suppose $|h_e|\le1$, every vertex sum of $h$ vanishes, $h(N_1)\le0$ and $h(K)\le0$ on every cut contained in $N_1$, with equality for size five. Here $h(B)=\sum_{e\in B}h_e$. Then two further perfect matchings leave at most
$$
12n/35+(19/1225)h(N_1)-(2/1225)\sum_{e\notin N_1}h_e^2
$$
edges uncovered by the triple. One available direction has sum of squares outside $N_1$ at least $d/2$, where $d$ is the number of loops and redundant parallel edges after contracting each complementary cycle and retaining $N_1$ (keep one per nonloop class).

## Why it works

CHECKED. With $u_i=1-1_{N_i}$, sample $N_2$, then $N_3$, with marginals
$$
x_2=(1+u_1)/5+2h/35,\qquad
x_3=(1+3u_1/2+u_2/2)/7-h/35 .
$$
CITED. Edmonds' matching polytope requires nonnegativity, unit vertex sums and odd cuts of weight at least one. Three-cuts isolate vertices. For $x_2$ each edge weighs at least $1/7$. A five-cut outside the contained case has $u_1(K)\ge2$ by parity. For $x_3$ an uncontained odd cut of size $k\ge5$ gets at least $(k+3)/7-k/35$. Contained cuts get at least $k/7$, and a contained five-cut has $x_2(K)=1$, forcing every sampled matching in the support to use exactly one edge. Thus $u_2(K)=4$, just enough.

The miss probability on a remaining edge is $(3/5-2h_e/35)(4/7+h_e/35)$. Sum and use total sum zero. For the direction, impose zero sums on nonloop classes and at vertices. Nullity is at least $d$. A vertex of the intersection with the unit cube saturates at least $d$ coordinates. At each vertex of the graph the saturated count is at most twice the sum of the two nonmatching squares by zero sum. Double count and flip sign if needed.

## Limits

The gain may vanish if $d=0$. The paper also builds alternating directions on paired odd cycles and proves a uniform estimate via five-cut structure. I did not verify that entire decomposition or the computer examples.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Open only as a comparison idea. Seek two opposite tangent changes to positive conditional laws on adjacent slabs. Test that the second miss probability is independent of the entire first configuration conditional on a miss. Without this feature a correlation term can cost the square gain. No such representation established for Wilson weights.
- Berge–Fulkerson conjecture (2026-12-26). ARGUED. Try to extend the conditionally tight cut constraints through six rounds. A cut with insufficient residual multiplicity kills that extension. Untested.
