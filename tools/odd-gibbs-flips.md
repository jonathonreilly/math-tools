---
name: Repeated odd flips with disjoint energy changes
does: Bounds an odd observable by a product of flip biases even when the flipped spin sets overlap.
use_when: Many transformations change the same test and charge distinct local interaction terms.
kind: decay-and-gaps
field: Gibbs measures
status: proved
checked: Codex — checked the exact paired identity, removal of a common term and a Wilson obstruction
source: https://hexagonmath.org/2612.08313v1 §3.2, cancellation by flips and removal of internal plaquettes
found: 2026-12-26
---

## Statement

PROVED in the binary model. CHECKED general form. On a space with reference measure \(\lambda\) take probability \(d\mu=w\,d\lambda\) with positive finite density. Let \(T_i\), \(1\le i\le m\), be measure-preserving involutions for \(\lambda\). Write \(t_i=\log(w\circ T_i/w)\) and require \(t_i\circ T_j=t_i\) for \(j\ne i\). If \(F\in L^1(\mu)\) changes sign under every \(T_i\), then
\[
 E_\mu F=E_\mu\left[F\prod_{i=1}^m[-\tanh(t_i/2)]\right].
\]
In particular \(|t_i|\le c_i\) gives \(|E_\mu F|\le (E_\mu|F|)\prod_i\tanh(c_i/2)\).

## Why it works

CHECKED. Pair a point and its image, of weights \(u,v\). The signed difference is unchanged if the odd test is multiplied by \((u-v)/(u+v)\) at the first point and its negative at the other. All earlier factors are unchanged under the next flip. Spin supports can overlap.

PROVED refinement. Suppose the only common changed factor is \(e^{KD}\) with \(D=\pm1\) toggled by every flip and the remaining weight satisfying the hypothesis. For \(|F|\le1\) with the same \(F'=F\circ T_i\) for all \(i\), replace \(F\) by \(((1+\lambda_0 D)F+(1-\lambda_0 D)F')/2\), \(\lambda_0=\tanh K\). The error is \((1-\lambda_0D)(F-F')/2\). This cancels the shared weight up to a constant. The modified mass is at most two, giving error at most twice the product bound for the remaining terms.

CHECKED by [finite enumeration](../work/2026-12-26/b02/examples.py). Direct incidence on the \(3^4\) torus gives six changed plaquettes for each single link and either ten or twelve for each pair of distinct links. See the log.

## Limits

Oddness of the test and invariance of the log differences must both be established. This differs from a conserved spectral sector or a sign in a Poisson path expansion. I did not replay the paper’s full formalization.

## Tried on

- SU(2) Wilson theory (2026-12-26) — CHECKED, failed for the deterministic cost. On a four-torus with \(V\) sites and sides at least three, nonempty disjoint centre-flip defects each use at least six plaquettes. The product of the worst-case factors is at least \(1-2V e^{-12\beta}\), tending to one on the cited scalar trajectory. See [the calculation](../work/2026-12-26/b02/transfer.md). ARGUED. Test the actual averaged factors separately. Closed flips and the centre-even sector need other treatment.
