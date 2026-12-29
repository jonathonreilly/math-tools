---
name: Splitting the description cost of two reciprocal domains
does: Replace a long history by a binary tree whose child description costs nearly sum to the parent cost.
use_when: Each pivot can shrink either side of a pair of candidate domains and different children need opposite restrictions.
kind: local-to-global
field: Combinatorial information theory
status: proved
checked: Codex checked the positive-part potential, selection bias and loss accounting by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Sharp-Logarithmic-Exponent-of-r-5-t-September-24-2026/paper.pdf (Tree compression, validation and context cost) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Sharp-Logarithmic-Exponent-of-r-5-t-September-24-2026/build/compression-tree.tex#L21-L110
found: 2026-12-28
---

## Statement

PROVED in the flag construction. CHECKED deterministic form of the calculation in [the same section](https://github.com/openai/math/blob/25d68c071b/preprints/The-Sharp-Logarithmic-Exponent-of-r-5-t-September-24-2026/build/compression-tree.tex#L244-L298). A rooted binary tree has \(w\) active nodes in at most \(h\) levels. At each node two nonempty finite domains \(U,V\) contain supports of sizes \(a,b\) with \(ab\ge R e^{-k}\), fixed \(R>0,k\ge0\). Produce subdomains \(U',V'\) with sizes at most \(CR/b,CR/a\) respectively, \(C\ge1\). Children inherit \((U',V)\) and \((U,V')\) or smaller nonempty domains. Write \(G=\log(|U||V|/R)\), \(d=\log(|U|/a)+\log(|V|/b)\).

If the cost at a node is at most \(A(d+P)\), \(A,P\ge0\), total cost is at most
\[
 A\{h[G_{\rm root}^++w(k+2\log C)]+w(k+P)\}.
\]
Tree headers and retained counts are additional unless included in \(P\).

## Why it works

The left child's positive potential is at most \(\log(|V|/b)+\log C\), the right's at most \(\log(|U|/a)+\log C\). Their sum is at most \(G^++k+2\log C\). Each ancestor injects this extra allowance at most once in the accounting for any given depth. Sum \(d\le G^++k\) by levels.

PROVED use. Pivot in chronological order, always splitting near the median. A public table reconstructs each accepted row by index. If the row first has to lie in a hidden source and then pass a test of conditional probability at least .9, the first accepted row before a fixed cutoff, given production, has density at most \(10/9\) against the source row law. Sum the geometric series to see this. Bound exclusions with fresh tables before any descendant success is imposed. Failed pivots lose their subtrees. Starting from known root domains makes the new message independent of the need to transmit old histories.

## Limits

The bound pays nothing for retaining enough targets. That needs separate pointwise rejection estimates. A biased first-stage capture is insufficient for validation. I did not audit all retention constants or the iteration to the Ramsey exponent.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Compression of candidate counts cannot certify spectral suppression without a weight comparison. The first check would be reciprocal size bounds for opposite boundary labels at fixed physical depth.
- Off-diagonal Ramsey numbers (2026-12-28) — ARGUED, open for sharp asymptotics. Test the depth factor against the entropy surplus at the desired tuple length.
