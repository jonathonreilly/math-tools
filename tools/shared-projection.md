---
name: Two projection costs for three parity sections
does: Thin zero-sum triples to parity-injective coordinate projections while paying only two independent residue choices.
use_when: A linear relation fixes the third label and collisions inside each fibre are controlled in expectation.
kind: construction
field: Additive combinatorics and information theory
status: proved
checked: CHECKED here, conditional probability, Jensen direction, optimized scale and decoding by hand
source: https://arxiv.org/pdf/2612.32114v1 §§2–4 pp. 2–4, Lemma 2 and equations (6)–(8)
found: 2026-12-22
---

## Statement

PROVED. Let $B$ be a finite nonempty subset of $\mathbb Z^n$, $T$ the number of ordered triples from it summing to zero, and $K$ the largest fibre size under reduction modulo two. If reduction modulo a prime $p$ is injective on $B$, one can retain at least
\[
 \frac{T}{p^2}\left(1+\frac{K-1}{p}\right)^{-3}
\]
triples so that parity determines the entire vector separately in each coordinate projection. The three lookup tables may differ. For $n\ge2$, allowing a choice of $B$, the source obtains at least $(2\sqrt3)^n/(27\sqrt{3\pi n})$ triples.

## Why it works

Use one uniform linear functional $h:\mathbb F_p^n\to\mathbb F_p$. Within each (parity, value of $h$) class select one representative uniformly, independently per class and position. CHECKED conditioned on $h$ the survival chance is $1/(ijk)$ for class sizes $i,j,k$. Each competing vector collides with probability $1/p$, so $\mathbb E(i+j+k)\le3(1+(K-1)/p)$. AM–GM then Jensen on $s^{-3}$ give the factor above. Keep the largest class of $(h(x),h(y))$ among survivors. The third label is forced.

For the ball construction write $\omega_n$ for the volume of the Euclidean unit ball. Choose radius $R$ by $\omega_n(R/2)^n=\lambda p$ and take all lattice points inside. For fixed $n\ge2$ let $p$ grow. Parity cubes of side two give $K\le(\lambda+o(1))p$. Rounding two vectors in the ball of radius $R-\sqrt n$ whose sum stays inside that ball gives $T\ge(1-o(1))4^n\lambda^2p^2P_n$ where $P_n$ is the probability two independent uniform unit-ball vectors sum into the ball. CHECKED $\lambda^2/(1+\lambda)^3$ peaks at 2. Two caps cut at distance $1/2$ give $P_n\ge(\sqrt3/2)^{n-1}/(8\sqrt{\pi n})$ by integrating over $[1/2,1/2+1/(4n)]$ and bounding the half-ball integral by $\sqrt{\pi/n}$.

## Limits

Difference $x-y$ determines the parity of $z$, hence $z$, then $x,y$ since doubling is injective over the integers. This last step fails in characteristic two. I did not check the separate equal-support type-class refinement.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. Centre parities forget continuous holonomy and thinning gives a lower count without controlling omitted weight.
- Katz–Tao restricted sum–difference exponent and repeated GHZ (2026-12-22) — PROVED applications. Project differences injectively to the real line by a generic functional. For GHZ answer with the second bit of the lookup entry modulo four. The sum of three low bits is twice the OR of the first two, so high bits have the required XOR.
