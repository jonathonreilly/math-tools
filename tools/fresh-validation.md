---
name: Upgrading a biased seed by two fresh incidence tests
does: Use a partial cover on one side to recover almost all of both sparse supports in small visible domains.
use_when: A predictor captures an uncontrolled fraction of the right size and later stages need pointwise bounds on who gets lost.
kind: construction
field: Combinatorics and information theory
status: proved
checked: Codex derived explicit constants using only two variance bounds and checked the conditional sampling law.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-Logarithmic-Exponents-for-Fixed-Off-Diagonal-Ramsey-Numbers-September-24-2026/paper.pdf (§3, fresh validation and law of the produced test) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-Logarithmic-Exponents-for-Fixed-Off-Diagonal-Ramsey-Numbers-September-24-2026/build/sections/02-geometry.tex#L80-L202
found: 2026-12-28
---

## Statement

PROVED for projective pairs. CHECKED general form. In a known finite bipartite graph let \(S\subset U,\ T\subset V\) be nonempty hidden supports in visible domains. For each nonempty set \(X\) on either side put \(p_X(y)=|N(y)\cap X|/|X|\). Assume on both sides
\[
 \sum_y(p_X(y)-p)^2\le A/|X|,\qquad 0<p\le1,\quad A\ge0.
\]
Given \(W\subseteq U\) visible with \(|W\cap S|\ge c|S|,\ 0<c\le1\), and \(0<\delta\le1/4\), assume the edge density on \(S\times T\) is at most \(p\delta\min(c,1-\delta)/80\). Then two sample rows specify subsets \(V'\subseteq V,\ U'\subseteq U\) retaining at least \(1-\delta\) of the respective hidden supports, with
\[
 |V'|\le |T|+4A/(p^2 c|S|),\qquad
 |U'|\le |S|+4A/(p^2(1-\delta)|T|).
\]
Each row specifies a test on the opposite side. For a test on domain \(V\) with target \(T\), use \(h=\lceil(16/p)\log(20|V|/|T|)\rceil\) independent draws with replacement on the source side. Retain candidates with **fewer** than \(hp/4\) neighbors among the draws, counting repetitions. Reverse sides for the second test.

## Why it works

CHECKED. First draw from \(X=W\cap S\). At most \(4A/(p^2|X|)\) opposite vertices have \(p_X(y)<p/2\). Every other candidate passes with probability at most \(\exp(-hp/16)\) by a binomial lower tail. The expected number of ordinary passes is at most \(|T|/20\). The probability of rejecting a fixed \(y\) is at most \(4p_X(y)/p\) by Markov. Averaged over \(T\) this is at most \(\delta/20\). A second use of Markov on both counts gives simultaneous success with probability at least .9. Now draw independently from \(X'=V'\cap T\), which has size at least \((1-\delta)|T|\), and test the **original** \(U\). This recovers even points missed by \(W\).

For a public description propose iid rows in a visible source domain \(D\) containing the hidden source \(X\). Take the first lying entirely in \(X\) that achieves both goals. With \(M\) proposals failure is at most \(\exp[-.9M(|X|/|D|)^h]\). Send the index in \(\lceil\log_2(M+1)\rceil\) bits including a failure symbol, with lengths and cutoffs agreed separately. Conditional on production the row law is bounded by \(10/9\) times the ideal row law by a geometric sum. This gives a pointwise rejection bound \(40p_X(y)/(9p)\) before conditioning on later success.

## Limits

A large proposal ratio costs exponentially many trials. A subsequent restriction to successful descendants can bias the rejection probabilities. Fresh proposals are needed after a data-dependent domain change. The variance assumption can instead be required just for all possible hidden sources at the two stages.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. A sparse boundary incidence graph would need a two-sided variance estimate for every possible restricted support. Candidate counts alone miss the trace weights.
- Off-diagonal Ramsey numbers (2026-12-28) — PROVED application. In projective dimension \(j\) over \(q\) elements take \(A=q^{j-1}\) and \(p=(q^j-1)/(q^{j+1}-1)\) by counting common incident hyperplanes. The support product upper bound \(O(q^{j+1})\) puts the two additive sizes on the same scale as the reciprocal caps. Apply after [Poisson prediction](poisson-pencil.md) and before [tree compression](split-caps.md). The paper uses a slightly different numerical threshold.
