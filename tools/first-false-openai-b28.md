---
name: Width reduction by reversing violations
does: Replace wide conjunctions by narrow tests with either a sharp averaged correlation cost or a signed decomposition on each restricted cube.
use_when: The clause count is unaffordable or the test function must be chosen after seeing the restriction.
kind: comparison
field: Boolean circuit complexity
status: proved
checked: CHECKED by Codex by deriving both reverse weights, the residual identity and the finite marker mixture. Earlier source retained from the library, not independently reopened.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Beyond-the-Square-Root-Exponent-for-Depth-Three-Boolean-Circuits-September-23-2026/main.pdf §3, restriction bound. Prior library source https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000150-depth-three-lower-bound/tex/width.tex#L5-L45 (width reduction).
found: 2026-12-26
---

## Statement

Let \(H\) be a Boolean CNF of width at most \(k\) on \(d\) bits. Independently keep each bit live with probability \(p\in(0,1)\), otherwise fix it fairly. For restriction \(R\) use uniform measure on its live cube. Let \(C_b(g)\) be the largest absolute correlation \(|\mathbb E gJ|\) with a CNF indicator of width at most integer \(b\ge1\), including constants. Set
\(F(a)=\sum_{l=b+1}^k\binom kl a^l\).

- CITED · The earlier first-violation bound in the library is
\[
 |\mathbb E gH|\le (1-F(p/(1-p)))^{-1}\mathbb E_R C_b(g_R)
\]
for real \(g\) on the full cube when the tail is below one. The factor is at most 2 if \(b+1\ge\max(2,2ekp/(1-p))\).
- PROVED · The new paper gives, for \(\theta=F(2p/(1-p))<1\), a decomposition of **each** \(H_R\) as a signed sum of width-\(b\) CNF indicators of total absolute mass at most \(W_R\), with \(\mathbb E_R W_R\le1/(1-\theta)\). Thus \(|\mathbb E_z G(z)H_R(z)|\le W_R C_b(G)\) simultaneously for all real \(G\) on that cube. No division by a clause count or assumption on the number of repeats enters the final bound.

## Why it works

CHECKED · For the first bound keep initially narrow clauses and subtract disjoint first failures among wide clauses. Force the unique falsifying pattern of the chosen clause and recurse on earlier clauses, retaining all narrow factors. Drop branches with an earlier forced failure. From the resulting restriction read the first forced failure and undo the step given its newly fixed positions. For \(l\) positions the old-to-new restriction probability ratio is \((2p/(1-p))^l\) and the smaller cube costs \(2^{-l}\) in correlation. Reverse summation costs at most \(F(p/(1-p))\) per step.

PROVED · For the decomposition keep the initially narrow conjunction \(K\). Let \(v_i\) mark violations, \(q=\sum v_i\). At a live assignment let \(a_U\) count violations with at most \(b\) live coordinates outside \(U\). Start at \(U_0=\varnothing\), repeatedly choose a clause with more than \(b\) remaining coordinates and add its live scope to get \(U_h\). On \(K=1,q>0\), distribute the initial unit error over violated clauses as \(v_i/q\). Use
\[
 \frac1q=\frac1{a_{U_h}}-
 \sum_{i\text{ still wide}}\frac{v_i}{q a_{U_h}}
\]
on a violated path. Each nonempty path contributes \(K(-1)^j\prod_{h\le j}v_{i_h}/a_{U_h}\) in addition to \(K\), taken zero when incompatible or the numerator vanishes. Each step removes at least \(b+1\) bits.

CHECKED · On the path cylinder, let \(c_h\ge h\) count already fixed violations after step \(h\). For the remaining narrow clauses at that step substitute the final path pattern. Randomly order these indexed clauses with \(c_h\) markers and require every clause before the first marker. Its expectation is \(c_h/a_{U_h}\). Use independent orders, unit clauses forcing the cylinder, and \(K\). The absolute path cost is \(\prod_h1/c_h\). Complete to a uniform full assignment. Undoing the cylinder probabilities now **costs** \(2^l\) per \(l\) newly pinned bits. In reverse, the last chosen index is among exactly \(c_h\) fixed violations. The reciprocal cancels this branching and the sum over subsets costs at most \(\theta\) per step. Sum the geometric series.

## Limits

The new statement pays a larger tail for per-cube simultaneity. It does not bound \(\mathbb E[W_R C_b(G_R)]\) by a product of averages. On exceptional restrictions with \(|G|\le1\), charge the original correlation at most one directly. Neither route says that the input formula itself usually becomes narrow.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for a discretized defect expansion. First count the distinct forbidden patterns on a plaquette. Continuous violations have no single pinning pattern. Splitting them into indexed binary clauses would still require a product reference and a cutoff-uniform bound on the reweighted test.
