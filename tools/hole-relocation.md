---
name: Normalized hole relocation and simultaneous edge inflation
does: Control every even deletion ratio from two-hole row maxima and bottleneck strengths.
use_when: Alternating paths transport defects along strong edges but local comparison factors would multiply.
kind: counting
field: Weighted perfect matchings
status: proved
checked: CHECKED by Codex for the overlay cases and the four-to-many-hole bootstrap
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Fully-Polynomial-Randomized-Approximation-Scheme-for-Perfect-Matchings-in-General-Graphs-September-23-2026/main.pdf §3, logical hole bound and relocation along a strong path
found: 2026-12-22
---

## Statement

PROVED · On a complete graph of even order $n\ge2$ give each edge a positive weight $\lambda_{ij}$. Write $Z$ for the perfect-matching sum with multiplicative weights, $Z(\varnothing)=1,\ g(U)=Z(V\setminus U)/Z(V)$, $r_i=\max_{j\ne i}g(\{i,j\})$. Assume $1/4\le r_i\le1$ for all $i$. Let $B_{ij}$ be the largest minimum edge weight on an $i,j$ path, floored at one. For even $U$ and any pairing $Q$ of it,
$$
 g(U)\prod_{ij\in Q}B_{ij}\le2[10^8(n+1)^4]^{|U|/2}.
$$

## Why it works

PROVED · Freeze $B$ and interpolate to $\lambda+tB/D_0$, $D_0=10^8(n+1)^4$. While $1/8\le r_i(t)\le4$, four-hole ratios are at most $48$ by switching from one hole to its partner in an overlay with a full matching. For two or four holes $S$ move $a\in S$ toward another along a path of strength $B>8$.

CHECKED · For a nonhole next vertex $z$, choose $p$ attaining $r_z$. Since $g(az)\le1/B$, $p\ne a$. Overlay a matching missing $S$ with one missing $z,p$. The path from $a$ ending at $z$ costs at most $r_a g(S-a+z)$ after switching. If it ends at $p$ or another hole, one can insert $az$ in the second layer, gaining $B$. These cases cost at most $(48+3\cdot16)/B$ together. Invert by removing the added edge where applicable and switching back. Divide by $r_a r_z$ to get
$$
 g(S)/r_a\le g(S-a+z)/r_z+6144/B.
$$
At a hole neighbor fill directly at cost $32/B$ after normalization. Thus $B_{ij}g(S)\le10^5n$ for $i,j\in S$, also for $B\le8$.

Differentiate $\log Z$ and $g(xy)$ in $t$. The two- and four-hole sums give $0\le(\log Z)'\le10^{-3}$ and $-10^{-3}g(xy)\le g'(xy)\le10^{-3}$. Hence there is no first exit from the wider row bounds. Inflation is below two. Insert the specified pairing using only the distinguished added edges to finish.

## Limits

ARGUED · The polynomial cost is per pair. Holding the original bottleneck matrix fixed is essential to this interpolation. I did not check the later path subdivision transfer.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · Failed as a direct substitution. A spin-network defect can branch and its recoupling terms can have signs. First test whether a two-defect transport has a positive reversible overlay and bounded local row normalizers. Even the displayed linear path loss would grow at fixed physical length.
