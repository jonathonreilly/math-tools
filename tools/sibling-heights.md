---
name: Amplification by sibling span constraints
does: Convert a bounded total descent along a turning tree into many disjoint small-window estimates.
use_when: Repeated decompositions create exponentially many records but the remaining height variables can be integrated uniformly.
kind: multiscale
field: Geometric probability
status: proved
checked: Codex rederived the sibling inequality, counted disjoint constrained pairs and checked the witness summation. Lean checked the retreat-child inequality in integer units. The estimates for deep returns and marked bridge turns remain paper inputs.
source: 237.04 trial trees and witnesses https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/07_slow.tex#L288-L432 · 237.04 integrating the middle lengths in height https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/07_slow.tex#L637-L717 · 237.04 sibling gains and amplification https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/07_slow.tex#L799-L920
found: 2026-12-22
---

## Statement

**PROVED** in the turning-chain argument. **CHECKED** sufficient abstract version. Consider an ordered ternary tree with \(k\) internal nodes, \(N=2k+1\) leaves and at most \(p\) terminal internal nodes (having no internal child), \(p\) fixed. Each span is nonnegative, at most the parent span, the root span is at most \(2r\), and \(h=a-d+c\) at each split in chronological order. Assume \(r\ge\sqrt k\). At most \(O_p(1)\) leaves are exceptional. For every other leaf of type M, its span equals \(z+j\) up to bounded error, with residual variable \(j\) integrated against a nonnegative kernel of mass \(\le C\) and mass \(\le C(w/r)^\alpha\) in every interval of width \(w\ge1\), \(0<\alpha<1\). After fixing end data the residual kernels factor in an upper bound. All other ordinary leaves have type Z.

Suppose the remaining end integrals, uniformly after those middle integrations, are bounded by a baseline \(B\) times
\[
 V^k (k+1)^{\delta\alpha(G-D)},\qquad 0<\delta<1/160,\quad V\ge1,
\]
where \(G\) counts good–good consecutive turns, \(D\) bad–bad turns, both ends of Z are bad and at most \(O_p(1)\) turns are omitted. Mixed turns cost one. Allow \(C_p^k\) discrete records. Then for some \(b=b(\delta,\alpha)>0\) the mass obeys
\(B(C'_p V)^k(k+1)^{-bk}\).

## Why it works

**CHECKED** The internal tree has at most \(p-1\) branch points, hence \(O(p)\) chains of nodes with one continuing child. On each chain the total decrease is at most \(2r\), so only \(O(\sqrt k)\) drops exceed \(r/\sqrt k\). At every other unary split the sibling leaves differ by at most this much. For continuing \(a\) the difference is \(c-d=h-a\). For continuing \(d\), both \(a,c\in[d,h]\). These disjoint pairs cover all but \(O_p(1+\sqrt k)\) leaves.

If at least \(N/10\) are M, at least \(N/40\) pairs contain one for large \(k\). Sum that middle in the window fixed by its partner, then integrate any partner middle freely. The factor \((k+1)^{-\alpha N/80}\) beats even \(G=N\). One may sum over all choices of constrained pairs at exponential cost before integration. Otherwise at least \(4N/5-O_p(1)\) turns join two Z leaves and \(G\le N/10+O_p(1)\). This gives the gain in both cases.

**PROVED** For critical walks the normalized middle kernel is \(r^{-\alpha}B_j\mathbf1_{0\le j\le Cr}\), \(B_j\lesssim(1+j)^{\alpha-1}\), \(\alpha=3/4\). An M piece has disjoint stopped ends. A Z piece shares one jump. The joint probe estimate and a return bound reduce \(V\) to a fixed power of \(1+\log\log H\), at ambient scale \(H\). A chain of \(\lceil\log H\rceil\) expansions then beats every polynomial. In a shorter tree, \(p\) incomparable long leaves instead pay \(H^{-p\epsilon}\). Summing the remaining factors through \(p\lceil\log H\rceil\) costs \(H^{o(1)}\) since the maximum log cost is \(O_p(V^{1/b})=o(\log H)\).

To see why these two witnesses suffice, expand down to root span divided by \(U\) or depth \(\lceil\log H\rceil\). Prune pieces obeying the length cap \(H^\epsilon(1+s)^{4/3}\) at their span \(s\). Without either witness, at most \(1+3p\lceil\log H\rceil\) pruned pieces contribute and fewer than \(p\) long terminals need induction at span below the root span divided by \(U\). Taking \(pU^{-4/3}<1/4\) gives the cap with \(2\epsilon\) instead, for roots above a growing minimum scale with the small-scale base case supplied separately. This implication holds for every realization of the random cuts, so averaging costs no probability denominator.

## Limits

A bound on the marginal height of each leaf is insufficient. The window cost must hold for every fixed partner and shifted interval after exposing the ends. A factor \((\log H)^C\) per turn may overwhelm the gain. The tree argument uses a bounded number of terminal branches.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For a cluster expansion with many nested crossings, first check for an additive signed span and a conditional width estimate even after fixing boundary flux. A delta function at the prescribed span kills the method. The Wilson trace currently provides neither input here.
