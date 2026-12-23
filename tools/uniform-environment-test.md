---
name: Uniform environment measurement by flagged minimax
does: Exchanges the order of input and measurement choice for conditional mutual information.
use_when: For each input one can reveal a finite classical record but the record depends on the input.
kind: local-to-global
field: Quantum information
status: proved
checked: Codex checked the purification flag, separating hyperplane and retained randomization index.
source: https://arxiv.org/pdf/2612.34269 §15 Lemma 15.3 p. 50 and Proposition 15.5 p. 51, credited there to [15]
found: 2026-12-22
---

## Statement

PROVED in the paper following earlier work — Fix a finite-dimensional quantum channel and a Stinespring environment. Assume \(b>0\) and that for every pure input including a purifying reference \(R\), the joint output \(RS\) has a finite classical extension \(RSZ\) with \(I(R:S\mid Z)\le b\). Then one finite POVM on the fixed environment, chosen before the input, achieves \(I(R:S\mid Z)\le2b\) for all joint inputs. A classical extension is an ensemble averaging to that output. The conditional information is the ensemble mean of the mutual information.

## Why it works

CITED — Each ensemble is realized by measuring the purification, grouping outcomes if necessary. Fix a measurement \(M\) and use the canonical purification of system density \(p\). The resulting \(f_M(p)\) is continuous. Purify a mixture using a coherent flag in the reference. Dephasing the flag cannot increase the information. The chain rule then gives the average of the component values plus nonnegative flag information, proving concavity.

CHECKED — The strict open sets \(f_M<2b\) have a finite subcover. The downward closure of the vectors of their values is closed by compactness and convex by concavity. Separate it from the constant vector \(2b\). The normal pointing toward that vector is nonnegative by downward closure. Normalize its entries to probabilities, mix measurements and keep the random choice in the classical output. This gives the weighted mean exactly. Processing the reference covers mixed inputs.

## Limits

Dropping the choice from the record can change conditional information. For example independent fair bits \(X,Z\) and \(Y=X\oplus Z\) have zero unconditioned information and one bit conditional on \(Z\). The proof needs slack for the cover. The new application is the single bath record across inputs, not a new separation theorem. I did not verify the per-input physical estimates.

## Tried on

- Yang–Mills (2026-12-22) — Failed for unconditional clustering. If two separated observations are the same fair bit and the record reveals it, conditional information vanishes while the shared signal remains perfect. One must also control information in the record itself.
