---
name: Separating universal coefficients by tensor ranks
does: Prove injectivity on a generic diagram algebra from a rank-dependent family of faithful specializations.
use_when: Normal words span over a parameter ring but independence is known only in tensor models with a linked twist and loop value.
kind: computation-to-proof
field: BMW algebras
status: proved
checked: Codex proved separation over the localized integral ring and a finite degree version. The tensor faithfulness and normal spanning claims are imported.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bmw-tangle-algebra-basis.html §§2 and 6, BR 3.22, 3.27–29
found: 2026-12-28
---

## Statement

**CITED** separating family used in the proof of BR 3.22. Let
\[
 R=\mathbb Z[\lambda^{\pm1},\delta^{\pm1},z]/
 (\lambda^{-1}-\lambda-z(\delta-1)).
\]
Fix an integer \(n\ge0\). The evaluations for real \(q>1\) and integers \(m\ge\max(n,1)\),
\[
 \lambda=q^{2m},\quad z=q^{-1}-q,\quad
 \delta=1+(\lambda^{-1}-\lambda)/z
\]
separate elements of \(R\). Consequently if an \(R\)-linear map has a finite spanning list in its domain whose images become linearly independent in a further model at every such specialization, it is injective. No freeness of the domain is needed a priori.

## Why it works

**CHECKED.** Before inverting \(\delta\), the defining polynomial is primitive and linear in \(\delta\) over the UFD \(\mathbb Z[\lambda^{\pm1},z]\). Its coefficients are coprime, so substitution embeds the quotient in the fraction field. Localization preserves this embedding. All allowed \(\delta\) are positive. Clear denominators to get \(P(\lambda,z)\) of bidegree at most \((a,b)\). At fixed \(q\), any \(a+1\) distinct allowed ranks give \(a+1\) distinct first coordinates. Vanishing forces every coefficient in the first variable to vanish at \(q^{-1}-q\). Use \(b+1\) distinct \(q\)'s. Apply this separately to the coefficients of a spanning expression of a kernel element.

**PROVED** reduction in §6. Tensor states evaluate tangles, the normal words move to nonzero multiples of independent words in the plus normalization, and the coefficients can then be separated.

## Limits

One fixed rank \(m\) can miss a polynomial relation. For \(m=1\), \(\lambda+\lambda^{-1}-2-z^2\) vanishes throughout that family. One fixed \(q\) is insufficient in general, for example \(q=2\) forces \(2z+3=0\). Density alone does not establish openness of semisimplicity. The trace-positive quotient at roots of unity uses a separate walk graph.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), no direct use identified.** A polynomial identity for a finite set of tensor diagrams can be certified before specializing rank. The weak-coupling inequality is neither a polynomial identity nor supported on a fixed list of diagrams.
