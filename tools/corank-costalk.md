---
name: Recovering determinantal multiplicities from costalk classes
does: Read the multiplicities and normalized twists of corank strata by triangular Gaussian-binomial inversion.
use_when: A filtered extension has zero boundary costalks but its pure pieces have known Grassmannian fibers.
kind: algebraic
field: Geometric representation theory
status: conditional
checked: Reader checked smallness, both inversions and an obstruction to the literal direct-sum argument
source: https://arxiv.org/pdf/2612.40872 §4.4.3, Propositions 4.5 and 4.7, Corollary 4.6, pp. 19–21
found: 2026-12-26
---

## Statement

PROVED geometry. On $n\times n$ complex matrices let $X_s$ be the locus of corank at least $s$, $0\le s\le n$. Resolve it by adjoining an $s$-plane in the kernel. This is a smooth vector bundle over $\mathrm{Gr}(s,n)$, proper over $X_s$ and an isomorphism at corank $s$. At corank $r\ge s$ its fiber is $\mathrm{Gr}(s,r)$. CHECKED the smallness margin $(r^2-s^2)-2s(r-s)=(r-s)^2>0$ when $r>s$. CITED small-map identification of the normalized pushforward with the intersection complex.

CHECKED conditional inversion. Suppose additive costalk classes in a filtration give
$$\sum_{s=0}^r(-1)^s\binom{r}{s} f_s=1_{r=0}\quad(0\le r\le n).$$
Then $f_s=1$ for every $s$. Suppose further that each resulting constituent has just a single integral half-twist index $e_s$ and the graded classes, after removing a common power, give
$$\sum_{s=0}^r(-1)^{e_s}v^{sr+e_s}{r\brack s}_{v,\mathrm{sym}}=1_{r=0},\qquad
{r\brack s}_{v,\mathrm{sym}}=v^{-s(r-s)}{r\brack s}_{v^2}.$$
Here $v$ is formal and the last binomial is the ordinary Gaussian polynomial at $v^2$. Then $e_s=-s$. These are the normalized equations needed for the open-rank extension in the paper.

## Why it works

CHECKED. Both systems are triangular. The ordinary binomial identity verifies the first solution. At $e_s=-s$ the second left side is $\sum_s(-1)^s v^{s(s-1)}{r\brack s}_{v^2}=\prod_{j=0}^{r-1}(1-v^{2j})$ by the finite binomial product. The diagonal monomial determines each next integer uniquely.

## Limits

CHECKED warning. Use additivity in the Grothendieck group. On p. 20 the proof attributes zero boundary costalks to the direct sum of graded pieces. For $n=1$ the full-support intersection complex alone has nonzero costalk at zero ($\mathbb Q[-1]$ ignoring twists), which a direct sum cannot cancel. It is the extension $Rj_*$ from the open locus that has vanishing boundary costalk. Passing through the filtration gives cancellation of classes. I did not verify the equivariance, single-twist input, or all functorial identifications. The general divided-power extension is sketched in Remark 4.9.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Alternating class cancellation supplies no norm estimate on weighted rank-deficient configurations. No direct use.
