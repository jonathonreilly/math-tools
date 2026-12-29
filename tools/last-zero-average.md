---
name: Averaging reads at the last zero of a biased word
does: Bounds the norm of repeated transfers from rare branches by identifying their distinct input words.
use_when: Each local read costs a large inverse probability, yet different times read disjoint inputs.
kind: bound
field: Banach space operator constructions
status: proved
checked: Codex checked the weighted multiplicity count and the parameter regime. This is the principal term of the Lipschitz estimate only.
source: https://doi.org/10.5281/zenodo.25645965 §8, Lemma 8.3, pp. 28–30, (8.6)–(8.8) and §9, Proposition 9.1
found: 2026-12-27
---

## Statement

**PROVED** (principal estimate in the proof). For integers \(1\le m\le M\), let words of length \(m\) have independent bits of probabilities \(p_0,p_1>0\), \(p_0+p_1=1\). For a Banach-valued function \(y\) on words, put
\[
(Ay)(w)=\frac1M\sum_{j:w_j=1}
 y(w_1\cdots w_{j-1}\,0\,1^{m-j}).
\]
For \(1\le p<\infty\), \(\|Ay\|_p^p\le p_1^{-M}(Mp_0)^{-1}\|y\|_p^p\). Also \(\|Ay\|_\infty\le\|y\|_\infty\). The same bounds apply to differences if each summand is replaced by a 1-Lipschitz function of that input, possibly depending on the output word and index. In particular for \(0<\alpha\le1,\ p_0=\alpha^p/(1+\alpha^p),\ 1/2\le M\alpha^p\le4\), the \(p\)th power loss is at most \(4e^4\).

## Why it works

**CHECKED** Pad with zeros to \(M\) terms and use convexity before summing over output words. For a given prefix \(v\) at position \(j\), the output probability summed over all tails is \(\Pr(v)p_1\). The input \(v01^{m-j}\) has probability \(\Pr(v)p_0 p_1^{m-j}\). The last zero identifies \(j\), so these input words are distinct. The prefactor \(1/M\) pays for \(1/p_0\), and \((1+\alpha^p)^M\le e^4\).

**PROVED** In the source many small updates write one target vector. The estimate controls the main Lipschitz term in a weighted norm. Separate summable estimates control projections and cutoffs. If a write misses, an input tail increment costs at least a constant times \(\kappa r\) in norm. Disjoint supports bound the missed fraction by \(O(\|\mathrm{tail}\|_p^p/(M(\kappa r)^p))\). Polynomial approximation then puts the target in the closed span of positive iterates.

## Limits

**CHECKED** Replacing the suffix of ones by arbitrary data may repeat input words and lose the estimate. The full construction additionally requires uniform lower bounds on distances to forbidden subspaces and control of polynomial approximation in the limit. I did not check all those steps or certify the paper's existence claims.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. Before trying it on histories of successive block updates, test whether each input history has a unique distinguished last event and a bounded probability ratio. Generic correlated histories give neither.
