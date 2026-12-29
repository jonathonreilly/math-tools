---
name: Block decay through arbitrary Dirichlet holes
does: Gives exponential block and gradient bounds for a massless Laplacian stabilized by block averages.
use_when: One fluctuation step has a block penalty and the exceptional set has no regular boundary.
kind: decay-and-gaps
field: Lattice elliptic theory
status: proved
checked: Codex inspected the Lean statements, constants and coercivity proof path and checked the zero-set test by hand. No project build.
source: https://github.com/scottnarmstrong/balaban-lean/blob/493e9eb97292ebf6070c1c217a09bcf1adc23857/Balaban/Green/TranslationInvariant.lean#L80-L112, oneScale_blockDecay_fun. Green/OneScaleDecay.lean lines 178–183, Multiscale/Agmon.lean and Green/BlockPoincare.lean.
found: 2026-12-22
---

## Statement

**PROVED** Let $d,N_0,L,k$ be positive integers, $M=L^k$. Tile the discrete torus of side $N_0 M$ by aligned $M^d$ cubes indexed by $y$ on the side-$N_0$ torus. Write $P$ for the orthogonal projection onto block constants, $-\Delta=\nabla^*\nabla$ with forward unit differences, and
\[
 H=M^2(-\Delta)+\nu I+aP,\qquad \nu\ge0,\quad 1/2\le a\le 2 .
\]
Take real $w,F$ with $Hw=F$ **wherever $w\ne0$**, and $F$ supported in block $y'$. Write $\|f\|_y^2=M^{-d}\sum_{x\in y}|f(x)|^2$, summing all forward components for a gradient, even across the boundary. For coarse periodic graph distance $s=d_1(y,y')$,
\[
 M\|\nabla w\|_y+\|w\|_y\le
 (13L/c)e^{\delta d}e^{-\delta s}\|F\|_{y'},\quad
 c=\min(1/d,1/2),\quad \delta=c/(32d).
\]

## Why it works

**PROVED** The block inequality $\|(1-P)u\|_2^2\le(d/2)M^2\|\nabla u\|_2^2$ controls the orthogonal complement. The penalty controls $Pu$. Test with a squared exponential weight times $w$, using fine distance divided by $M$. The gradient error is quadratic in the weight difference and the weight oscillation within a block is small. Absorb the errors by coercivity and convert back to block distance.

**CHECKED** The test vanishes at every zero of $w$, hence $\langle h^2 w,Hw-F\rangle=0$ for every weight $h$. The projection is still the full block mean of the zero extension. No regularity of the set of zeros is used.

## Limits

**CHECKED** This is a single-scale inverse. Deleting the projection and setting $\nu=0$ admits a constant solution with $F=0$. A weighted norm for fields living on varying group fibres requires a new comparison or transport estimate.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open for high modes.** Use on color components around the flat background after controlling gauge directions. Test a single nonflat block with a hole for uniform coercivity of the actual Hessian. A negative curvature direction outside the block means kills the extension. The estimate works for free abelian fields too.
- **ARGUED · Low-temperature O(N) correlations (2026-12-22), worked for the linear step only.** The moving boundary can be arbitrary on the Dirichlet part.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Extended the strip argument to invariant forms, recovered the vertex error from the curl and applied the spatial exponential weight. Outcome: PROVED (158)–(160). Only sparsely placed changes distant from the measured component are needed. The inverse at very small added prices is not uniformly bounded. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
