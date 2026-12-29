---
name: Separating uniform diagonals from definable self-values
does: Identify exactly where an ambient evaluator fails to give fixed points in the selected language.
use_when: Programs have codes but the transport or the value at self-application may be external.
kind: logic
field: Computability and type theory
status: proved
checked: CHECKED by Codex by substitution at the representing index and a halting-set reduction. Lean checks the abstract diagonal argument.
source: https://arxiv.org/abs/2612.39994 §3 Theorem 3.4, §4.3.1 Proposition 4.13 and §§5.2–5.4
found: 2026-12-26
---

## Statement

PROVED. In the set version let \(D_A\subseteq A,D_B\subseteq B\) be designated points with designated maps \(A\to B\) and \(B\to B\), and \(E:A^2\to B\) ambient. Assume every designated \(A\to B\) agrees on \(D_A\) with \(E(e,\cdot)\) for some \(e\in D_A\). For every designated \(f:B\to B\) require \(x\mapsto f(E(x,x))\) designated. Finally require \(E(e,e)\in D_B\) for designated \(e\). Then every such \(f\) has a fixed point in \(D_B\).

For \(A=\mathbb N,\ B=\{0,1,\bot\}\) and \(E\) an acceptable universal partial Boolean evaluator with divergence coded by \(\bot\), \(n\mapsto f(E(n,n))\) is partial computable exactly when \(f(\bot)=\bot\) or \(f\) is constant.

## Why it works

CHECKED. Evaluate the representing row of the modified diagonal at its own index. Only the final hypothesis places the resulting fixed point inside the chosen values. For the classification, strict maps simulate then look up a finite table. If \(f(\bot)=b\) is Boolean and \(f(v)\ne b\), compile an index ignoring its input and returning \(v\) only after the original self-computation halts. The transformed diagonal at that index would return \(b\) exactly on nonhalting, an impossible semidecision.

## Limits

Strict negation fixes only divergence. A computable external enumeration of typed representations may give a term for every closed instance without a uniform term. The typed interpreter metatheory is CITED here and was not rebuilt.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use for the mass gap. A definable proof checker would not by itself supply uniform estimates.
