---
name: From integer contacts to a saturated lattice
does: Classifies periodic equality cases by saturating an even integral Gram determinant.
use_when: A positive defect sum forces all squared separations onto an integer set.
kind: rigidity
field: Discrete geometry
status: proved
checked: CHECKED by Codex · the determinant congruence, density scaling and shortest-basis reduction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-Fourier-certificate-for-planar-circle-packing-September-23-2026/paper.pdf §5, periodic equality case
found: 2026-12-22
---

## Statement

**PROVED.** Let $X$ be $N$ distinct translates of the same full lattice $L$ in the plane with $N/\mathrm{covol}(L)=2/\sqrt3$. If every squared distance in $X$ is integral, $X$ is a translate and orthogonal image of the triangular lattice of minimum distance one. In a periodic sharp packing comparison, nonpositive off-diagonal terms summing to zero make this hypothesis automatic if every allowed zero has integral squared radius.

## Why it works

**CHECKED.** Translate a point to zero and rescale by $\sqrt2$. Let $\Gamma$ be the integer span of the resulting set and $L_0=\sqrt2 L$. Polarization makes all pairings integral and every norm squared even. Hence $L_0\subset\Gamma\subset L_0^*$, so $\Gamma$ is a lattice. Its positive Gram determinant $ac-m^2$ is $0$ or $3\bmod4$ and at least $3$. Yet its covolume is $2\,\mathrm{covol}(L)/[\Gamma:L_0]\le\sqrt3$, since it contains at least $N$ cosets. Equality fills every coset. Choose a primitive shortest first basis vector and reduce the second along it so $c\ge a$ and $|m|\le a/2$. Then $3\ge3a^2/4$, forcing $a=c=2$ and $|m|=1$.

## Limits

**CHECKED.** Limiting equality of aperiodic densities cannot force every pair to be a contact. Deleting one point preserves that density. The determinant and extremizer classification are dimension specific.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No use seen. An approximate pressure inequality has neither exact equality nor integral distance constraints.
- ARGUED (2026-12-22) · Untested. Classifying periodic extremizers in higher-dimensional packing. First compute the possible even Gram determinants at the target density.
