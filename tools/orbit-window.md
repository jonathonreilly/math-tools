---
name: Square independence in a moving orbit window
does: Turns a uniform height bound for products of short iterates into independence of a logarithmically growing block of square classes.
use_when: Every term is a fixed shifted pattern along one rapidly growing orbit up to squares and units.
kind: algebraic
field: Arithmetic dynamics
status: proved
checked: Codex checked the parity endpoint, shifted degree and logarithmic comparison, conditional on the stated height inputs
source: https://arxiv.org/pdf/2612.36848v1 Corollary 2.7, Lemmas 3.5–3.6 and §4.1, pp. 11–16, 19
found: 2026-12-28
---

## Statement

PROVED as an implication. Let \(f\in\mathbb Z[X]\) have degree \(d\ge2\), all positive iterates \(f^{\circ j}\) irreducible over \(\mathbb Q\). For a finite set of primes \(S\), let \(R=\mathbb Z[S^{-1}]\), \(\gamma\in R\), \(a_j=f^{\circ j}(\gamma)\ne0\) for \(j\ge1\). Assume logarithmic height \(h(a_j)\ge c d^j\) eventually, \(c>0\). Use the paper's height input for every nonempty \(K\subset\{0,\ldots,t\}\) with product degree at least 3,
\[
 \prod_{k\in K} f^{\circ k}(x)=v y^2,\quad x,y\in R,\ v\in R^\times
 \quad\Rightarrow\quad h(x)\le\exp(Cd^{5t})
\]
with \(C\) independent of \(K,t\). For fixed finite \(W\subset\mathbb N_0\) containing zero, let \(u_n\) equal \(\prod_{w\in W}a_{n+w}\) times a nonzero rational square and an \(R\)-unit. For sufficiently large constant \(A\) and all large \(N\), the \(u_n\) with \(N\le n\le N+\lfloor\log N/(5\log d)-A\rfloor\) are independent modulo rational squares.

## Why it works

CHECKED. If a nonempty subproduct is square, retain exponents with odd multiplicity. The minimum \(m\) occurs uniquely, as the least selected index plus zero. Rebase at \(x=a_{m-2}\), making every shifted index at least 2, the degree at least 4, and the largest index at most the window length in steps plus \(\max W+2\). The rational square root is in \(R\) by valuations outside \(S\). Thus \(\log h(x)\ge (N-2)\log d+\log c\), but the upper bound is at most \(CNd^{5(\max W+2-A)}\), a contradiction for large \(A\). The paper obtains the pattern from resultants and the height bound using an effective Diophantine estimate (CITED).

## Limits

The constants depend on the orbit and shifts. This is independence of integer data before reduction. I did not rebuild the external height estimate, the longer-window cases or the conditional character-sum estimates.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. The parity cancellation requires an exact shift pattern and rapid arithmetic height growth, absent in the pressure comparison.
