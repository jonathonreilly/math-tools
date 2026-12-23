---
name: Decoupling selection with one event dictionary
does: Bound the bias after a data-dependent choice using a common small family of tests.
use_when: Each selection event is cheap to approximate and exceptional choices are sparse before selection.
kind: bound
field: Probability and pseudorandomness
status: proved
checked: Codex rederived the split for arbitrary selection weights and checked the two-bit failure by enumeration on paper.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000197-two-source-extractors-negligible-error/two-source-extractors-negligible-error.pdf (p. 12, Lemmas 7.3–7.4, §§8 and 11)
found: 2026-12-22
---

## Statement

**PROVED** in the following parameterization of the argument. Let \(X\) have maximum atom at most \(2^{-k}\) on a finite set. Maps \(f_s\) to a common finite alphabet indexed by a uniform finite seed \(s\) have average total variation distance from uniform at most \(2^{-4L}\) on *every* input law of maximum atom at most \(2^{-k+2L}\), with integer \(L\ge1\).

Fix at most \(2^L\) events of \(X\). There is a set \(P\) of seed density at most \(2^{-L}\), fixed for this dictionary and law, with the following property. Take any menu \(s_1,\ldots,s_M\) and partition \(E_i\) of the input space. Suppose \(\Pr(E_i)\le b/M\) and each indicator has an \(L^1(X)\) approximation within \(\delta\) by a signed sum of at most \(2^L\) dictionary indicators, repetitions allowed. If at most a fraction \(\alpha\) of menu positions land in \(P\), the law of \(f_{s_i}(X)\) on selecting index \(i\) by \(E_i\), averaged over selections, differs from uniform in TV by at most
\[
 b\alpha+M(\delta+2^{-L}).
\]
The paper uses \(M=2^m,b=2\) and a sampler to control \(\alpha\).

## Why it works

**CHECKED.** Condition on each dictionary event of mass at least \(2^{-2L}\). Mark seeds with conditional TV above \(2^{-2L}\). Markov and union give the advertised density. Against any centered indicator of an output event, every unmarked seed has unnormalized correlation at most \(2^{-2L}\) on each atom of the dictionary, including tiny ones by mass alone. Sum with signs and pay the approximation residual once per position. On marked positions use their actual selection mass. This also proves the displayed form with general \(b,M\).

**PROVED.** The source builds the dictionary by truncating inclusion–exclusion on a tree and counting exceptional subtrees as extra inputs. I did not audit the coding estimates in §11.

## Limits

Menus can vary, the dictionary must be common. Mere balance fails. Select the first of two independent fair bits when it is zero and the second otherwise. Both candidates are perfect, yet the output is zero with probability \(3/4\).

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, untested.** For selecting a cut after inspecting a field, first estimate correlations against a fixed collection of local tests. Kill the approach if the number of cuts times the approximation error grows under refinement, or if even fixed-cut outputs have no uniform test bound. This can remove selection bias only.
