---
name: Extrinsic messages for a mixture of binary subcubes
does: Compute all outgoing likelihood ratios of a latent support constraint by summing class weights.
use_when: A single latent event activates a random subset of fair bits and fixes the others at zero.
kind: algebraic
field: Graphical models and quantum error correction
status: proved
checked: CHECKED by summing the two target states and testing the forbidden pair from the three-class example.
source: https://arxiv.org/pdf/2612.40386v1 equations (5)–(10), pp. 7–10, Appendix A.1, Proposition 1, pp. 20–21
found: 2026-12-26
---

## Statement

**PROVED** for the model. On a finite coordinate set $J$ draw a subset $c$ from a finite list with probabilities $\pi_c$. Given $c$, bits in $c$ are independently fair, all others zero. Given finite incoming log likelihood ratios $L_j$ for zero against one, set
\[
\nu_j=(1+e^{-L_j})/2,\qquad W_c=\pi_c\prod_{i\in c}\nu_i,\qquad S_j=\sum_{c\ni j}W_c,\qquad W=\sum_c W_c.
\]
The outgoing log ratio at $j$ excluding its own evidence is
$\log(1+2\nu_j(W-S_j)/S_j)$, or $+\infty$ when $S_j=0$. All messages cost $O(|J|+\sum_c(1+|c|))$ with incidence lists.

## Why it works

**CHECKED.** A class not containing $j$ sends its full weight to zero. A containing class sends $W_c/(2\nu_j)$ to both states. The incoming factor cancels exactly. For classes $\{1,3\},\{2,3\},\{3\}$ with positive weights, the third bit stays fair regardless of the other evidence. The pair $11$ on the first two bits has zero probability even though both marginals allow a flip. Treating the two as independent loses precisely this exclusion.

## Limits

The formula is exact locally. With independent latent factors and background bits combined by exclusive-or and parity observations, exact tree inference requires an acyclic factor graph, consistent evidence and exact messages including deterministic limits. **CITED** performance on loopy circuits and the physical noise approximation was tested numerically. I did not replay the simulations.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** A centre-parity surrogate would require a positive mixture of these subcubes. Every such mass function decreases under inclusion of the flipped set. An allowed closed surface with a forbidden proper subset already fails that representation without extra checks. The continuous representation weights remain outside it.
