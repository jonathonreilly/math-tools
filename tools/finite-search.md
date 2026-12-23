---
name: Uniform cutoff from a finite theory
does: Extracts a total computable threshold from failure of an infinite type in saturated models.
use_when: Compactness rules out unbounded bad examples but the original data involve undecidable real comparisons.
kind: logic
field: Effective model theory
status: proved
checked: CHECKED by Codex, quantifier order and termination argument by hand
source: https://arxiv.org/pdf/2612.33319v1#page=5 (§2.4, pp. 5–6 and §6.2)
found: 2026-12-22
---

## Statement

PROVED use, CITED proof-search machinery. CHECKED schema. Fix a finite first-order theory $T$ in an effective countable language true of every intended context, with context data named. Let $B(k,b)$ be an effectively generated sentence describing failure at candidate integer bound $b$ for parameter $k$. For standard integers $a\le b$, assume $T\models B(k,b)\Rightarrow B(k,a)$. Suppose for each standard $k$ no countably saturated model of $T$ satisfies every $B(k,b)$ for standard $b$. Then a total computable function $C$ gives $T\vdash\neg B(k,C(k))$ for each $k$.

## Why it works

CHECKED. Dovetail over bounds and finite derivations. Failure to halt gives by completeness a model for each candidate failure. A largest index handles any finite list. Compactness and a saturated elementary extension realize the forbidden type. Thus search halts. It need not find the least true bound. In the paper constants for the whole tuple and recursive partial sums keep the theory finite even when the number of terms varies.

## Limits

The hard part is validating a fixed theory whose nonstandard models still support the contradiction. Arbitrary true statements about a standard model are unavailable. I did not replay the paper's Lean proof or its dependencies.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open as a formulation test. Encode a violation of a uniform physical-side bound at every standard scale on one limiting family. First show that any finite set of such violations can be read on common meshes with the required order of limits. If a compact limit loses the strict defect, or if cutoff-dependent axioms are needed, proof search gives no estimate.
