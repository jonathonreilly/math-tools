---
name: Eliminating auxiliary letters by shuffle matching
does: Reduce adjacent integrability constraints for a corrected symbol to a physical block and a known projection.
use_when: A lower-order shuffle correction accounts for every occurrence of an extra letter.
kind: algebraic
field: Scattering amplitudes
status: proved
checked: CHECKED the shuffle cancellation and both implications by linearity.
source: https://arxiv.org/pdf/2612.40321v1 supplement, p. S5 (PDF p. 11), discussion after Table S5
found: 2026-12-26
---

## Statement

**PROVED** for the normalization of two octagon symbols. Abstract form **CHECKED**. Work over characteristic zero with a word alphabet split into ordinary letters $D$ and auxiliaries $U$. In each adjacent slot pair take the difference of the two ordered coefficients with the surrounding word fixed. Suppose the ordinary integrability map $M$ on antisymmetric $D$ pairs is known. Let $N$ be a known sum of shuffle products whose factors each have ordinary differences in $\ker M$ and zero differences on pairs touching $U$. Let $P$ select all words using $U$ and optionally additional forbidden words. Then
\[
 PE=PN,\qquad (M\oplus I)\,\mathrm{Alt}_i E=0\quad\text{at every adjacent pair}
\]
is equivalent to $R=E-N$ using only $D$, vanishing on the additionally forbidden words, and satisfying ordinary integrability at every pair. Here $I$ acts on the pairs touching $U$.

## Why it works

**CHECKED.** Label the factor of origin of each letter before collecting equal words. Swapping two adjacent letters from different factors is an involution preserving the internal order of both. Their antisymmetrizations cancel with full multiplicity. Same-factor pairs are consecutive in that factor and obey the hypotheses. Thus $N$ passes the enlarged test, and subtraction leaves precisely the ordinary equations.

## Limits

Zero auxiliary differences are extra information, stronger than a general wedge relation involving auxiliary letters. An unknown correction with a single unmatched word $ud$, $u\in U,d\in D$, invalidates the shortcut. **CITED** the paper's final ranks are relative to its alphabet and ansatz. I did not replay the large linear systems.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** Inapplicable to a generic Wilson logarithm. Ordered noncommuting insertions need not have equal swapped coefficients. Compare the two mixed words before trying to eliminate a counterterm.
