---
name: Test state extensions by compressing new words
does: Peaking projections certify unique state extensions, selective identification and separation of pure-state classes.
use_when: An algebra is enlarged to join two representations while other representations must stay distinct.
kind: rigidity
field: Operator algebras
status: conditional
checked: Codex derived a sufficient norm test for extensions and cross-excision. Existence of the reduced HNN construction is not asserted.
source: https://arxiv.org/html/2610.17090v1 §9.4.4 on family 297, Theorem 4.1
found: 2026-12-22
---

## Statement

**CITED** strategy, **CHECKED** abstract sufficient tests. Let $A\subset B$ be a unital inclusion of unital $C^*$-algebras with a conditional expectation $E:B\to A$. A decreasing sequence of projections $p_n\in A$ peaks at a state $h$ if $h$ is the unique state giving all $p_n$ value one. Suppose
\[
 \|p_n(b-Eb)p_n\|\longrightarrow0
\]
for $b$ in a norm-dense linear span in $B$. Then $h$ has the unique extension $hE$. It is pure if $h$ is pure.

If another pure state $k$ has peaking sequence $q_n$ and a unique extension, a unitary $u\in B$ with $up_nu^*=q_n$ identifies the extensions by conjugation. Conversely, if $\|q_n b p_n\|\to0$ on a dense span, the two pure extensions have inequivalent GNS representations.

## Why it works

Any extension $\omega$ of $h$ satisfies $\omega(p_n)=1$, hence $\omega(b)=\omega(p_n b p_n)$ by Cauchy–Schwarz on $1-p_n$. This bounds $|\omega(b)-h(Eb)|$ by the compression norm. A convex decomposition of the extension restricts to one of $h$, so purity and uniqueness imply purity upstairs. The conjugated state has all $q_n$ of value one and therefore restricts to $k$.

For the converse, equivalence would realize the two states as vector states $\xi,\eta$ in a common irreducible representation. Then $p_n\xi=\xi$ and $q_n\eta=\eta$, so every coefficient $\langle\eta,b\xi\rangle$ vanishes by cross compression and density. Cyclicity contradicts $\|\eta\|=1$.

## Limits

These tests require estimates on the actual new words. Excision inside $A$ does not control them. A single designated bridge need not protect every other pair. The survey describes a reduced HNN extension using equal-trace decreasing projections and a further transfinite construction. Those existence claims are outside the checked lemma.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested.** To identify extensions from a subalgebra of fields one would need peaking projections and compression estimates on mixed words. Test for two states already agreeing on all chosen observables. Such a pair rules out uniqueness. Pure-state uniqueness alone gives no spectral gap.
