---
name: Negative moments of the best pair of color axes
does: Pay a sixth inverse Gram moment uniformly on an open Wilson slice by choosing from a fixed list of loop pairs.
use_when: A singular estimate can use any well-conditioned pair from a family but one prescribed pair has a divergent moment.
kind: concentration
field: Compact groups and integral estimates
status: conditional
checked: CHECKED local derivation, including the Haar distribution and both ends of the tail, numerical budget in Quarter.lean
source: https://arxiv.org/pdf/2612.36478 §5 Lemmas 5.6 and 5.10 pp. 29, 33–35 for the largest Gram minor. Local extension using LIBRARY commutator-tail.md and line-holonomy.md
found: 2026-12-27
---

## Statement

**CHECKED local extension.** Let $m$ pairs of unit quaternions $(H_a,G_a)$ be words in random variables. For each of the $2m$ words require a private list of variables read by no other word. Given everything outside its list, its density relative to Haar lies between $1/2$ and $3/2$. Put
$$\Delta=\max_{a\le m}|\operatorname{Im}H_a\times\operatorname{Im}G_a|^2
=\max_{a\le m}\frac{1-\operatorname{Re}(H_aG_aH_a^{-1}G_a^{-1})}{2}.$$
For $0\le u\le1$,
$$\Pr(\Delta\le u)\le\left[\min\{5u,\ 1-(1-u)^{3/2}/6\}\right]^m.$$
Hence $\mathbb E\Delta^{-s}<\infty$ for $0<s<m$, and $\mathbb E\Delta^{-6}<2$ for $m\ge12288$. The exponent range is sharp for independent Haar words. No independence between pairs is required for the upper bound.

**CHECKED Wilson instance.** Take SU(2) with the usual Wilson factors $\exp(\beta\operatorname{Re}U_p)$ and $\beta\ge0$. Use a periodic spatial slice, interior in time, even under an open path integral with arbitrary integrable nonnegative end weights of positive finite mass depending only on the end slices. Take all spatial periods at least $D\ge\max(160,\lceil9\pi^2\beta\rceil)$. Choose 24576 distinct parallel straight winding lines in direction 1 at distinct transverse positions. Transport them to one basepoint by paths in directions 2 and 3 in the starting plane. Pair them in advance. A slice can now supply $\Delta$ before knowing the comparison kernel.

## Why it works

**CHECKED.** The commutator identity follows by comparing $HG$ with $GH$ in the Euclidean norm on quaternions. For independent Haar $H,G$, write $r=|\operatorname{Im}H|^2$. Spherical slicing on $S^3$ gives density $(2/\pi)\sqrt{r/(1-r)}$. For a fixed unit imaginary axis $v$ the scalar $|\operatorname{Im}G\times v|^2=(1-v\cdot\operatorname{Ad}(G)v)/2$ is uniform on $[0,1]$ because the rotated axis is uniform on the sphere. Thus the single Gram determinant has law $rZ$ with independent uniform $Z$. In particular
$$u\le \Pr(rZ\le u)\le u\,\mathbb E(1/r)=2u,\qquad
\Pr(rZ>u)=\frac2\pi\int_u^1\frac{r-u}{\sqrt{r(1-r)}}\,dr\ge\frac{8}{3\pi}(1-u)^{3/2}.$$
The lower bound uses $1/\sqrt r\ge1$. The density hypotheses cost $(3/2)^2$ on the small event and give at least $(1/2)^2$ of the Haar complement. This remains true multiplied by any nonnegative function of the other words. First integrate the private list for $H$, leaving a Haar integral depending on $G$, then integrate the private list for $G$. Subtract the lower estimate from the untouched total mass to bound the small event. Repeat for the remaining pairs. Under independent Haar the lower probability $u^m$ proves sharpness by integrating the tail.

For $m\ge12288$ use $1+6\int_0^1u^{-7}\Pr(\Delta<u)\,du$. Below $1/10$ the integral with its factor 6 is at most $6\cdot10^6\,2^{-m}/(m-6)$. From $1/10$ to $15/16$ it is at most $10^6(383/384)^m$. Each is at most $10^6\,2^{-32}$ since $2\cdot383^{384}\le384^{384}$. The rest including 1 is at most $(16/15)^6$. Their sum is below 2.

**CHECKED geometry.** In the Wilson instance $D^2\ge24576$. No square meets two selected links of one straight line. Condition on the full exterior of that line, including any time boundary data. Each of its links sees at most six plaquettes. The one-block estimate of [line-holonomy](line-holonomy.md) gives an error at most $1/2$ even after the fixed stem conjugation. This proves the claim for the marginal of the interior slice. The group calculation and disintegrations are by hand. The exact block count and rational bounds are kernel-checked in work/Quarter.lean.

## Limits

The comparison using the best pair must hold for that pair. A bound proved for one fixed pair in expectation need not survive optimization. Even Haar fails for one pair with $s\ge1$. In U(1) the commutator definition is identically zero. An arbitrary tilt depending on the selected links or a marked endpoint of the open integral requires a new density bound. The construction gives a measurable selection, with ties broken by index. Differentiating across a switch would need a separate argument.

## Tried on

- Yang–Mills (2026-12-27) — CHECKED the cost of a removable inverse weight in [open-slab-residual](open-slab-residual.md). ARGUED, open whether the weighted residual is small. First try to show that the comparison can be made in every such frame with the same constant. If it depends on a particular pair or pays for exponentially many choices, this use fails. An independent slow gauge singlet can leave all the loop laws unchanged.
