---
name: Reusing nonzero registers for factored computations
does: Evaluate a word dependency graph in space additive in word width and maximum weighted path length.
use_when: A long guessed transcript can be tested by many factors sharing a single history word.
kind: computation-to-proof
field: Space complexity
status: proved
checked: CHECKED by Codex — the interpolation identity, the constant coordinate and the path charge by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Simulating-One-Tape-Time-in-Two-Fifths-Power-Space-September-25-2026/article.pdf §§2–3
found: 2026-12-27
---

## Statement

PROVED. Let $T\ge2$. Take an acyclic graph with polynomially many vertices in $T$, identifiers of $O(\log T)$ bits, and semantic $d$-bit words $v_V$. Allow local leaves, total Boolean word operations of fixed fan-in at most $r$, and factored nodes with children $H,A_1,\dots,A_N$. Write $\bar v=(v,1)$. Require at the true arguments, in characteristic two,
$$\bar v_V=\sum_{Y\in\{0,1\}^g}\overline{G_Y(v_H)}\prod_{i=1}^N P_{Y,i}(v_H,v_{A_i}),\qquad 0\le g\le d.$$
Here $G$ returns a word, $P$ a bit, and both are total. Require polylogarithmic-space navigation and parameter access, and local coordinates computable without recursive word calls in $O(d\,\mathrm{polylog}\, T)$ bits. Supply a polynomial bound $\Delta$ for $d$ and every $(N+1)d$. Weight edges to $A_i$ by $g+1$, all others by one. If $W$ is the largest path weight from the root, evaluation costs $O((1+d+W)\mathrm{polylog}\,T)$ bits plus immutable auxiliary storage, using $\max(3,r+1)$ vector registers over a binary extension field of polynomial size greater than $\Delta$.

## Why it works

PROVED. Implement addition of a scalar multiple of $\bar v_V$ to one register while restoring every other register from arbitrary initial values. Extend each lookup separately homogeneously by summing over Boolean strings $u$ with weight $\prod_{u_j=1}z_j\prod_{u_j=0}(z_*-z_j)$. For degree $D$, evaluate $Q(a+s\bar v)$ at $D+1$ distinct scalars, adding with weights $1/\prod_{t\ne s}(s-t)$ on this grid, and undo each shift. The leading coefficient is $Q(\bar v)$.

CHECKED. The constant lookup must extend as $z_*^d$ per argument. Otherwise the outer degree $(N+1)d$ may disappear. Shift $H$ outside the guess loop. For each guess multiply the $A_i$ factors one at a time, interpolating each at degree $d$ before multiplying. Only array calls suspend the guess. Nested interpolation for ordinary children costs constant many counters per frame.

PROVED. On one writable tape a block of width $b=k^2$ with $k=\lceil T^{1/5}\rceil$ has a choice of offset costing at most $T/b$ crossings by averaging. Use epochs of $b$ visits, rounds of $k$. A guess of the next $k$ controllers is unique when every starting block replays the entire epoch prefix successfully. Entering a starting block takes the path out of that epoch, so only one expensive edge occurs per epoch. Storage up to logs is $b+(1+T/b^2)k$.

## Limits

No useful time bound. The application assumes a fixed deterministic single writable head moving at most one cell per step, fixed many unit-speed read-only heads, and uniform polylog-space initial-symbol access for every displacement through the supplied cap, including speculative calls. It returns control and halt status. I did not audit the hierarchy corollaries.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct estimate. Might reduce scratch space for a finite certificate with unique local replay. Two valid guessed histories contributing even parity already defeat a naive existence test. Such a replay still needs a kernel proof.
- Time versus space simulation for multiple writable tapes (2026-12-27) · ARGUED · Open direction. Check whether each round can still charge at most one long guess per epoch along any path.
