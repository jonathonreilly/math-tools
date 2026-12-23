---
name: Uniform rational factors preserving images at rank drops
does: Splits a bounded-degree rational curve at its generic rank with uniform derivative control and exact pointwise images.
use_when: A generic basis of the column space gives extra vectors at isolated singular parameters.
kind: algebraic
field: Real algebra and smooth analysis
status: proved
checked: CHECKED the double factorization, normalization and quantifier order by hand.
source: https://hexagonmath.org/2612.05748v1 §2, real factorization theorem and §§2.7–2.8
found: 2026-12-22
---

## Statement

PROVED. Fix positive integers $b,q$, nonnegative integers $D,m,r$ with $r\le\min(b,q)$, and $a>0$. Write $\|M\|_s$ for the largest supremum Frobenius norm of derivatives of orders zero through $s$ on $[-a,a]$. There are integers $s,E\ge0$ and $K>0$ depending only on these data. Every real rational $b$ by $q$ matrix $M$ regular on that interval, with numerator and denominator degrees at most $D$ in each entry and generic rank $r$, has regular rational factors $M=CL$ of inner dimension $r$ and entry degrees at most $E$ such that
$$\mathrm{im}\,C(t)=\mathrm{im}\,M(t)\quad\text{throughout the interval},\qquad
\|C\|_m+\|L\|_m\le K\sqrt{\|M\|_s}.$$

## Why it works

PROVED. Argue by contradiction with putative failures at $s=E=K=n$. Normalize each nonzero input by its $n$th norm. All fixed derivatives become bounded along the sequence. Take an ultraproduct and the real closure of the field generated over the reals by the finitely many coefficient classes. The induced valuation has finite rank. Saturate the generic image in the ring of regular functions with derivatives finite in that valuation, inducting by rank-one coarsening. Then pull back the original regular column module to the saturated basis and adjust the lattice to retain its pointwise zeros.

CHECKED. The adjustment supplies $M=CL$ and $C=MW$ with $W$ regular, so both image inclusions persist on evaluation. Saturating alone would replace $\mathrm{diag}(t,1)$ by a full basis at zero. Fixed factor degrees and bounds are first-order using nonzero denominators, polynomial identities and $\forall t\,\exists z$ for each column image. CITED transfer returns the fixed bounds to a set of indices in the ultrafilter. Rescaling both factors by the square root of the input norm contradicts failure.

## Limits

ARGUED. The proof gives no practical values of $s,E,K$. I did not independently verify the valuation induction or integral lattice adjustment. Avoid assuming that $W$ has the same bounds as the factors.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. Test a fixed-size rational ansatz for a projected response near a rank change. Unbounded matrix sizes, degrees or parameter derivatives remove this uniformity. No cutoff control follows.
