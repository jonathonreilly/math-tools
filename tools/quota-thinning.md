---
name: Thinning a cover through two layers
does: Combines local many-hit guarantees into a larger global quota by sampling only in the proof.
use_when: A short list must hit every cover in a branching search and repeated composition inflates lengths.
kind: counting
field: Finite games
status: proved
checked: Reader checked a single-grade specialization by exponential moments. The full multi-grade algorithm and its running time were not replayed.
source: Strategy covers https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000175-res-parity-interpolation/tex/games.tex#L5-L22 | Doubling the depth https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000175-res-parity-interpolation/tex/games.tex#L51-L99 | Raising quotas https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000175-res-parity-interpolation/tex/games.tex#L100-L154
found: 2026-12-22
---

## Statement

PROVED · Core of the depth-doubling proof, stated for one long list. Let \(H\) be a finite candidate cover. There are at most \(s\ge1\) sets \(A_u\) of labels, each meeting \(H\) in at least \(j>0\) elements. Every subset of \(H\) of size at most \(s\) hitting all the \(A_u\) either meets a short list \(S\) or contains at least \(a\) labels from a long list \(T\), for integer \(a\ge2\). If \(0<\varepsilon<1\) and \(p=\ln(2s)/(\varepsilon j)\le1\), then
\[
|S\cap H|\ge(1-\varepsilon)j
\quad\text{or}\quad
|T\cap H|> a\varepsilon j/(6\ln(2s)).
\]

## Why it works

CHECKED · If both alternatives fail, thin \(H\setminus S\) independently at rate \(p\). More than \(\varepsilon j\) choices remain per set. The probability of missing any set is at most \(1/2\). The count in \(T\) has mean at most \(a/6\), so its probability of reaching \(a\) is at most \((e/6)^a<1/2\) by the exponential moment bound. A successful sample shrinks to at most one label per set, contradicting the upper guarantee. In a game the sets are lists returned at the middle layer. The note uses tagged labels and sums the expected counts over several quotas. The actual lists are built deterministically.

## Limits

CHECKED · The long list only improves if the local quota pays the logarithmic sampling cost. The premise must cover every small transversal of the middle sets. Knowing it for one selected strategy would not allow random thinning.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use seen. A pressure defect does not supply discrete covers with a lower multiplicity at every middle block.
- Polynomial feasible interpolation for resolution over parities (2026-12-22) · ARGUED, potential use in narrowing the size of recursive game lists. The two-layer estimate alone gives no polynomial algorithm.
