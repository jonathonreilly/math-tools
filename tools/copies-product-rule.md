---
name: A product rule with no constant, from many independent copies
does: From a counting inequality with bounded loss, to an exact multiplicative inequality for energies, by the law of large numbers over independent copies.
use_when: An inequality for a composition or product holds up to a constant or a lower-order term, and independent copies of the objects are available.
kind: local-to-global
field: Number theory, continuous geometry
status: proved
checked: source: Lean proof with the three standard axioms, statements read here, not compiled here; independent checks listed at https://math.mit.edu/~drew/gln/ (4 of 8 passed, none failed, on 2026-12-29). Statement and structure of the proof read; not re-derived.
source: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/CurveSquare/Composition/Main.lean (compare, E_le, E_adj_conv), https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/CurveSquare/Composition/LargeNumbers.lean
found: 2026-12-29
---

## Statement

Let $V(\psi;w,w')$ be the largest section count of the bundle attached to a profile $\psi$ in a box of widths $w,w'$, and let $E(\psi)=\sup_{a,a'\ge0}\,[aa'-V(\psi;\text{mass}+a,\text{comass}+a')]$ be its defect from the full area. For two continuous profiles of finite defect, the convolution $\tilde\varphi*\psi$ has finite defect and $E(\tilde\varphi*\psi)\le E(\varphi)E(\psi)$.

## Why it works

Cut the two factors into small cells. Put each cell on its own set of sites, so that the cells are independent, their real-valued ranks multiply and their degrees add. Repeat $n$ times. By the law of large numbers the total is typical, the counts scale like $n^2$ and the losses are of lower order. Divide and let $n\to\infty$.

## Limits

Needs true independence of the copies, sizes that multiply, and a count that scales homogeneously. The largest eigenvalue below the top does not improve under copies: $T\otimes T$ has the same second eigenvalue as $T$. So the copies must act on a count or a trace, not on a gap directly.

## Tried on

- Yang-Mills mass gap (2026-12-29): for a fixed torus the lane already has $Z(t+s)-1\le(Z(t)-1)(Z(s)-1)$ for normalized traces. That is the same rule, with whole-number multiplicities in place of copies. What is missing is a count that stays bounded when the volume grows. Outcome: open, FINISH row 2746.
