---
name: One-level delay for simultaneous selectors
does: Capture one member at all scales and round a fractional containment cover with constant density loss.
use_when: Witness sizes vary and choosing a different witness at every scale destroys the argument.
kind: multiscale
field: Probabilistic combinatorics
status: proved
checked: Author of this entry checked maximal truncation, the inverse encoding and both expectation bounds by hand.
source: §2 selector theorem https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-and-fractional-expectation-thresholds-are-equivalent-September-23-2026/build/source/sections/selector.tex#L18-L364 | §3 rounding https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integral-and-fractional-expectation-thresholds-are-equivalent-September-23-2026/build/source/sections/rounding.tex#L16-L126
found: 2026-12-22
---

## Statement

**PROVED.** Let \(F\) be a nonempty family of nonempty subsets of a finite \(X\). A cover is a collection of sets, one contained in each member of \(F\). If every cover costs more than \(1/2\) at \(0<p\le1\) (each generator costs \(p^{|S|}\)), assign any probability \(\lambda_H\) supported on each \(H\in F\). For integer \(s\ge0\) with \(\sum_{i=1}^s256^ip\le1/2\), color sites independently with probabilities \(\pi_i=256^ip\) for \(1\le i\le s\) and the remainder on \(s+1\). With probability at least \(9/10\), **one** \(H\) has \(\lambda_H\{a\le i\}\ge1-2^{-i}\) for all \(1\le i\le s\).

**PROVED.** For \(0<r\le1\), if \(0\le g(S)\le1\), \(\sum_{S\subseteq H}g(S)\ge1\) for every \(H\) and \(\sum_S g(S)r^{|S|}\le1/2\), there is a cover costing at most \(1/2\) at \(r/(25\cdot512^4)\). The paper states the threshold form for increasing families. Taking upward closure leaves the covering problem unchanged.

## Why it works

**PROVED.** For a failing coloring \(a\) and each \(H_0\), minimize total advancement to \(z\le a\) changing only sites of \(H_0\). Require some witness \(H\), allowed to differ from \(H_0\), and at each level a cutoff \(u_i\in[0,1]\). Write \(A_i=\{z\le i\}\), \(m_i=|A_i\setminus\{a\le i\}|\), \(d_i=2^{-i}\). Require \(R_i=\{\lambda_H>u_i\}\subseteq A_i\) and
\[
\sum_x\min(\lambda_H(x),u_i)(1_{A_i}(x)-1+d_i)\ge m_i u_i.
\]
Sending \(H_0\) to level one with zero cutoffs works. The changed sets cover \(F\), and none is empty.

**CHECKED.** Given \(z\) and counts \(n_{ih}\) moved from \(h\) to \(i<h\), the \(m_i\) are determined. Choose one feasible witness and maximal cutoffs from these data. The right slope of the surplus is \(d_i|R_i|-m_i\), hence \(|R_i|\le2^i t\) for \(t\) moves (at cutoff one the set is empty). Any moved site landing at \(i\) outside \(R_i\) could be delayed to \(i+1\). Only test \(i\) loses mass, at most \(u_i\), and its charge drops by exactly \(u_i\).

For \(t_i=\sum_h n_{ih}\), choosing sites thus costs at most \(\prod_i\binom{2^i t}{t_i}\le\prod_i(e4^i)^{t_i}\) by weighted AM–GM with comparison weights \(2^{-i}\). Restoring original colors and summing their multinomial probabilities costs at most one per level. The likelihood ratio times cover cost leaves \((p/\pi_i)^{t_i}\). Half the failure probability is at most \(\sum_{\ell\ge1}(e/63)^\ell<1/20\).

**PROVED.** For rounding, use maximal \(s\), \(p=r/(25\cdot512^4)\). Normalize the nonempty \(g\)-mass inside each \(H\) and spread each term equally over its sites. Captured mean color is at most two, so at least half that mass has mean color at most four. Thus \(Z=\sum_{S\ne\emptyset}g(S)\prod_{x\in S}512^{4-a(x)}\) has expectation at least \(9/40\) since \(g(\emptyset)\le1/2\). Each factor has mean at most \(5\cdot512^4p=r/5\) by maximality, giving \(\mathbb EZ\le1/10\), a contradiction.

## Limits

**ARGUED.** The result is existential. Independent auxiliary colors are essential for the likelihood computation. The density loss is independent of dimension but large.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Untested. Round a fractional cover of winding defect supports only if an integral list is needed for subsequent surgery. Check whether the available suppression per coarse cell beats the density loss. A fractional union bound alone needs no rounding.
