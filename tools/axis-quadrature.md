---
name: Conditional variance from a finite list of rotation angles
does: Replaces a complete angular redraw by independent random-axis rotations with explicit two-sided error independent of the number of sites.
use_when: Conditioning leaves a product of uniform two-spheres and the observable takes values in a Hilbert space.
kind: comparison
field: Harmonic analysis and lattice gauge theory
status: proved
checked: CHECKED by Codex by hand for the harmonic and conditional argument. Lean 4.36.0 checked the multiplier product and budget arithmetic in Axis.lean. The Wilson remainder is open.
source: https://doi.org/10.5281/zenodo.25652566 §5 spherical harmonic screening, inspiration only | https://doi.org/10.5281/zenodo.25652388 §3.1 signed Gram tests, inspiration only. The rotation result and Wilson application are derived here.
found: 2026-12-26
---

## Statement

**CHECKED, separate derivation.** Given a random environment $\mathcal E$, let $n_i$ be finitely many conditionally independent uniform points on $S^2$. Let $F=F(\mathcal E,(n_i))$ be a square-integrable Hilbert vector. Fix an integer $k\ge2$. Independently at each site draw a uniform rotation axis and the angle $2\pi r/k$ with probabilities
$$p_r=(1-\cos(2\pi r/k))/k,\qquad 0\le r<k.$$
Keep $\mathcal E$ and evaluate $F'$ at the rotated directions. For $D=\tfrac12\mathbb E\|F-F'\|^2$ and $B=\mathbb E\|\mathbb E[F\mid\mathcal E]-\mathbb EF\|^2$,
$$B+(1-1/(2k))D\ \le\ \operatorname{Var}(F)\ \le\ B+(1+1/(2k))D.$$
Variance uses squared Hilbert norm. At $k=2$ use just half-turns. The constant works at any finite number of sites.

## Why it works

**CITED.** Spherical harmonics of degree $\ell$ form the irreducible rotation space of dimension $2\ell+1$, with axial weights $-\ell,\ldots,\ell$. **CHECKED.** Axis averaging makes a rotation scalar on that space, with multiplier its character divided by the dimension. Multiplying the character by $1-\cos\theta$ gives $\cos(\ell\theta)-\cos((\ell+1)\theta)$ by telescoping. The finite angle average gives
$$a_\ell=\frac{1_{k\mid\ell}-1_{k\mid(\ell+1)}}{2\ell+1}.$$
The constant has eigenvalue one. For any nonconstant product mode drop the constant factors. The first possible negative degree is $k-1$, the first positive is $k$. Two or more nonconstant factors give absolute value at most $(2k-1)^{-2}\le(2k+1)^{-1}$. Thus the product lies between $-1/(2k-1)$ and $1/(2k+1)$. Its energy in $D$ is its squared coefficient times one minus that multiplier, by stationarity. Apply Parseval conditionally and add $B$. Both endpoints are attained by single-site harmonics.

## Limits

**CHECKED.** Sharing a rotation across sites leaves pair dot products invariant and destroys the estimate. A preserved environment can itself carry all the variance. The angular identity uses independent axes at a prescribed set of angles. The general comparison does not promise a smaller cost than a full redraw. **CHECKED.** The stated inequality is a separate derivation. Neither source paper contains this comparison.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Worked for the angular part on every finite Wilson box with periods at least three. Fix links with no two on one plaquette. Condition on the remaining links and the real parts after alignment to the staples. The axes are independent and uniform. Use the normalized transfer row projectors in the accompanying coverage calculation. The untouched plaquette test there rules out deleting $B$ even at finite positive coupling. With a uniform shorter-period budget the rotation cost of this one-slice update tends to zero, while the retained variance differs from the full loss by $o(1)$, by the [retained slice estimate](retained-slice.md). The full Wilson loss is open.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, 2 trials. (1) Projected the angular form onto both first-harmonic triples and integrated the radial derivative under the true conditional tilt. Outcome: PROVED (14)–(18). A single exact harmonic shows the order of the one-link price cannot be removed by this test. A scalar at fixed angle was still invisible here. (2) Tested fixed-angle changes on the center and ten time neighbors. Compared tangential mixed derivatives to recover a common radial coefficient. Outcome: PROVED §11.1 through (53). A function of the whole action defeats any direct comparison of the two redraws without the diffusion error. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
