---
name: Classlessness upgrades a definability obstruction
does: A tree with no definable branch becomes one with no external branch at all.
use_when: All bounded traces of a prospective global witness have internal codes.
kind: logic
field: Models of arithmetic
status: proved
checked: Order of construction, trace argument and bounded witness cutoff by Codex (hand check)
source: https://hexagonmath.org/2612.05813v1 §§2–3, Theorems 2.1 and 3.1, pp. 2–3
found: 2026-12-22
---

## Statement

PROVED. There is an uncountable model $M$ of $B\Sigma_1+\exp+\neg I\Sigma_1$ with a parameter-definable $\Delta_1$ binary tree having nodes at every $M$-length and no subset of $M$ giving a branch through every length. It admits no proper $I\Delta_0$ end extension. For each $n\ge2$ there is an uncountable $M\models B\Sigma_n+\neg I\Sigma_n$ with no proper $\Sigma_{n-1}$-elementary end extension satisfying $I\Sigma_{n-2}$. Here $B$ denotes collection and $I$ induction over bounded arithmetic.

## Why it works

CITED. Shelah supplies a rather classless elementary extension of a countable starting model. This means that any subset with each bounded initial trace coded by an element is definable with parameters. Fiori-Carones and coauthors supply, in $\mathrm{RCA}_0^*$ with failed $\Sigma_1(A)$ induction, a $\Delta_1(A)$ infinite tree without an arithmetically definable branch.

CHECKED. Choose the extension first, then the tree with $A$ empty in the $\Delta_1$ expansion. A purported path codes every bounded trace by its own node, contradicting classlessness together with the cited exclusion. For higher $n$, use the $(n-1)$st jump $A$ of the empty set. In a proposed extension take a new bound $b$ with $2^b$ existing by bounded overspill. Bound the existential witness of the $\Sigma_{n-1}$ jump definition by $b$ and code the resulting bounded segment by the available induction. Old positives have old witnesses, and an old false positive contradicts elementarity. Thus the coded trace is $A$.

## Limits

CITED. The end-extension trace expansion satisfies $\mathrm{WKL}_0^*$, forcing a path through the relative tree. $A$ is first-order definable, so it cannot rescue definability. I did not reconstruct the model-existence, trace expansion or reverse-mathematics inputs. Lengths include nonstandard ones.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No use seen. The obstruction is specific to internally coded traces over a nonstandard domain.
- Uncountable end extensions (2026-12-22) — PROVED negative answers in the stated fragments. Ordinary compactness of the standard binary tree is unaffected.
