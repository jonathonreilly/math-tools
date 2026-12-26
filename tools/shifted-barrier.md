---
name: Moving a nonlinear barrier before forgetting data
does: Advance a source region by one layer using two one-sided inverse estimates and pay only expected exceptional mass.
use_when: A nonlinear conditional field law is accurate only on a band of heights and the observable changes after averaging.
kind: multiscale
field: Thomas–Fermi screening
status: proved
checked: Codex checked the two shift signs, weak maximum rule and Jensen direction. Global barrier construction and comparison probabilities not verified.
source: OpenAI math, [§4, outward step and averaging](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-ionization-energies-for-full-Coulomb-atoms-September-24-2026/build/sections/04-barriers.tex#L193-L330), [§5, weak maximum rule](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-excess-charge-for-Coulomb-molecules-and-the-outer-radius-of-neutral-atoms-September-24-2026/build/sections/05b-maximum.tex), [§9, molecular application](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-excess-charge-for-Coulomb-molecules-and-the-outer-radius-of-neutral-atoms-September-24-2026/build/sections/09-molecular-bound.tex)
found: 2026-12-22
---

## Statement

**PROVED · Local two-branch form.** In an open set decompose space into deterministic measurable old interior $I$, new layer $L$ and exterior $O$. Take a convex nondecreasing continuous $f\ge0$, a deterministic locally bounded source $g$, nonnegative densities $m,p$, and continuous locally $H^1$ functions $u,H$ with
$$
 \Delta u\ge g+\mathbf1_I m+\mathbf1_{L\cup O}f(u)-p,\qquad
 \Delta H=g+m
$$
weakly. For data in a sigma-field $\mathcal F$ assume joint measurability and deterministic local bounds on densities, field values and Lipschitz constants. On a good event take $w=\max(u-a,H-b)$ with $b>\delta\ge0,\ a-b>2\eta+\delta,\ \eta>0$. Assume almost everywhere on good data
$$
 \begin{array}{ll}
 L,\ w-(u-a)<2\eta:\quad &m>f(u)\ \Longrightarrow H\ge u-\delta,\\
 O,\ w-(H-b)<2\eta:\quad &m<f(H-b)\ \Longrightarrow H\le H-b+\delta .
 \end{array}
$$
These are the only heights at which the corresponding inverse comparisons are required. On bad data use $w=u-a$. For any coarser sigma-field $\mathcal G\subset\mathcal F$, denote conditional means by bars. Then
$$
 \Delta\bar w\ge g+\mathbf1_{I\cup L}\bar m+\mathbf1_O f(\bar w)
 -\overline{p+\mathbf1_{\rm bad}\mathbf1_Lm}.
$$

## Why it works

**CHECKED.** A competitive old branch on $L$ gives $H<u-a+b+2\eta<u-\delta$, forcing $m\le f(u)$. On $O$ the second implication forces $m\ge f(H-b)$. Thus each competitive branch has the new inequality on an open neighborhood, even at a tie. At a point discard branches trailing by more than $\eta$, then shrink the neighborhood so they cannot win and the remaining deficits are $<2\eta$. For two branches test with complementary increasing cutoffs in their difference times a nonnegative test. The extra term on the weak left side is minus the cutoff derivative times the squared gradient difference. Dropping it proves the inequality for the maximum. Average last, using $E[f(w)\mid\mathcal G]\ge f(\bar w)$.

## Limits

**CHECKED.** On bad data nonnegativity pays for the entire gained layer. Iteration adds expected integrals, without a union bound over space. The paper separately splices a third exterior branch, cancels a common singularity and checks the height window. A maximum chosen after averaging does not justify the branch tests.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Look for a scalar conditional inequality for successive collars with exceptional contributions measured under one shared ensemble. Check the Jensen sign and both near-tie implications first. A signed character expansion without a convex scalar response cannot use this step.
- **ARGUED · Ionization energy of large molecules (2026-12-22), untested.** Try joining local screening barriers before averaging over the exterior. Test a nearly tied pair of clusters where both old branches must satisfy the same new inequality.
