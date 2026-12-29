---
name: Conditional entropy from recursive three-color completion
does: Convert local one-hot flags into a tree of two-reader decisions and compute optimal weighted pair entropies recursively.
use_when: Each of three parties sees only its own color occurrences and the useful reader pair changes along a path.
kind: construction
field: Algebraic complexity
status: proved
checked: CHECKED by Codex — verified local weights, uniform auxiliary costs, factorial cancellation and zero-price recurrence. The optimized numerical witnesses were not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Complex-Matrix-Multiplication-Below-2.258-and-Rectangular-Bounds-September-24-2026/Complex-Matrix-Multiplication-Below-2.258-and-Rectangular-Bounds-September-24-2026.pdf §3, completion lemma, §§9–11, conditional labels, completion trees and score optimality
found: 2026-12-26
---

## Statement

**PROVED.** Consider a finite complex trilinear tensor of border rank at most \(R\ge1\) on parties \(X,Y,Z\). Its supported monomials have exactly one of three colors. Each party can tell from its own coordinate whether its color occurs. Conditional on any one color suppose there is a finite tree distinguishing its monomials, each branching readable from either of two specified parties separately given the prefix. This pair may depend on the node.

Take \(m\ge2\) copies and choose a center color \(i\). A legwise degeneration keeps just words using at most one distinct color other than \(i\). All-\(i\) has new color \(i\), other words the unique noncentral color. One can repeat and finally delete one color. For the resulting readable tree and a probability law on its leaves set
\[
 r_{UV}=\sum_{\text{nodes read by }U,V}\Pr(\text{node})\,H(\text{child}\mid\text{node})
\]
in nats. Let \(b\) be the product of the completion sizes, and assume the final tree is nonempty. Assign \(\lceil e^{nr_{XY}}\rceil,\lceil e^{nr_{XZ}}\rceil,\lceil e^{nr_{YZ}}\rceil\) to the three shared matrix indices. For every \(\epsilon>0\) the resulting matrix multiplication has arithmetic cost \(O_\epsilon(e^{n(b\log R+\epsilon)})\) over \(\mathbb C\).

## Why it works

**CHECKED.** Give the center leg weight one exactly when every position is the center color. Give each other leg weight one exactly when its own color appears somewhere. Use zero otherwise. Sum the three weights. Weight one survives, weight two vanishes. Given noncentral color \(j\), either the \(i\) or \(j\) owner sees the full binary word. Recurse within positions. After deleting one final color both remaining owners see the split.

For rational leaf frequencies, at node \(\nu\) with count \(s\) and child counts \(s_i\), the number of words is \(K_\nu=s!/\prod s_i!\). Use [shared-leg separation](shared-leg.md) once per node, retaining all preceding labels on every side. Even across different positions the prescribed counts are fixed and one auxiliary tensor distributes over the direct sum. The product of the \(K_\nu\) telescopes to the leaf multinomial, canceling the auxiliary rank charges up to \(e^{o(n)}\). Pairing dimensions multiply on each reader pair. **CITED** the asymptotic sum inequality and its rectangular consequence in §2 turn this into the exponent bound. Approximate real laws by types.

**PROVED optimization.** With nonnegative prices \(\eta_{ij}\) on pair entropies, let \(V_i\) be the maximum weighted entropy below color \(i\), initially computed bottom-up by weighted log-sum-exp of child scores. Update simultaneously by
\[
 V_i'=m V_i,\qquad
 V_j'=\eta_{ij}\log\left[(e^{V_i/\eta_{ij}}+e^{V_j/\eta_{ij}})^m-e^{mV_i/\eta_{ij}}\right].
\]
Terminate on \(i,j\) by the weighted log-sum-exp of the two scores. At zero price take the maximum over allowed words, **still excluding** all-\(i\) from the \(j\) update. This follows by maximizing entropy plus expected child score.

## Limits

A function of the pair jointly does not suffice. Every step needs separate readability. The number of completion steps stays fixed in the type limit. The method pays for all copies even in deterministic branches.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** Tensor support of a trivalent invariant in center parity permits zero or two odd legs. The all-even triple prevents the naive one-hot encoding by the unique even leg. Removing it would change the trace.
- **ARGUED — Rectangular matrix multiplication (2026-12-26), worked in the source.** The score recurrence tests new scripts without enumerating leaf laws. A certificate for a finite family says nothing about optimality over unrestricted trees.
