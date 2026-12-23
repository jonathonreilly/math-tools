---
name: One-constraint rejection in a decision tree
does: Simulates a search on partially hidden cells with a single local explanation for each rejected term.
use_when: A global consistency test is expensive but each literal can be read under one small constraint.
kind: logic
field: Proof complexity
status: proved
checked: Reader checked both branch implications and the Cartesian product step. No check of bounded-independence derandomization.
source: Weak representation https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000172-circuit-bounds-hard-in-frege/tex/lifting.tex#L5-L34 | Cell locality https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000172-circuit-bounds-hard-in-frege/tex/compiler.tex#L97-L140 | Canonical decision tree https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000172-circuit-bounds-hard-in-frege/tex/switching.tex#L9-L34
found: 2026-12-22
---

## Statement

PROVED · Fix a restricted disjunction of conjunctions. Associate to each literal occurrence a cell \(v\) with finite content, fixed tag and constraint \(\Gamma_v\). Under \(\Gamma_v\) the literal is a known function of that tag and content. Fixed cells have known content and tautological constraints. For each free cell at most \(b\) bit queries determine its content and verify its constraint. For the note \(b=3\).

For each term enumerate all tuples of its cell contents making its literal tests true, without imposing cross-cell relations. Pick the first tuple agreeing with known cells. If none exists reject. If all its cells are known accept. Otherwise read its unknown cells and repeat. If every run queries at most \(h\) cells, a bit tree of height at most \(bh\) has the following property. Each accepting branch forces a term. For each rejecting branch \(\beta\) and each term \(\theta\), some single \(\Gamma_v\) makes \(\beta\wedge\theta\wedge\Gamma_v\) impossible. A tautology may serve as the constraint.

## Why it works

CHECKED · Stop and reject on a failed local check. That check explains every term on that branch. On a normal acceptance all relevant constraints were checked. On a normal rejection, factor the surviving tuples for one term as the product of sets of possible readings at its cells. An empty product set forces one empty factor. Its constraint witnesses rejection even if all other cells are inconsistent. This is why the preliminary enumeration ignores relations between cells.

## Limits

CHECKED · If candidates were prefiltered by a global equality, two individually nonempty singleton factors with incompatible values could defeat the inference. The rejecting witness can vary with the term. Bounding the number of queried cells is a separate switching argument.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no direct use. A shared link in two plaquette constraints already makes global feasibility stronger than the individual tests. The certificate could explain failed local branches of a finite proof search, with no control of a partition function.
