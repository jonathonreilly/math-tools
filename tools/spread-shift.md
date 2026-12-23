---
name: A movable core in a score superlevel set
does: Finds a short partial assignment whose spread extensions still exist after lowering any chosen subset of its potentials.
use_when: A comparison uses few distinct scores while each coordinate carries a large ordered label.
kind: counting
field: Combinatorics and proof complexity
status: proved
checked: Reader checked the maximizing cylinder, orbit count and unconditional exceptional measure. No check of the entire adversary.
source: Spread rows and shifting lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000177-cutting-planes-need-large-coefficients/tex/adversary.tex#L6-L31
found: 2026-12-22
---

## Statement

PROVED · Give \(N\) vertices independent uniform labels in \([L]\times\{0,\ldots,M-1\}\). On any subset \(X\) of full labelings let \(a\) take at most \(R\) real values. For integer \(w\ge1\), except on ambient probability at most
\[
2^{-w}+R(2N+1)^w w/M ,
\]
each \(x\in X\) has a restriction \(\alpha\) of size at most \(w\) with this property. Both \(\alpha\) and, for every nonempty subset of its domain, some legal common positive downward shift of the second labels on that subset admit a nonempty spread family of extensions inside \(X\cap\{a\ge a(x)\}\). Spread means that any prescription of \(k\) further labels occurs under the uniform family law with probability at most \((2/(LM))^k\).

## Why it works

CHECKED · First ignore shifts. If failures \(Z\) have measure above \(2^{-w}\), maximize \(2^{-|\alpha|}\Pr(Z\mid\alpha)\) over all prescriptions. Comparison with the empty prescription makes \(|\alpha|<w\). Comparison with refinements gives spread for the surviving failures. Their least-scoring row now has the required witness, a contradiction.

Fix domain, subset and threshold. Along each translation class at most one prescription admitting spread extensions is lowest. Every such class has a unique representative with some shifted coordinate zero, a fraction at most \(w/M\) of prescriptions. Union bound over thresholds and the at most \((2N+1)^w\) choices. The actual shift may depend on the subset.

## Limits

CHECKED · The mass is relative to the full product, not conditioned on \(X\). The shifted witness need not extend the original row. If all assignments get different scores the counting price can be prohibitive.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. A Wilson action has continuous scores and discretizing them can consume the entire saving.
- Unrestricted cutting-planes lower bounds (2026-12-22) · ARGUED, test whether scores can first be compressed on typical rows. The explicit factor \(R\) is the obstruction.
