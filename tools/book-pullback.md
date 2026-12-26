---
name: Book extensions under grouped contraction
does: Transport conditionally independent pages through overlapping labels and combine them into a common rank completion.
use_when: Many grouped rank constraints may share one spine even when they use different conditioners.
kind: construction
field: Polymatroid theory
status: proved
checked: CHECKED by Codex for overlapping images, common contraction and the subspace construction
source: https://hexagonmath.org/2612.08296v1 §§3,5, change of ground set and one-spine theorem
found: 2026-12-26
---

## Statement

PROVED. A polymatroid is a normalized monotone submodular function on subsets of a finite ground set. An \(N\)-page book over \(S\) is a polymatroid on \(N\) copies glued on \(S\), with the given restriction \(g\) on each page, satisfying
\[
 \widehat g(S\cup\bigcup_i\iota_i T_i)=g(S)+\sum_i[g(S\cup T_i)-g(S)] .
\]
Here \(\iota_i\) embeds page \(i\) and the \(T_i\) are arbitrary subsets. Given \(p:E\to2^F\) extended by unions and \(K\subseteq F\), a book for \(g\) over \(K\cup p(S)\) gives one for \(H(T)=g(K\cup p(T))-g(K)\) over \(S\subseteq E\). For the same \(S,N\), nonnegative sums of such ranks and subspace dimensions admit books as well.

## Why it works

In the old book contract the shared \(K\), and send each new label on page \(i\) to \(\iota_i p(x)\). A union of images \(U\) gets rank \(\widehat g(K\cup U)-g(K)\). With the new spine present one has exactly the old spine plus the page contributions. For subspaces choose a complement to the span on the spine. Use one shared span and a fresh copy of the complement on each page.

The source applies the implication twice in opposite roles. Two lower tests for \((X,Y_i,C,D)\) arise by contracting the other \(Y_j\) from the **same** spine \(XY_1Y_2\). For upper bounds decompose a candidate into four-label pullbacks and linear ranks, lift separately, then add on the desired pages.

## Limits

CHECKED. Images need only satisfy \(p(A\cap B)\subseteq p(A)\cap p(B)\). Monotonicity supplies the direction submodularity needs. A nonspine label may map into the old spine. This is a sufficient decomposition, not a general converse. Four-label sufficiency is CITED from a separate formal result. I did not replay that result or the graph projection certificates.

## Tried on

- Entropy cone and secret sharing (2026-12-26) — Group overlapping access sets before searching for independent-copy obstructions. First check if the conditioners truly give one shared spine.
- Yang–Mills — Abstract submodularity gives no estimate of actual replica weights. No direct use.
