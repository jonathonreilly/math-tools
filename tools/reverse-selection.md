---
name: Reverse insertion with configuration-dependent path choices
does: Preserve normalized choices far from two interacting routes while comparing their second moment to a single reverse law.
use_when: The route and eligible labels are selected from the very paths being replaced.
kind: comparison
field: Interacting path measures
status: proved
checked: Codex checked the predecessor exclusion, ratio cancellation and the all-replacements quantifier. The gas-specific stability and detour counts were not replayed.
source: OpenAI math, [§9, open proposal and density](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-density-uniform-condensate-bound-for-dilute-Bose-gases-September-27-2026/build/sections/opening.tex#L78-L163), [§10, reverse change and restoration](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-density-uniform-condensate-bound-for-dilute-Bose-gases-September-27-2026/build/sections/comparison.tex#L27-L213), [§10, common far product](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-density-uniform-condensate-bound-for-dilute-Bose-gases-September-27-2026/build/sections/comparison.tex#L342-L445)
found: 2026-12-22
---

## Statement

**PROVED · Conditional integral step of the reverse comparison.** Let $I,I'$ be ordered lists of distinct slots with common first slot and let $p_I$ move each starting point to its cyclic successor, fixing unlisted slots. For original starts $S$, use opened starts $p_{I'}S$, hypothetical old starts $p_I^{-1}p_{I'}S$, and reverse starts $p_I^{-1}S$. Change the inner endpoint at the common first slot in the open state and at the last slot of $I$ in the reverse state. Other endpoints agree. Remove
$$
 D=(I\cap I')\cup\operatorname{pred}_I(I\cap I'),\qquad |D|\le2|I\cap I'|.
$$
On $I\setminus D$, original and open endpoints coincide, as do reverse and hypothetical endpoints. On $I'\setminus I$, reverse and original coincide, as do open and hypothetical. Therefore in the quotient of products of positive one-slot kernels (original times hypothetical divided by reverse times open on the union, taking hypothetical equal to open off $I$), only $D$ remains.

For each fixed exterior and endpoints let $\alpha$ be the positive partially restored measure on free variables and $\beta$ the full reverse measure on allowed replacements. Suppose $\alpha(1)\le e^u\beta(1)$ on feasible fibers. Let all additional original variables have a conditional probability law $P_x$. If every feasible original witness $(x,y)$ has nonnegative far selection product $H(x,y)$ equal to $\mathbf1_G(z)H_F(z)$ for **every** reverse replacement $z$ in a nonempty allowed set carrying $\beta$, then
$$
 \int\mathbf1_{\rm feasible}H(x,y)\,dP_x(y)d\alpha(x)
 \le e^u\int\mathbf1_G H_F\,d\beta .
$$

## Why it works

**CHECKED.** The predecessor exclusion makes the successor used by $p_I^{-1}$ untouched by $I'$. Removing just shared slots leaves a wrong endpoint. On a feasible fiber all far products equal a single number, so pull it outside before dropping feasibility and restoring the measure. Infeasible fibers cost zero. If restoration adds independent cut success probabilities at least $a$ for $d$ slots and missing interaction $V$ of mean at most $v$ under the normalized partially restored law with new cut paths, Jensen gives $u=d\log(1/a)+v$.

**PROVED · Use.** The paper samples an interacting proposal normalized at the opened endpoints. In the second moment it retains both denominators, reintegrates only paths near the opposing route, and uses a stricter defect test to bound possible reroutings. The distant eligible-label indicators **and their counts** are evaluated on the reverse configuration, where the normalized choices can be summed.

## Limits

**CHECKED.** Existence of one suitable replacement per witness is insufficient. A tiny subset of replacements could then receive all witnesses. The comparison still needs bounds on the kernel ratios on $D$, denominator losses, and near-choice multiplicities. With choices fixed in advance the [overlap lemma](overlap-normalizers.md) may be simpler.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** For an adaptive route avoiding high-action blocks, freeze the common exterior and replace all meeting collars. Check whether a single allowed replacement changes a distant eligibility count or normalizing factor. If so, the far product cannot be removed in this form. No positive cost comparison for a Wilson seam is known from this calculation.
- **ARGUED · Bose condensation near the transition (2026-12-22), untested.** For endpoint choices tied to exchange cycles, test whether a replacement can merge two long cycles and change the far choice count.
