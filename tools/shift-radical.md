---
name: Finite-rank vanishing by surjective shift pencils
does: An invariant bilinear map on all two-sided sequences with finite-codimensional left radical vanishes.
use_when: A trace argument leaves open a nilpotent commutator on a finite-dimensional slice.
kind: rigidity
field: Representation theory
status: proved
checked: Codex checked the quotient proof and a periodic counterexample
source: https://arxiv.org/pdf/2612.40246v1 Lemma 4.12 and Theorem 4.11 p. 18
found: 2026-12-26
---

## Statement

PROVED · Let \(A=\mathbb C^{\mathbb Z}\), \((\sigma f)(j)=f(j+1)\), \(E\) a complex vector space and \(B:A\times A\to E\) complex bilinear. If \(B(\sigma f,\sigma g)=B(f,g)\) and \(R=\{f:B(f,A)=0\}\) has finite codimension then \(B=0\). In particular if \(T:A\to\mathrm{End}(W)\) is linear with \(W\) finite dimensional and the commutator \(B(f,g)=[T(f),T(g)]\) is jointly shift invariant, all these operators commute. No shift action on \(W\) is required.

## Why it works

CHECKED · The radical is invariant in both directions. For every \(\lambda\ne0\), solve \(f(j+1)=\lambda f(j)+h(j)\) in both directions from \(f(0)=0\). Thus \(\sigma-\lambda\) is onto, also on \(A/R\). On a nonzero finite-dimensional quotient the invertible induced shift would have a nonzero eigenvalue, contradicting surjectivity. For the commutator, \(R\supset\ker T\).

## Limits

CHECKED · On periodic sequences of period \(D\), \(\sum_{j=0}^{D-1} f(j)g(j)\) is a nonzero invariant form of rank \(D\). Even on bounded sequences, a constant source in the recurrence at \(\lambda=1\) requires an unbounded solution. I did not verify the Fock-module results.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Test any argument excluding a hidden sector from finite-dimensional truncation alone. The periodic pairing above survives on each Wilson torus, so the all-sequence hypothesis is lost. Failed for that route.
