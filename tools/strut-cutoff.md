---
name: Degree cutoff after removing Gaussian struts
does: Bound the finite input jet needed for formal Gaussian integration of diagrams.
use_when: Pairing arbitrarily many external legs can lower degree and threaten coefficientwise convergence.
kind: counting
field: Finite type invariants
status: proved
checked: CHECKED by Codex by half-edge counting and the connected-component formula. The surgery comparison was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/arhus-integral.html §§2, 5–6, QI 2.74 and QI 5.7–10
found: 2026-12-28
---

## Statement

**PROVED** QI 5.9 gives convergence for the source's normalized surgery series. **CHECKED** explicit cutoff. Over a field of characteristic zero use a finite set of leg colours. Extract the exponential of the quadratic struts (isolated edges joining two legs) with invertible symmetric matrix \(\Lambda\). Suppose the remaining series has finite support per degree in finite uni-trivalent graphs with no strut components and no vertexless circles. Input degree is half the total number of vertices. Contract all legs in pairs with fixed weights, for example entries of \(-\Lambda^{-1}\), retaining the trivalent vertices and using half their number as output degree. Then output through degree \(n\) needs only input through degree \(4n\). For connected nonempty inputs \(2n+1\) suffices.

## Why it works

**CHECKED**. If there are \(u\) legs and \(t\) trivalent vertices, each leg consumes one of the \(3t\) half-edges. Thus \((u+t)/2\le2t\). Complete pairing to degree \(\le n\) has \(t\le2n\). For connected input the first Betti number is \(1+(t-u)/2\), giving \(u\le t+2\). Disjoint three-legged stars saturate the first counting bound before diagram relations. Each surviving graph has finitely many matchings.

## Limits

An unlimited supply of struts permits unbounded input degree at fixed trivalent count. The cancellation of the strut exponential must precede truncation. The bound is for the perturbation after extraction. It is independent of pair weights and controls neither absolute convergence nor the size of the coefficients. In the application invertibility uses finiteness of first homology.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Use for finite bookkeeping after resumming quadratic insertions in a perturbative expansion. Test first for two-valent counterterms that can be inserted arbitrarily often. Those defeat this count unless resummed. No suppression of large orders or winding sectors follows.
