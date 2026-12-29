---
name: Extending alternating columns away from path endpoints
does: Use a capacity inequality to attach two alternating tensors without cancellation from mixed assignments.
use_when: A path gives constituent support but its end blocks use a larger alphabet.
kind: construction
field: Kronecker coefficients
status: proved
checked: Codex checked the marked counts, odd double-column split, endpoint budget and exclusion of mixed terms.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-Tensor-Squares-for-Symmetric-Groups-September-24-2026/main.pdf §§3–4, band criterion, two extra copies and final contraction
found: 2026-12-28
---

## Statement

**PROVED.** For a positive degree \(n\), let \(M\) be largest with \(N_M=M(M+1)/2\le n\) and \(n-N_M\) even. Assume \(M\ge9\), set \(r=(n-N_M)/2,\ b=\lfloor r/2\rfloor,\ s=1+(r\bmod2),\ K=2M-1\). Take the self-transpose partition
\[
 L=(M+b+s-1,M-1+b,M-2,M-3,\ldots,3,2^{b+1},1^s)
\]
where powers mean repetition. For a partition of \(n\) with row lengths \(w_i\) and heights \(h_i\) padded by zeros, its complex Specht type occurs in the diagonal square of \(S^L\) if some integers \(1\le d\le4,\ 0\le q\le8\) satisfy
\[
 \sum_{i\le d}w_i\ge K,\quad dq+7+d\le K,\quad
 \sum_{i\le q}\max(0,\lfloor(h_i-d)/2\rfloor)\ge r .
\]

## Why it works

Mark letters \(3,\ldots,M-1,M+b\) in both layer alphabets. The two largest blocks contain \(M-2,M-3\) marked letters. The remaining counts descend to zero, forcing the triangle of side \(M-2\) by [prefix saturation](forced-sectors.md). **CITED** cyclic support of the smaller staircase from the companion plus branching reduces the problem to putting one supported complement diagram inside the target.

The complement is an odd path of length \(K\) with transposed attachments of shape \((b+s-1,b)\). For one attachment a sign twist and averaging over short columns reduce to repeated symmetric nondegenerate pairs in four letters, with a singleton if \(s=2\). On paired equal columns, orthogonal dual labels force matching permutations and positive factorials. One odd row leaves one unmatched covector, chosen nonzero on the singleton. For two attachments this supplies all shapes of \(2r\) cells with even heights in at most eight columns. Indeed transpose and split each double column of height \(j\le8\) as evenly as possible between the two factors. Alternate the larger halves on odd heights. When \(r\) is odd reserve one \(j=2l+1\) for two equal rotated complements \((2^l,1)\). Littlewood–Richardson addition and undoing the sign twist give the claim.

Fill the last inequality greedily to get decreasing even additions totaling \(2r\) for \(t\le q\) columns. Put \(d\) path cells on each, then fill remaining path columns up to height \(d\) until reaching \(K\). The unextended columns total at least \(7+d\). Order some of them first until first reaching length four, using at most \(3+d\) cells. Put the extended columns next, leaving at least four cells at the end.

**CHECKED.** All path positions in an extended column now see only the small pair alphabet. Order the dual flag with \(d\) path covectors, then all attachment covectors vanishing on that alphabet, then any remaining path ones. The \(d\) positions exhaust the path covectors of their column. Thus only unmixed permutations survive. The contraction factors up to one fixed sign into [the path test](adjugate-path.md) and the attachment test.

## Limits

These are sufficient inequalities. Enlarging endpoint neighborhoods changes the \(7+d\) budget. The separate balance and finite coverage arguments are unnecessary for this criterion. I did not run the two certificate programs.

## Tried on

- **Li's staircase-like universal-square problem (2026-12-28), open as a transfer.** For the prescribed near-staircase, check the marked margins and count clean path positions before attempting a new attachment.
- **Yang–Mills (2026-12-28), no direct use.** A single admissible large-spin letter in an intended low-spin position defeats the annihilation argument. No exact exclusion holds for a generic Wilson expansion.
