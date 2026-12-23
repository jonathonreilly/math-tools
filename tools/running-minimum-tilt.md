---
name: A product potential for repeatedly tilted coordinates
does: Bound the number of coordinates needing a changed conditional law independently of the number of visits.
use_when: A pathwise likelihood cap is available and one predictable label changes per step.
kind: concentration
field: Martingale probability
status: proved
checked: Codex checked the conditional update, minimum reset and terminal generating function by hand.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000200-adaptive-coin-flipping-bound/adaptive-coin-flipping-bound.pdf (§4, pp. 6–7, second case of Theorem 1.1)
found: 2026-12-22
---

## Statement

**PROVED** in the likelihood calculation of the source. Let \(P\) be a finite probability tree with positive transitions on its edges. At each node choose a label \(i\in[n]\) before taking the step. The new transition is the old one times \(\rho\), of conditional mean one under \(P\) and bounded below by \(e^{-\delta}\), \(\delta>0\). Write \(Q\) for the tilted law. Let \(L_i\) multiply the factors on visits to \(i\) and \(m_i\) be its running minimum, both initialized at 1. Assume \(\prod_i L_i\le B\) at every leaf.

Under \(Q\), conditionally on the leaf, mark labels independently with probabilities \(1-e^{-\delta}m_i/L_i\). Their count \(K\) satisfies
\[
 \mathbb E_Q(1+\delta)^K\le\sqrt B\,e^{3n\delta^2}.
\]
Thus \(K>t\) has probability at most this bound divided by \((1+\delta)^t\).

## Why it works

**CHECKED.** Write \(u_i=\log(L_i/m_i)\). The potential \(\Phi_i=(m_i+L_i)/(2\sqrt{m_i})=\sqrt{L_i}\cosh(u_i/2)\) is affine in the new likelihood at fixed minimum. When a new low \(l<m_i\) is reached, resetting removes \((\sqrt{m_i}-\sqrt l)^2/(2\sqrt{m_i})\). Only one factor moves, so \(\prod\Phi_i\) is a \(P\)-supermartingale. For the mark probability \(p_i\le\delta+u_i\), completing the square gives
\(1+\delta p_i\le1+3\delta^2+u_i^2/8\le e^{3\delta^2}\cosh(u_i/2)\).
Multiply and change measure. One square root of the density pays for the potentials, the other is at most \(\sqrt B\).

The marks also admit a progressive realization. Start unmarked with probability \(e^{-\delta}\). At a visit let \(g=e^{-\delta}m_i/L_i\). Use the old transition when unmarked and multiply it by \((\rho-g)/(1-g)\) otherwise. Bayes gives unmarked probability \(g/\rho\) after the step. Thin those survivors by \(m_i^{new}/m_i\). This preserves conditional independence. I did not check the entire optimization over decision trees.

## Limits

A small average relative entropy does not supply the stated pathwise cap. Marks are charged per label. Splitting labels at every visit loses the point of the bound.

## Tried on

- **Yang–Mills (2026-12-22), CHECKED failure for raw signs.** At fixed unoriented link and exterior the signed Wilson field can exceed \(4\beta\) near the identity. Relative to a fair sign, the less likely conditional sign then has likelihood ratio at most \(2e^{-8\beta}\), forcing \(\delta\ge8\beta-\log2\). **ARGUED, open for physical patches.** Group repeated reveals by a fixed patch and test the minimum patch likelihood and maximum joint density before applying the counting bound. A separate group-specific input would still be needed.
