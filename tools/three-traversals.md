---
name: Endpoint volume from three noncommuting traversals
does: Control the mass of a target cell by a three-time Jacobian even for adaptive paths with atomic controls.
use_when: Successive moves preserve one label and a transverse coordinate appears only after switching directions.
kind: concentration
field: Kakeya theory and geometric control
status: proved
checked: Codex recomputed the Jacobian, fiber multiplicity, probability constants and an SU(2) variant.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/paper.pdf) §9, critical-rate improvement, three horizontal traversals [TeX lines 178–330](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Every-four-dimensional-Kakeya-set-has-full-Hausdorff-dimension-September-24-2026/build/sections/08-critical-rates.tex#L178-L330)
found: 2026-12-22
---

## Statement

PROVED (finite core with constants exposed). From a fixed start $(t_0,Z_0,Y_0)$ use three signed traversals to successive times $t_1,t_2,t_3$ with constant controls $c_i$ on each, following
$$
 \dot Z=c_i,\qquad \dot Y=-Z+t c_i.
$$
Allow a random hidden history. At each step let the subprobability kernel of the next retained $(c_i,t_i)$, given that entire past, be dominated by $B_i\,\pi_i(dc_i)\,dt_i$ for fixed probability measures $\pi_i$ possibly depending on the start. Impose further success tests without renormalization. On success require
$$
 |c_2-c_1|,\ |c_3-c_2|,\ |t_2-t_1|\ge\eta>0 .
$$
If the actual final triple is within sup distance $\rho$ of this exact model, its successful mass in an axis-parallel cube of side $\omega$ is at most
$$
 B_1B_2B_3(\omega+2\rho)^3/\eta^3 .
$$

## Why it works

CHECKED. Put $D_i=c_{i+1}-c_i$, $s=t_3$. Beyond the straight first-control solution to $s$, the increments are $\sum_{i=1}^2 D_i(s-t_i)$ and $\sum_{i=1}^2 D_i t_i(s-t_i)$. Derivatives at fixed $s$ have columns $(-D_i,D_i(s-2t_i))$. Thus the determinant for the output $(s,Z,Y)$ is $2D_1D_2(t_2-t_1)$. At fixed $s,Z$ one linear equation remains and $Y$ is quadratic along that line. There are at most two regular preimages, including when the quadratic term cancels. The area formula gives the stated constant. Integrate the last subkernel first with the whole past fixed and repeat backwards, then freeze the three controls in the resulting product measure.

PROVED use. Preserve an intercept label at both conditional redraws. If failure has total probability $\epsilon$, labels with conditional success at least half carry mass at least $1-2\epsilon$. For each such label the reciprocal of twice the cube bound is a lower bound for occupied cubes. Compare with a joint label and cube count.

## Limits

Conditional domination of the successful **submeasure** is indispensable. Conditioning on future survival changes the density. No lower bound on successful mass follows. Removing the $t c_i$ term changes the determinant, and a commuting system with all displacements in one plane cannot give this conclusion. I did not verify the reductions producing the horizontal model.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED local SU(2) calculation in [the application note](../coverage/openai.md). With independent uniform outer angles the middle density $g(b)$ costs $\int_0^{\pi/2}(g(b)-\sin(2b))^2/\sin(2b)\,db$ in squared excess. Uniform angles fail. ARGUED, open for Wilson operators. Test how much of the **actual** conditional slice law is reproduced and check surviving spectator modes. The [commutator variant](staple-commutator.md) controls all spins of a particular word.
- Hypoelliptic mixing for constrained walks — ARGUED, untested. Check the endpoint determinant before estimating mixing times.
