---
name: One signed traversal through a hierarchy of flow maps
does: Sample one coordinate of a signed routed direction with bounded barrier cost even when walks cancel.
use_when: A path expansion is expensive and only a linear expectation is needed.
kind: computation-to-proof
field: Graph algorithms
status: proved
checked: Codex checked the signed law, barrier remainder and finite descent bound
source: https://hexagonmath.org/2612.05937v1 §§1.3, 2, 6 and 7, pp. 6–7, 91 and 98–99
found: 2026-12-22
---

## Statement

PROVED sampling law. Represent a signed vector $f$ on edges of positive lengths $\ell_e$ by a random signed edge or null with probability difference $\Pr(e,+)-\Pr(e,-)=\ell_e f_e/D$, $D>0$. Suppose a coarser sampler represents $p_a$ with lengths $l_a$ and mass $D$. Each coarse edge has a reference walk, possibly random with fixed conditional law independent of the arriving sign, of length at most $l_a$. Let $T_{ea}$ be expected signed traversal counts. Refine by drawing each occurrence with probability $\ell_e/l_a$, multiplying orientations, using null for leftover probability. This represents $Tp$ with the same mass. Mix independent descriptions by their masses to represent sums.

CHECKED unrounded variant. For $z_e>0,\delta>0$, set $\psi(z)=-\log(z/\delta)$ above $\delta$ and $\delta/z-1$ below. Use $\ell_e=-\psi'(z_e)$. If $(r-\ell)\cdot f\le-2\rho D$, updating the sampled coordinate by $\pm\eta/\ell_e$, $0<\eta<1$, changes $r\cdot z+\sum\psi(z_e)$ in expectation by at most $-2\rho\eta+\eta^2/(1-\eta)$.

## Why it works

Multiply the signed mass $l_a p_a/D$ by $\ell_e T_{ea}/l_a$ and sum. The mean step is $\eta f/D$. For $w=-\psi'=\max(1/z,\delta/z^2)$ we have $zw\ge1$ and $w(z-t)\le w(z)(1-w(z)t)^{-2}$ for $0\le t\le\eta/w(z)$. Convexity of $w$ controls the opposite step too. Integrating the excess over the tangent gives the displayed remainder.

## Limits

Mass must cover the walk before cancellation. Variance can be large even for a zero net flow. These auxiliary iterates need not conserve flow. The source rounds lengths and verifies a reconstructed flow separately. I did not audit the full running-time proof.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open for proposing a signed expansion of a seam derivative. Price opposite traversals before cancellation. If the absolute mass divided by the signed signal diverges with cutoff, this alone gives no uniform estimate or proof.
