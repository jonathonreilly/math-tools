---
name: Gaussian radius of the Wilson field
does: Turns an energy discontinuity with an atom into an obstruction to approximate log concavity of a scalar density.
use_when: The action is a dot product of paths through opposite corners on a bipartite lattice.
kind: concentration
field: Lattice gauge theory
status: proved
checked: Codex checked the square completion and proved the scalar obstruction at the singular covariance.
source: https://doi.org/10.5281/zenodo.25556440 §§2–4 and coverage/su2-lattice-2026-12-notes.md §2
found: 2027-01-01
---

## Statement

CHECKED variant. On a periodic 4D SU(2) Wilson torus of even sides at least four let $H$ sum the $6V$ real quaternion plaquette parts. Write the paths between the two white corners of a face in the same direction as $A_p,B_p$. Introduce independent standard Gaussian four-vectors $z_p$ in the reference measure, then weight the joint Haar and Gaussian law by
$\exp(\sqrt\beta\sum z_p\cdot(A_p+B_p))$, $\beta>0$. Given $z$, the links are independent in blocks of eight at each black site. Given the links, the Gaussian means shift to $\sqrt\beta(A_p+B_p)$. With $q=\sum|z_p|^2/V$,
\[
 E(q\mid U)=24+12\beta+2\beta H/V,\quad
 V\operatorname{Var}(q\mid U)=48+48\beta+8\beta H/V .
\]
Let $V\to\infty$, $\beta\to b\in(0,\infty)$. If along a subsequence $H/V$ has a weak limit with an atom and positive mass away from it, the density $d$ of $q$ cannot satisfy
$d((x+y)/2)\ge e^{-K}\sqrt{d(x)d(y)}$ on $[12,36+24b]$ for any common finite $K$.

## Why it works

The square completion gives $\beta(1+A_p\cdot B_p)$, hence exactly the Wilson marginal. Expanding the squared normal gives the moments. The limit of $q$ is the affine image of the limit of $H/V$, supported in $[24,24+24b]$. Its finite-volume density up to normalization is $q^{12V-1}e^{-Vq/2}$ times the spherical average of the product of the black-star Haar integrals at $z=\sqrt{Vq}\,\omega$.

At points tending to the atom the normalized densities become arbitrarily high along a further subsequence. A fixed distance away they are bounded below at some other points by the positive limiting mass. Iteration at dyadic fractions between the points gives geometric interpolation with cost at most $2K$ in the logarithm by the recursion $K+K_{\rm old}/2$. Continuity fills the segment. The integral over the middle third would diverge.

## Limits

The paper's two-Gaussian Poincaré comparison uses a large diagonal covariance. It cannot simply be specialized to this singular choice. The midpoint inequality is open. Already at zero the Hessian of the negative log density of the full vector $z$ is $(1-\beta/2)I$, because either two-link Haar path has covariance $I/4$ and distinct paths on a star are orthogonal by a private link. Global strong convexity fails for $\beta\ge2$.

## Tried on

- First Wilson crossings (2027-01-01), CHECKED. Under the first-hit hypotheses and cube estimates in coverage/su2-lattice-2026-12-notes.md §2, bounded volume times width at a finite positive accumulation point forces exactly this atomic obstruction. The construction has a U(1) analogue in half the Gaussian dimension.
