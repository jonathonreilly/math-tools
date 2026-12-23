---
name: Finite lifting of parameterized smooth relations
does: Factors an entire smooth family in a varying kernel through finitely many smooth base columns even at rank drops.
use_when: There is one real base variable and no constant-rank hypothesis.
kind: algebraic
field: Smooth algebra and analysis
status: proved
checked: CHECKED Fourier weights, residual rank and the passage from image factors to relations by hand.
source: https://hexagonmath.org/2612.05748v1 §1 finite relation theorem, §§2–4 rational factors, smooth induction and coding
found: 2026-12-22
---

## Statement

PROVED. For an open nonempty real interval $I$, any open $Y\subseteq\mathbb R^k$ with $k$ finite, and smooth real matrices $A(x)$ of size $p\times q$, $B(x,y)$ of size $q\times1$ with $AB=0$, there are smooth $C(x),H(x,y)$ with $AC=0$, $B=CH$. One may use $2W_q$ columns of $C$ globally and $W_q=(6^{q+1}-6)/5$ locally in $x$ retaining all of $Y$. The columns may depend on $B$.

## Why it works

PROVED. Localize in $Y$ by a locally finite partition and expand cutoff copies in real trigonometric bases. The Fourier columns $b_{jn}(x)$ still lie in the kernel. CHECKED. In each box choose increasing thresholds beyond which the first $s$ compact derivative seminorms decay as $(1+n)^{-3s}$. Multiply by $(1+n)^s$ at the largest passed threshold and divide the modes by this factor. Both sides now have square-summable derivatives. Further scale box $j$ down so its first $j$ column seminorms in square-sum norm are below $2^{-j}$. Inverse scaling in the modes is harmless by local finiteness. This gives $B=F(x)\Gamma(y)$ with $F$ a smooth Hilbert–Schmidt curve and $AF=0$.

PROVED hard input in §§2–3. Such a curve of rank at most $r$ locally factors $F=CL$ through $W_r$ columns with $\mathrm{im}\,C(x)\subseteq\mathrm{im}\,F(x)$. Prepare a finite-order pivot $h$ by CITED smooth division, shear off its multiples, and induct on the residual $hW-zy$ of the block matrix with rows $(h,y),(z,W)$. Its rank drops off the pivot zeros and the bound extends by closure. Uniform rational factors and derivative estimates permit gluing across flat zeros. Now $H=L\Gamma$. On an interval, two alternating disjoint families of supports suffice to concatenate local factorizations, using cutoffs equal to one on the partition supports on the opposite factor.

## Limits

ARGUED. This does not give a finite generating set for the entire kernel independent of the family. I did not independently verify the valuation and compactness arguments behind the uniform rational bounds or the flat-zero gluing. Width grows exponentially in $q$.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. Along one coupling parameter try factoring a fixed finite list of exact Ward relations across all source parameters. Reject if $q$ grows with the cutoff or if uniform norms of factors are required without derivative control. This does not bound a trace.
