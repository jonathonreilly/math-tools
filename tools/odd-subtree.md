---
name: Odd terms force a binary subtree or a smoothed singleton
does: Convert a root sign difference into a high multilinear degree requirement unless a private random shift suppresses a coefficient.
use_when: Nested sign mixtures have shared sibling offsets that forbid ordinary independent-child estimates.
kind: counting
field: Probability and likelihood expansions
status: proved
checked: CHECKED here by parity induction, Fourier decay and direct joint summation. Not checked for every layout, initial defect or asymptotic scale margin.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/quantitative-lower-bounds-for-trace-reconstruction-September-24-2026/paper.pdf §5 Signed binomial smoothing, §§6–7 relative labels, singleton roles and forced subtree
found: 2026-12-22
---

## Statement

PROVED · Here is the coefficient argument independent of the paper's level schedule. Take a finite rooted tree with all leaves at depth \(b\ge1\). The root type is \(t=\pm1\). A child with integer relative argument \(x\) receives type \(1-\chi(x)+\sigma(x)t\) from a parent of type \(t\), where \(\chi=1_{[0,L-1]\cap\mathbb Z}\), \(|\sigma|=\chi\). For a set of leaves \(S\) form the expected product of their negative-type indicators and subtract its value for the other root sign. Random arguments are common to the two evaluations and fixed during expansion.

At the bottom expand each selected factor as \((\chi-\sigma t)/2\). Higher up reduce powers by \(t^2=1\). For an odd child term expand the type into \(1,-\chi,\sigma t\). Call the last two choices active, and count all selected bottom factors as active. Every surviving expansion term either has an odd vertex with just one active child, necessarily signed, or contains a complete binary subtree of height \(b\) ending in selected leaves. In the latter case \(|S|\ge2^b\).

PROVED · Suppose at a singleton the signed argument has an independent translated or reflected fair binomial shift with \(g\ge1\) trials conditional on all other factors and the translation. For integer \(s\ge1\), \(\sum_x\sigma(x)z^x=\prod_{j=0}^{s-1}(1-z^{2^j})\), \(L=2^s\), its conditional contribution in absolute value is at most \(e^{O((s+1)^2)}g^{-(s+1)/2}\) before counting terms.

## Why it works

CHECKED · Subtraction keeps only odd root powers. Every higher active child came from an odd term. At each selected odd vertex without a singleton choose two active children, even if only one signed factor occurs there. Repeat on disjoint descendants. A singleton gives Fourier factors bounded by \(2^{s(s-1)/2}|\theta|^s e^{-cg\theta^2}\) for \(|\theta|\le\pi\), which integrate to the stated bound.

PROVED · For surviving branches retain the shared shift. CHECKED · For independent integer \(V,H_1,H_2\), put \(A(z_1,z_2)=\mathbb E\prod_{i=1}^2\chi(z_i+V+H_i)\). Summation gives \(\|A\|_1=L^2\). Fix \(V\) and pay \(L\sup_x P(H_2=x)\) for one sibling, then average the other over \(V\). Thus
\[
 \sum A^2\le L^4 \big(\sup_x P(H_2=x)\big)\big(\sup_x P(V=x)\big).
\]
For each anchor there are fewer than \(L\) choices of a distinct larger active sibling, giving at most \(L^2\) extra per pair of anchors. Apply bounds only after fixing the actual sibling identities, summing from the leaves up. This preserves the common shift's gain.

## Limits

The private shift must affect only its own relative factors. Conditioning on a successful layout first can invalidate that independence. A degree bound on its own says nothing about the sum over labels. The paper controls that sum and high-degree tails separately under its specific estimates.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worth trying for an exchange-odd two-copy slab expansion. The first test is a single surviving branch after integrating gauge frames. If it can carry an invariant odd observable without suppression, branching alone cannot give a gap. A difference of traces on two copies is already such an odd invariant, so one needs a separate dynamical estimate. Open.
- Reconstruction on trees (2026-12-22) · ARGUED · In a broadcast model with hidden sibling permutations, isolate the linear transmission term and test whether all remaining odd terms incur repeated branching. Untested.
