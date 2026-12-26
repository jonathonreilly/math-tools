---
name: Linear cost for isolated runs of empty annuli
does: Convert a uniform empty-annulus bound and local dyadic bounds into an exterior mass estimate linear in the number of sources.
use_when: Nested clusters have arbitrarily large gaps in scale and a per-shell charge would diverge.
kind: multiscale
field: Molecular screening
status: proved
checked: Codex checked the packing window, separation margins and infinite-run limit. The quantum estimate on a whole void is an input here.
source: OpenAI math, [§6, shell estimate and exterior count](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-excess-charge-for-Coulomb-molecules-and-the-outer-radius-of-neutral-atoms-September-24-2026/build/sections/06-molecular-voids.tex#L277-L503)
found: 2026-12-22
---

## Statement

**PROVED · Geometric part.** Let $S\subset\mathbb R^3$ consist of $M\ge1$ distinct points, $d(x)=\operatorname{dist}(x,S)$, and $\mu$ be a positive Borel measure. Let $U=2^{j_0}$. Assume
1. For every $c\in S,\ u=2^j\ge U$, the part of $u\le d(x)<2u$ in $B(c,3u)$ has mass at most $A$.
2. For $c\in S,\ t\ge U/2,\ T/t=2^J,\ J\ge1$, whenever every source is either within $t/100$ of $c$ or farther than $100T$, the **whole** annulus $t\le|x-c|<T$ has mass at most $B$.

Put $K=22(1+2000\cdot2^{12})^3$. Then
$$
 \mu\{d\ge U\}\le A K(M-1)+B[M+K(M-1)].
$$

## Why it works

**CHECKED.** Starting with all points at a sufficiently fine level, take nested maximal $2^l$-separated subsets $P_l$ of the preceding set. Each deleted point takes a surviving parent within $2^l$. At level $j$, assign a nearest source's ancestor $c\in P_{j-12}$ to each point in the dyad. Accumulated displacement is $<\epsilon u,\ \epsilon=2^{-11}$.

If $c$ has a distinct representative within $1000u$, charge the pair $(j,c)$ to the first removal of either endpoint. Its level $r$ satisfies $j-12<r\le j+10$. At each possible $j$, packing around the removed endpoint bounds the number charged by $(1+2000\cdot2^{12})^3$. Otherwise every source is closer than $\epsilon u$ or beyond $(1000-\epsilon)u$. It cannot switch alternatives in consecutive isolated levels. For a run $a,\ldots,b$ use $t=2^{a-1},T=4\cdot2^b$ in hypothesis 2. Take increasing finite prefixes for infinite runs. Each center has at most one more run than crowded levels.

## Limits

**CHECKED.** The constant is large. Even one source refutes a version with only a per-shell bound, by putting unit mass in every dyad. **PROVED** in the paper for the electron count via a weighted field inequality controlling products with all earlier shells. Nearby pairs are charged to expected neighboring counts under a size-biased law, which closes a quadratic bound on the total count. I did not check that field inequality.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** On a spatial slice try the cover with rough blocks as sources. Test one isolated block over a growing scale ratio first. A nonzero fixed cost per dyad kills hypothesis 2. A torus needs a separate terminal scale, and source count itself must have a physical bound.
- **ARGUED · Molecular ionization energy bounds (2026-12-22), untested.** Try weighted counts around separated nuclear clusters. Check the isolated annulus estimate for the energy weight before summing over clusters.
