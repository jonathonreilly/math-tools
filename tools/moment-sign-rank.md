---
name: Higher moments for sign-rank
does: Convert a margin witness with controlled row moments into a lower bound on the rank of every strict realization.
use_when: A spectral bound loses a square root but all row combinations have modest tails.
kind: bound
field: Communication complexity
status: proved
checked: CHECKED by hand via the row-space projection and dual Hölder bound. Lean replay skipped.
source: https://hexagonmath.org/2612.09473v2 §§2–3, Thm 2.1 and Lemmas 2.3–2.4, 3.2, pp. 3–6
found: 2026-12-29
---

## Statement

PROVED. Let \(A,B\) be real \(M\times m\) matrices, \(M,m>0\), with every \(A_{ix}\ne0\) and \(A_{ix}B_{ix}\ge\gamma|A_{ix}|\), \(\gamma>0\). Put \(r=\mathrm{rank}(A)\). For integer \(p\ge1\), set \(K=\sup_{\|z\|_2=1}(\frac1m\sum_x|(B^Tz)_x|^{2p})^{1/(2p)}\). Then
\[
 r^{1+1/p}\ge M\gamma^2/K^2 .
\]

## Why it works

PROVED. Scale columns by \(w\in[0,1]^m\) and normalize absolute row sums to one, obtaining \(F\). Minimize \(\sum w_x\) subject to some \(w_x=1\) and each decreased column having a witness \(|F_{ix}|\ge r/m\). The feasible set is compact and all weights positive. If an entry exceeds the cap, slightly shrink its column. All decreased columns now have strict witnesses. If this lost the last unit weight, select a maximizing row per column, and divide each column of the resulting square matrix by its signed diagonal entry. It has diagonal one, entries bounded by one and every squared row norm below \(m/r\), impossible by projection onto its row space. Hence the cap holds.

CHECKED. For \(H=FB^T\), Hölder with density \(m|F_{ix}|\) of mean one and maximum \(r\) gives every row norm at most \(K r^{1/(2p)}\). The row-space projection has some diagonal at most \(r/M\), so the corresponding diagonal of \(H\) is at most \(K r^{1/(2p)}\sqrt{r/M}\) in absolute value and at least \(\gamma\). This also proves the projection fact above.

## Limits

Zeros can break the scaling argument. One needs a uniform moment estimate over all combinations. The gain for large p disappears for spiky witnesses. The pattern-matrix applications and formal artifact were not independently verified.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. A lower bound for sign-rank cannot upper-bound a positive transfer tail. An abelian sign table can have the same moments.
- Two-list equality sign-rank (2026-12-29) — ARGUED, open in §1. Closing the remaining logarithmic gap needs more structure than this moment estimate.
