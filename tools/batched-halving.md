---
name: Batched support reduction for convex sequences
does: Halve support repeatedly at a cost with a fixed exponent of the rank.
use_when: Objects persist on intervals, allow links and have bounded simultaneous occupancy.
kind: multiscale
field: Polyhedral combinatorics
status: proved
checked: Codex checked the per-level activity budget, the two-window recurrence and support conversion.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000219-polyhedron-diameter-bound/polyhedron-diameter-bound.pdf (pp. 2–4 and 12–15, Proposition 2.5, Lemmas 8.2–8.3)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(K_1,\ldots,K_t\) be nonempty down-sets on \(n\ge1\) elements, each face of size at most \(d\ge1\). Assume for every face that its occurrence indices form an interval, possibly empty. For integral \(r\ge1\) put
\[
 M=(2^{6r+49}r^6)^{5r}d^5 .
\]
If \(t\ge M\), there is a consecutive interval of length at least \(t/M\) and a face \(T\) present throughout, such that the union of the links of \(T\) there has at most \(n/2^r\) singleton faces. A link consists of sets disjoint from \(T\) whose union with \(T\) is a face. Repetitions are allowed. If maximal faces never repeat across indices, iterating bounds length by \(M^{\lfloor\log_2(n)/r\rfloor+1}\).

## Why it works

**PROVED.** Use the [two-family dichotomy](common-links.md). Put \(N=5r,\ \rho=1/(64r4^r),\ \ell=\ln(4/\rho),\ q=(2d\ell/\rho)^{1/r},\ h_j=q^j/n,\ P=256rN\ell q/\rho^3\). Partition elements into levels \(0,\ldots,r\). Require the log partition function of the current union at activity \(h_j\) on level \(W_j\) to be at most \(\epsilon h_j n\). Start all at level \(r\), \(\epsilon=\rho\), by multiplying activities by \(\rho/4\) and charging \(d\ell\) to undo this.

In a round take end windows of length \(\lfloor t/(2P+2)\rfloor\) for the current length \(t\). At level \(j>0\) apply the dichotomy at \(h_{j-1}\), excluding elements with less than half their initial activity left. If a common face occurs, it persists between windows. Pass to its link there and discard the windows. A step removes activity at least \(\rho^4h_j n/(128\ell q)\), paying for half of it from the log partition function. Each level can lose at most \(2\epsilon h_j n\), hence at most \(P\) steps in all.

**CHECKED.** At most \(4\epsilon n\) elements per level are excluded. Once every level splits, each end can demote its own cheap part one level. By subadditivity the new tolerance is \(\epsilon+\rho\). With \(U=\sum_{j>0}2^j|W_j|\), the better end gives \(U'\le3U/4+2^{r+1}\epsilon n\), since each demoted element saves at least half its weight. Repeat \(N\) times. The geometric sum gives \(U\le(13/8)n2^{-r}\). Positive levels then contain at most \((13/16)n2^{-r}\) elements. If \(a\) singletons survive at zero, \(\log(1+a/n)\ge a/(2n)\) bounds them by \((3/32)n2^{-r}\).

## Limits

Each round keeps at least \(1/(4P+4)\) of the current length while long enough. The displayed \(M\) bounds \((4P+4)^N\). I did not replay the source's Lean files or the reduction from general polyhedra. Support persistence of individual vertices alone is insufficient. The proof needs persistence of entire faces.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, failed for unrestricted scale histories.** A polymer absent at one scale can return after blocking. Exhibit a single such reappearance to invalidate interval persistence. Even with persistence, fixed support reduction costs a power of rank, which may depend on the cutoff.
- **Layer-system diameter exponent (2026-12-22), ARGUED, open in §5.** Quantify the cost of exceptional elements more sharply before trying to improve the square root of the log rank.
