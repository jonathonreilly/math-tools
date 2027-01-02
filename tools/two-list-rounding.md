---
name: Rounding two overlapping fractional lists to one set
does: A large dot product produces a common t-set with each deficit charged to the other list's excess plus a sharp rounding loss of one eighth.
use_when: Two lists of edge frequencies must be rounded simultaneously with additive error independent of the ground set.
kind: comparison
field: Extremal set theory
status: proved
checked: CHECKED by Codex — supporting-line proof by hand, improved exchange inequality and tight example in Lean 4.36.0
source: https://github.com/Javilop/erdos-616-local-transversals/blob/07da9a8fb6502ae5384d63bab404ec592ed3eb09/paper.pdf §5 Lemma 5 p. 5 for loss 1. The sharp constant below is a scan derivation.
found: 2026-12-26
---

## Statement

PROVED. On a finite set of at least $t$ elements, $t$ a positive integer, let $f,g\in[0,1]$ pointwise, $\sum f\le t+e_f,\sum g\le t+e_g$, $e_f,e_g\ge0$ and $\sum fg\ge t-\beta$. Some $|X|=t$ satisfies
$$\sum_X f\ge t-\beta-e_g-1,\qquad \sum_X g\ge t-\beta-e_f-1.$$

**ARGUED strengthening derived here.** Under exactly these hypotheses put $D=\sum fg$. The same set can be chosen to satisfy
$$\sum_X f\ge D-e_g-\tfrac18,\qquad \sum_X g\ge D-e_f-\tfrac18.$$
The universal loss $1/8$ is optimal. This is an improvement of the stated lemma. No priority claim or change to the paper's main asymptotic constant is intended.

## Why it works

PROVED ingredient. Put $f_p=pf+(1-p)g$ for $0\le p\le1$. Use $f_{1-p}$ as a fractional selection, truncating excess mass at cost at most $p e_g+(1-p)e_f$ or filling any deficit. The top $t$ entries of $f_p$ do at least as well. The paper rounds on a face of tied maximizers, bounding one swap by 1.

CHECKED sharpening. For each $t$-set put $A_X=\sum_X f+e_g-D$ and $B_X=\sum_X g+e_f-D$. Minimize the convex piecewise linear function
$$H(p)=\max_X\{pA_X+(1-p)B_X\}.$$
Keep the square term in $f_pf_{1-p}=fg+p(1-p)(f-g)^2$. The fractional selection shows $H(p)\ge p(1-p)Q$, $Q=\sum(f-g)^2$. At a minimum at 0 there is an active line with slope $A_X-B_X\ge0$ (right derivative), hence both scores are nonnegative. At 1 take a nonpositive active slope. In the interior a zero active slope also finishes.

Otherwise there are active lines of both signs. Every active set takes all entries strictly above the cutoff in $f_p$ and fills from its ties. Exchange elements within the ties one at a time along a path between opposite slopes. At a crossing take successive sets $X,Y$ of slopes $s<0<t'$ and put $d=t'-s$. Writing $u,v$ for $f-g$ on the entering and leaving elements gives $d=u-v$, so $d^2\le2(u^2+v^2)\le2Q$. The lower scores on these two sets are $A_X$ and $B_Y$. Their weighted average satisfies
$$
pA_X+(1-p)B_Y=H(p)-p(1-p)d
\ \ge\ p(1-p)(d^2/2-d)\ \ge -1/8 .
$$
Select the larger lower score. Equivalently, the rounding cost after the square surplus is at most $p(1-p)(1-(d-1)^2)/2$. A minimizing breakpoint can be found by checking endpoints and pairwise ties of the entry lines.

CHECKED sharpness. Take $t=1$, $f=(3/4,1/4)$, $g=(1/4,3/4)$, both excesses zero. Then $D=3/8$ and either singleton has lower score $1/4-D=-1/8$. The [Lean proof](../work/2026-12-23/b01/TwoLists.lean) checks the product identity, exchange estimate, weighted lower bound, the disjunction for the two adjacent sets and the scaled example. The selection of the breakpoint and adjacent sets is a hand argument.

## Limits

CHECKED extension. The proof also works for any nonempty finite family of admissible $t$-sets if (i) for every $p$ the corresponding maximum $H(p)$ has the same fractional lower bound and (ii) any two maximizing sets can be joined by single exchanges through maximizers. For example, partition the ground set into parts with exact quotas summing to $t$ and enough elements per part. Assume the two list masses in each part are at most its quota plus nonnegative excesses totaling $e_f,e_g$ respectively. Perform fractional adjustment separately in each part and swap within tied positions in each part. The total loss is still $1/8$ independent of the number of parts.

Two objectives yield a one-dimensional supported face. The same crossing argument fails with three independently constrained objectives. I did not audit the paper's full construction of the three initial sets.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Rounding two observables gives no control of the multiplicity of untested modes.
- Erdős 616 (2026-12-26) · PROVED use. Apply to frequencies in different edge lists. Independence of the two draws converts mean intersection to the dot product.
