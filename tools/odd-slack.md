---
name: Recycling odd cut slack in matching rounds
does: Advance the denominator of a fractional matching by two while biasing the next draw toward missed edges.
use_when: An integral numerator has fixed parity on every odd cut and tight cuts force exact behavior.
kind: counting
field: Extremal graph theory
status: proved
checked: Codex checked the invariant, the weighted product and its iteration by hand.
source: https://arxiv.org/pdf/2612.35967v1 §2 Lemmas 4–5 and proof of Thm. 1, pp. 3–6
found: 2026-12-26
---

## Statement

PROVED mechanism. Let $G$ be a finite simple bridgeless cubic graph, $p$ a positive odd integer and $z$ a fractional perfect matching. This means nonnegative weights of vertex sum one with $z(K)\ge1$ on cuts of odd vertex sets. Suppose $pz(K)$ is odd integral on each such cut. Draw a perfect matching $N$ from any distribution of marginals $z$. For every outcome of positive probability
$$
z'=\frac{pz+\mathbf 1_E-\mathbf 1_N}{p+2}
$$
is another fractional perfect matching satisfying the same invariant with $p+2$.

For $r\ge2$ integral, if no cut of size $5,7,\ldots,2r-1$ separates two sides each containing a cycle, three perfect matchings can miss at most
$$
\frac23\,\frac{r+1}{2r+1}\,\frac{r+2}{2r+3}
$$
of any prescribed nonnegative total edge weight (with positive total).

## Why it works

CHECKED. The new vertex numerator is $p+2$. On an odd cut the increment $|K\setminus N|$ is even. Either the old numerator was already at least $p+2$, or the old marginal sum was one. In the latter case every supported matching hits that cut once since each hits at least once. The increment is then at least two. CITED. Edmonds' theorem supplies each distribution.

Start with constant $1/3$ marginals and draw $N_1$. For $p=2r+1$ take second-round numerator one on $N_1$ and $r$ elsewhere. Three-cuts are tight in the first round. Cuts of size at least $p$ pay for themselves. For any other odd cut one side is a forest. Subtract the vertex equations on its two color classes to obtain a signed boundary sum of absolute value at least one. The numerator is odd since the missed part of the cut has even size. Apply the update after drawing $N_2$. An edge missed so far has third numerator $r+1$. Multiply the conditional miss probabilities and average the prescribed weights.

## Limits

CHECKED extension. Repeat the update to obtain a further factor $(r+j+1)/(2r+1+2j)$ for round $2+j$, $j\ge2$. The positive bound does not force zero defect for an arbitrary graph at any fixed round. Dropping parity can leave a numerator short by one.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A Wilson counterpart needs integral slack and a positive decomposition forcing every tight constraint on every sampled configuration. Character expansion coefficients alone do not supply this.
- Three-matching $4/5$ conjecture (2026-12-26). ARGUED. At $r=3$ the covered fraction $149/189$ is still too small. The first difficult test is a cycle-separating five-cut swallowed by the first matching. The larger starting denominator fails there.
