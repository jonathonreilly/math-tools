---
name: Finite-copy elimination by prelinearity
does: Replace any finite supply of a particular implication by two copies of its positive formula.
use_when: Contraction is absent but an empty-context disjunction and weakening are available.
kind: logic
field: Substructural proof theory
status: proved
checked: Assistant checked the finite split and the resource count for iterates
source: https://arxiv.org/pdf/2612.36986 §3 Lemma 3.1 and Props. 3.2, 3.5 pp. 5–7, application §§5–6
found: 2026-12-29
---

## Statement

PROVED. Use a single-conclusion sequent calculus with identity, cut, exchange, left weakening, additive disjunction left with common context, ordinary resource-splitting implication rules, explosion from 0 and prelinearity \(\Rightarrow (U\to V)\lor(V\to U)\). Put \(\neg A=A\to0,\ H(A)=\neg A\to A,\ L(A)=A\to\neg A\). From \([H(A)]^k\Rightarrow B\) for any finite \(k\ge0\), derive \(A,A\Rightarrow B\). With fusion \(A^2=A\cdot A\) and its left rule one may instead derive \(H^m(A^2)\Rightarrow B\) for any \(m\ge0\), with the superscript on \(H\) denoting iteration.

## Why it works

CHECKED. Given \(\Rightarrow X\lor Y\), proofs from \(n\) copies of \(X\) or \(m\) copies of \(Y\) in a common context suffice. Induct on \(n+m\). Move one \(X\) into the context and weaken the other branch by that \(X\), then repeat symmetrically for \(Y\). Combine the two resulting single-copy proofs by disjunction left and cut. A zero count already gives the goal.

Split on \(H(A)\lor L(A)\). In the first branch weaken the given proof. In the second, two \(A\)'s and \(L(A)\) yield 0. For iteration, \(U,\Gamma\Rightarrow0\) gives \(H(U),\Gamma,\Gamma\Rightarrow0\) by discharging \(U\) once and using the original proof again. Thus \(2^m\) copies of \(L(A)\) suffice in that branch.

## Limits

ARGUED. This is a restricted replacement for contraction. It grants no arbitrary duplication. The paper's diagonal construction also needs unrestricted instantiation with the transformed parameter. I did not reconstruct every sequent of that construction.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no use identified. A proof-theoretic disjunction has no quantitative analogue here that pays for many correlated tests.
