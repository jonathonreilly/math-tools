---
name: Exponential localization of a low spectral band by a defect count
does: Bounds the squared norm of every low heat-bath mode on configurations with too many conditional defects.
use_when: A rare set is easy to bound under the measure but could carry almost all the mass of a normalized slow mode.
kind: concentration
field: Spectral theory of Markov dynamics
status: proved
checked: CHECKED the conditional chord inequality, compressed weight and SU(2) tail by hand. The block comparison in scan §7 is a separate hand argument.
source: https://doi.org/10.5281/zenodo.25555998 Brandon Yates, Theorem 1, Lemmas 4–5 and 7, Corollary 8.
found: 2026-12-24
---

## Statement

**PROVED.** On a finite product of standard Borel spaces with any probability law let $`E_e`$ be expectation given all other coordinates and $`H=\sum_e(I-E_e)`$. For a subset $`A`$ of $`m\ge1`$ coordinates let $`\phi_e\in[0,1]`$ be measurable with $`E_e\phi_e\le q`$ almost surely for $`e\in A`$, $`0<q<1`$. Let $`N=\sum_{e\in A}\phi_e`$ and let $`K_e`$ bound its oscillation in each coordinate of the whole product. Choose $`q<\theta_0<\theta_1<\theta_2<1`$. If $`a,\lambda\ge0`$ and

```math
\lambda+2\sum_e\sinh^2(aK_e/2)\le m(\sqrt{\theta_0(1-q)}-\sqrt{q(1-\theta_0)})^2 ,
```

then $`\|\mathbf1_{\{N\ge m\theta_2\}}\mathbf1_{[0,\lambda]}(H)\|^2\le \theta_1 e^{-2am(\theta_2-\theta_1)}/(\theta_1-\theta_0)`$.

## Why it works

**PROVED.** For $`k>0`$ choose the positive root $`g`$ of $`g^2+(1-k)g-kq=0`$. The chord bound on $`1/(1+g-kx)`$ and weighted Cauchy–Schwarz give $`H\ge kN-mg`$. Multiply by $`G=e^{aN}`$. Expanding one resampling difference costs the hyperbolic sine term. Choose an approximate top eigenvector of $`\Pi G^2\Pi`$, where $`\Pi`$ projects onto the entire band. This controls the weighted energy even when $`G`$ does not commute with $`\Pi`$. Optimize $`k`$, then compare weighted mass below $`\theta_1m`$ with that above $`\theta_2m`$.

## Limits

**CHECKED.** A useful fixed $`a`$ needs a budget for every coordinate that can change $`N`$. The conclusion concerns the generator in the hypothesis. A bounded average of simultaneous updates needs a separate comparison.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **CHECKED.** SU(2) excess over the best one-link action has conditional tail bounded by that of a unit-rate gamma variable of shape $`3/2`$. For the physical blocks, scan §7 gives a second argument transferring a conditioned rate up to one with exponentially small loss. A center-valued field with all plaquettes negative in one orientation has zero excess everywhere. This rules out pointwise regularity from this cut. Conditioned coercivity remains open.
- Yang-Mills mass gap (2026-12-29), row 2755, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, 3 trials. (1) Differentiate a low scalar in one direction at every member of a set of free links, no two cofacial. Bound the sum of squares of these mixed derivatives of its gradient by commuting through the full scalar generator, (1). Outcome: PROVED with exponential cost in derivative order and no volume factor. The choice of a distinguished member costs exactly the factor recovered by erasing that mark. Repeated derivatives on a common face would differentiate the commutator. (2) Use both signs of the actual same-direction hopping matrix at diagonal scale six. Prove coercivity on boxes with a density of good trees, then cover the powers by finite propagation and (4). Outcome: PROVED stretched exponential (10) through diffusive orders on slow gradients. This calculation freezes the field and uses the flat diagonal. (3) Differentiate the already summed corner force on the opposite link and test by a smoothed adjoint derivative. Bound both ends of the exact intervening diagonal spectrum, (37)–(44). Outcome: PROVED a positive reading inside a pair of actual turns through each qualifying direction on low directional energy inputs with controlled nearby deficits. Using a bare derivative without paying for the input derivative loses the second term of (43). Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-new.md).
