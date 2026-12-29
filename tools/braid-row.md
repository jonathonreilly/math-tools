---
name: Detecting positive left factors by a singular specialization
does: Recognize possible first letters of a positive braid by weighted row zeros and cancel them in a faithful generic representation.
use_when: A representation becomes singular on the boundary of parameter space but a change of coordinates makes that degeneration nonnegative.
kind: rigidity
field: Braid representations
status: proved
checked: Codex derived the weighted update, descent induction and three-strand raw-row counterexample. The BMW and homological realizations were not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/braid-groups-linear.html §§2 and 4, BY 1.7–10 and companion definitions BY 1.2–4
found: 2026-12-28
---

## Statement

**PROVED** by BY 1.7–8 in the [companion](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/braid-groups-linear-background.html#B3176c79c), used in §4. Take \(n\ge2\), positive words in the Artin generators \(\sigma_i\), \(0\le i<n-1\), and \(0<q<1\) real. At \(t=0\) in the paper's Lawrence–Krammer conventions use column coordinates
\[
 z_{ab}=x_{ab}+(1-q)\sum_{b<m<n}x_{am},\quad 0\le a<b<n .
\]
A generator \(\sigma_i\) left-divides the braid with positive remainder iff \(z_{i,i+1}\) vanishes on all output columns of its specialized word matrix. This is a linear combination of rows.

**CHECKED** recipe requiring no generic matrix. Start with all \(z_{ab}=1\). Scan the word from right to left. At letter \(i\), simultaneously set \(z_{i,i+1}=0\), and use the following updates with the old right sides:
\[
 (z_{i,b},z_{i+1,b})\gets(qz_{i+1,b},\,z_{i,b}+(1-q)z_{i+1,b})\quad (b>i+1),
\]
\[
 (z_{a,i},z_{a,i+1})\gets((1-q)z_{a,i}+qz_{a,i+1},\,z_{a,i})\quad (a<i).
\]
Other entries stay fixed. Read all possible first letters from adjacent zeros.

## Why it works

**CHECKED.** Substitute the six cases of §2. The adjacent row loses its unwanted tail because \(q^2-q+(1-q)q=0\). Columns ending in \(i,i+1\) with earlier first index conserve their sum, keeping earlier tails unchanged. The coordinate matrix is unit triangular. All updates are nonnegative, so testing its conjugated product on ones detects a whole zero row. The product respects positive relations by specialization.

Induct on word length. A first letter \(i\) forces the zero. A distant first letter preserves the zero test, so strip it, use induction and commute. For first letter \(j=i+1\), the suffix must have zeros at \((i,i+1)\) and \((i,i+2)\). By induction write it as \(\sigma_i u\). Its second zero now forces \(z_{i+1,i+2}(u)=0\), so \(u\) starts with \(\sigma_{i+1}\) up to positive equality. The braid relation moves \(i\) to the front. For \(j=i-1\) the suffix zeros are \((i,i+1),(i-1,i+1)\). Stripping \(i\) makes the second test \(z_{i-1,i}(u)=0\). Use the same braid relation. Length is preserved by exponent sum.

**PROVED** generic step. Equal polynomial matrices share a possible first letter. Cancel it over the fraction field and repeat. The empty word has no zero row. Clear inverse letters by a common power of the Garside element to reach all braids.

## Limits

For \(n=3\), \(M_0v_{12}\) has raw \(01\) entry \(q^2-q\ne0\). Reading ordinary row zeros fails even on a generator. Cancellation at \(t=0\) also fails. The identity of generic matrices must be retained. Positivity requires strict \(0<q<1\).

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), no use identified.** The method detects exact zeros. A strictly positive transfer kernel does not retain that information, and singular specialization gives no small positive remainder bound.
- **ARGUED — faithfulness of the four-strand reduced Burau representation.** Try a nonnegative coordinate degeneration with distinct first-letter tests. If two positive words have the same degenerate support but disjoint left divisors, that proposed detector fails. No such detector established here.
