---
name: A surviving Newtonian difference from interleaved sheets
does: Change a cancelling mixed difference into an area-order term by making one relative displacement cross zero.
use_when: Translation differences of long-range kernels compete with their diagonal self-costs.
kind: counterexample
field: Potential theory and quantum information
status: proved
checked: CHECKED the large-area limit by dominated convergence, the thickness correction and the determinant threshold.
source: https://arxiv.org/pdf/2612.39828v1 §§III–IV (9), (18), (21)–(23), Appendices A2 and E (E11)–(E17)
found: 2026-12-26
---

## Statement

PROVED at leading order. Take two identical uniform square plates of width $W$, thickness $t>0$ and mass per area $\Sigma>0$. Define $F(z)$ as their mutual integral of $1/|x-y|$ against both mass measures, aligned at normal separation $z$ (allow overlap for the self term). Fix normal shift $L\ge t$, initial separation $d\ge t$ and $|L-d|\ge t$. As $W\to\infty$,
$$\frac{F(0)-F(L)}{W^2}\to 2\pi\Sigma^2(L-t/3),\qquad
\frac{2F(d)-F(d+L)-F(d-L)}{W^2}\to4\pi\Sigma^2(L-d)_+.$$
For gravitational constant $G>0$ take $S_{AA}=S_{BB}=-G[F(0)-F(L)]/4$, $S_{AB}=-G[2F(d)-F(d+L)-F(d-L)]/8$, $J=-2S$. Then $4S_{AB}^2>\det J$ eventually if $d<L-(L-t/3)/\sqrt2$, and eventually fails for the reverse strict inequality.

## Why it works

CHECKED. First subtract the kernels at separations $a,b$. The lateral overlap divided by $W^2$ is bounded by one and tends to one. The difference has integrable $O(r^{-3})$ tail and at worst $1/r$ near zero. Its plane integral is $2\pi(|b|-|a|)$ by radial integration. Average the relative depth with density $(t-|w|)_+/t^2$, giving $\mathbb E|w|=t/3$ and $\mathbb E|z+w|=|z|$ for $|z|\ge t$. The cusp survives only for interleaving. The determinant test reduces to $|S_{AB}|>|S_{AA}|/\sqrt2$. In the paper the test comes from the two single-flip directions of the partial transpose.

## Limits

No decision at equality, no finite-width error rate. The determinant interpretation uses the paper's two-qubit noise model. I did not check the optimization over all conditional probes.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. A warning for translated-sheet cancellations. Test whether ordering changes in one branch of a mixed difference before taking its absolute value. This Newtonian limit also works for a scalar field, so by itself it cannot distinguish SU(2).
