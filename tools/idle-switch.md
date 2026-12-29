---
name: Cancellation at the first unused gluing site
does: Uniformly bounded marked support and an exact replacement kernel express an uncut error through errors on cut systems.
use_when: An operation touches few slots but the auxiliary expansions needed to split an interface are unbounded.
kind: local-to-global
field: Gromov–Witten theory
status: proved
checked: CHECKED by Codex by regrouping by the outside data and deriving the error budget
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virasoro-Constraints-for-Projective-Complete-Intersections-September-24-2026/build/sections/sewing.tex#L338-L572 (§ on capped chains, busy bound and idle equality) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virasoro-Constraints-for-Projective-Complete-Intersections-September-24-2026/build/sections/detection.tex#L21-L80 (§ on primitive detection)
found: 2026-12-26
---

## Statement

**PROVED, extracted form.** For a finite ordered set $I$ of $b$ switches let $E_A$ be a tensor error with precisely the switches in $A\subseteq I$ cut. Work coefficientwise with finite sums. Group local terms by exposed pattern $p$ including retained slots, assignments and operation roles. Require a set $B(p)$ of fewer than $b$ switches covering their neighborhoods and all modified auxiliary labels. At $j=\min(I\setminus B(p))$ the outside data, pattern and busy set must match under toggling $j$, and the sums over inside histories with either choice must be equal tensors on all retained inputs. Absent terms count as zero. Then
$$
 E_\varnothing=\sum_{\varnothing\ne A\subseteq I}(-1)^{|A|+1}E_A .
$$
In particular exact vanishing on each cut system suffices.

## Why it works

**PROVED.** Apply the operator before extracting auxiliary coefficients. A quadratic constraint touches at most two existing auxiliary marks. Integrate the ordinary ones into the correspondence, preserving the *joint* evaluation of exposed marks. A local inverse pairing on the first page of a complex keeps the number of touched neighborhoods bounded. Choose more separated switches than this bound. At the first unused one the sum of the two-cap replacements equals the uncut contact form before contraction, including in replicas. Group first, then pair the opposite signs. Individual histories need no matching.

**CHECKED.** In the alternating sum, index pairs by $(p,A\setminus\{j\})$ and common outside data. If inside differences after outside contraction have norm at most $\epsilon_{p,A,\mathrm{out}}$, the residual costs at most the sum of these bounds over pairs. Even one pattern with one outside term can cost $2^{b-1}\epsilon$. This error estimate is a triangle inequality here.

## Limits

A product of separately matched marginals can lose joint correlations. An inverse depending on marks at other switches can invalidate the matching. The paper uses a second replica with a positive primitive Hermitian pairing only on the final target. Its comparison of virtual classes on resolved products was not independently checked.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, open only with quantitative replacement.** Keep the bulk identical on 16 sheets and change the boundary permutation. A localized expansion might cancel terms missing a seam. First test a representation winding around a short cycle. Even a single extra channel paired with the vacuum distinguishes the two gluings, so exact unrestricted equality fails. See the coverage note.
- **General Virasoro conjecture (2026-12-26), ARGUED, untested.** Try degenerations with known cut targets. A propagator that connects arbitrarily many switches after preintegration kills the support bound.
