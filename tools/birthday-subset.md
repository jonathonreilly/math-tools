---
name: A binomial subset before the birthday collision
does: Sample independent inclusion at reciprocal unknown population size in fewer than 3.2 expected uniform calls.
use_when: Labels can be tested for equality and local random bits cost little.
kind: construction
field: Randomized algorithms
status: proved
checked: CHECKED by Codex by multiplying factorial moments and checking the early stopping transitions.
source: https://arxiv.org/abs/2612.39867 §§5.2–5.4 Theorem 15, Algorithm 5 and Propositions 16–20, pp. 24–28
found: 2026-12-26
---

## Statement

PROVED. From independent uniform draws on an unknown finite set of \(n\ge1\) distinguishable labels and independent fair bits return a subset with independent membership probability \(1/n\). The accelerated algorithm uses fewer than \((e^2-1)/2\) expected oracle calls.

Start with one label and \((m,j,g)=(1,1,0)\). Draw a local uniform integer \(i\in[1,m+1]\). If \(i\le g\), return the first \(j\) labels. Otherwise draw one more label. On a repeat return the first \(j\). On a new label append it. If \(i=m+1\), increase \(j\) by one and preserve \(g\). Otherwise decrease \(j\) by one and set \(g=m+1\). Increment \(m\) and repeat.

## Why it works

CHECKED. Without early stopping, let \(M\) be the number distinct before the first repeat. Fix a uniform permutation of these labels and return its fixed points. For \(r\) prescribed labels, conditional on \(M=m\ge r\) inclusion has probability \((m)_r/(n)_r\) times \(1/(m)_r\), with falling factorials. Multiply by \(P(M\ge r)=(n)_r/n^r\) to obtain \(n^{-r}\). This determines the product law.

CITED Duchon–Duvignau permutation tree. The active nodes pair consecutive nonfixed elements of their ordered complement, \(g\) is the greatest nonfixed position or zero. At a uniform child choice the first \(g\) children freeze the parent's fixed count forever. The other children implement the stated updates, used only if another label is new. Thus the answer has the count at level \(M\). Exchangeability permits returning the first \(j\) labels. There are \(2^m\) active nodes at level \(m+1\) (even complement), so the chance to need draw \(m+1\) is \((n)_m2^m/(n^m(m+1)!)\). Sum from \(m=0\).

## Limits

I did not rebuild the permutation-tree bijection. For known \(k\le n\) one may union successive independent layers of rates \(1/(n-i+1)\), \(1\le i\le k\). At layer \(i\) exclude \(i-1\) known labels by rejection and sample those separately by fresh restricted draws matching one known remaining label. The constant above is for one layer.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No visible leverage on Wilson correlations. Thinning does not make dependent inputs independent.
