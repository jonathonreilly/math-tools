---
name: Finite detection of whole boundary groups
does: Descend a profinite representation across resolution by preserving all local boundary images in one finite quotient.
use_when: Meridians have finite order but new exceptional divisors may see products of meridians.
kind: local-to-global
field: Complex surfaces and fundamental groups
status: proved
checked: Codex checked the normal intersection argument, exceptional disks and a two-generator obstruction.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-surface-counterexample-to-Shafarevich-holomorphic-convexity-September-23-2026/paper.pdf) §6, finite local detection and descent [TeX lines 29–157](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-surface-counterexample-to-Shafarevich-holomorphic-convexity-September-23-2026/build/sections/06-surface.tex#L29-L157)
found: 2026-12-22
---

## Statement

PROVED. Let $Y$ be a smooth connected complex projective surface, $D$ a simple normal crossings divisor, $U=Y\setminus D$. Let $\rho:\pi_1 U\to Q$ have dense image in a profinite group, with every component meridian of finite order in $Q$. There is a finite quotient $P$ of $Q$ injective on every sufficiently small local complement image. For the connected cover $U'\to U$ defined by the kernel of the composite with $P$, one can take a smooth connected projective compactification $X\to Y$ with simple normal crossings boundary so that the restriction of $\rho$ factors through $\pi_1 X$. The resolution may preserve the already smooth normal-crossing locus of the normalization.

## Why it works

PROVED. Local groups come from one or two commuting meridians and have finite images. There are finitely many up to conjugation, by connectedness of each smooth stratum and finiteness of crossings. Intersect open normal subgroups omitting every nonidentity element in these finitely many representatives. The resulting $N$ misses every conjugate except at identity. Take $P=Q/N$. Algebraize the cover, normalize and resolve the pair (Riemann existence and resolution are CITED).

CHECKED. A transverse disk at a general point of **any** upstairs boundary curve projects into a small downstairs boundary chart, even for a contracted exceptional curve. Its punctured loop maps into a conjugate of a detected group and also into $N$ by closed lifting. It therefore dies in $Q$. Perturb a null disk off crossings and transverse to smooth strata. Removing small disks at its intersections shows these meridians normally generate the kernel. If $Q$ is infinite the resulting image remains infinite since the subgroup has finite index in a dense image.

## Limits

CHECKED. Mapping $C_2^2$ to $C_2$ by addition is injective on both coordinate subgroups yet kills their diagonal product, exactly the sort of class seen after blowing up a crossing. Without commutation finite orders need not give a finite local image. I did not verify the particular special fiber's resolution.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen for continuous SU(2) boundary laws. Replacing them by individual center labels drops joint information.
- Shafarevich-type constructions — PROVED use in this paper. For new examples first check that the required infinite subgroup image survives passage to finite index.
