---
name: Steklov comparison for a tilted sphere
does: Gives a sharp chordal transport bound for linear exponential tilts on the three-sphere.
use_when: A conditional spin on the unit sphere feels a vector field of arbitrary strength.
kind: comparison
field: Lattice gauge theory
status: proved
checked: Codex · Recomputed the two weighted integral identities and sharpness at zero. No computer-assisted threshold used.
source: https://github.com/zainkhan20078-spec/yang-mills-mass-gap-attempt/blob/1d284b2a4f3fb6a4ffd0407a2b10fc3101ee3d98/Zain-Khan-Yang-Mills-paper.pdf §3, Lemmas 3.1 and 3.3, pp. 3–4
found: 2026-12-26
---

## Statement

**PROVED.** Let $\mu_s$ have density proportional to $e^{\beta s\cdot u}$ relative to area on $S^3\subset\mathbb R^4$, $s\in\mathbb R^4$, $\beta\ge0$. For Euclidean chordal distance,
\[
 W_1(\mu_s,\mu_{s'})\le \tfrac{\beta}{4}|s-s'| .
\]

## Why it works

**CHECKED.** Extend $w=e^{\beta s\cdot x}$ to the ball and solve $\operatorname{div}(w\nabla U)=0$. For $g=|\nabla U|^2$, $w^{-1}\operatorname{div}(w\nabla g)=2|\nabla^2 U|^2$. Integrating against $(1-|x|^2)/2$ gives $\int_{\partial}wg\ge\int w(4+\beta s\cdot x)g$. Integrate the divergence of $w(xg-2(x\cdot\nabla U)\nabla U)$ to obtain $\int_{\partial}w(g-2U_r^2)=\int w(2+\beta s\cdot x)g$. Subtraction cancels the tilt. Therefore $\int w|\nabla U|^2\le\int_{\partial} wU_r^2$. For Steklov eigenfunctions $U_r=\sigma U$ this says $\sigma\le\sigma^2$.

**CITED** Steklov expansion and the Dirichlet principle bound boundary variance of any chordal 1-Lipschitz test by $\int_B w/\int_{\partial B}w$, using a 1-Lipschitz extension. This ratio is at most $1/4$ since spherical averages of the exponential increase with radius by pairing opposites. Differentiate a test expectation in a unit direction and bound the covariance by $1/4$. Apply transport duality. The linear test at zero tilt has variance $1/4$, attaining the infinitesimal constant.

## Limits

This is a single conditional distribution. Using Jacobian norm bounds and summing over neighbors loses all cancellation. The proof uses the flat ball and linear log weight.

## Tried on

- Yang–Mills (2026-12-26) — **CHECKED, failed for direct weak-coupling contraction.** For an SU(2) link, staples give precisely $s$. The paper's twelve-neighbor count gives the sufficient row sum $3\beta$, useless as $\beta\to\infty$. Even one worst-case response at zero field defeats a uniform small coefficient. A block use must control how frequently conditional fields nearly cancel.
- Yang-Mills mass gap (2026-12-29), row 2753, gpt-6.3-astra max, four sessions, author only, not checked. The one-link bound was proved again without the comparison with a sphere (section 10.2). It gives a bound on the pressure at every coupling with a factor of the volume, so nothing at fixed physical size. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-tools-on-field.md).
