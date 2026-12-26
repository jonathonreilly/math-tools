---
name: Sharp variance for powers of linear forms
does: Bound a weighted energy variance by its diagonal first moments, with coefficient one.
use_when: An even Gibbs density penalizes overlapping linear constraints and widths move geometrically.
kind: bound
field: Convex geometry
status: proved
checked: CHECKED by Codex by expanding the symmetrization and both dual prices by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-logarithmic-Brunn-Minkowski-conjecture-September-23-2026/paper.pdf §§2–7, variance proposition and tensor lemma
found: 2026-12-22
---

## Statement

**PROVED** In $\mathbb R^n$, $n\ge2$, take $N\ge1$ nonzero vectors $p_i$, widths $h_i>0$, a common even integer $q\ge2$ and $\epsilon>0$. Put $\psi_i=(p_i\cdot x/h_i)^q$ and $d\mu\propto e^{-V}dx$ for $V=\epsilon|x|^2/2+\sum_i\psi_i$. For every real vector $b$,
$$
 \operatorname{Var}_\mu\sum_i b_i\psi_i\le\sum_i b_i^2 E_\mu\psi_i .
$$
Hence $\log Z$ is concave in the log widths. No spanning assumption is needed until removing the Gaussian and taking hard bounded slabs.

## Why it works

**PROVED** Use the moment map $x=\nabla\varphi(z)$ pushing $e^{-\varphi}dz$ to $\mu$, $\tau=D^2\varphi$ in target coordinates, $M=\tau^{-1}$. With weighted divergence $\delta$ adjoint to differentiation, take $B=\tau D^2 f\,\tau$, $W=\delta B$, $u=\delta W$ for compact smooth even $f$. These $u$ are dense among centered even tests. The tensor lemma pays both $\operatorname{tr}(MB D^2V B)$ and $W^TD^2V W$ out of $E u^2$ after integration. It differentiates the moment equation twice before normalizing $\tau=I$ at a point.

**CHECKED** For $S=D^3 f$, $J_{ijk}=f_{ia}\varphi_{ajk}$ (sum over $a$), set $c=\langle J,J^{(12)}\rangle$. Symmetrizing the last-pair symmetric $J$ gives squared norm $(\|J\|^2+2c)/3$. Thus $2\|S+\mathrm{Sym}J\|^2+\|J-J^{(12)}\|^2/6$ gives exactly $2\|S\|^2+4\langle S,J\rangle+\|J\|^2+c$. For $H_i=D^2\psi_i$, $d_i=E u\psi_i$, $m_i=E\operatorname{tr}(\tau H_i)=qE\psi_i$, matrix Cauchy on $E\operatorname{tr}(BH_i)=d_i$ costs $d_i^2/m_i$. Cauchy against $x$ in the $H_i$ form costs $(q-1)d_i^2/m_i$ since $H_ix=(q-1)\nabla\psi_i$. Adding recovers the full coefficient. Duality gives the result.

## Limits

**CITED** Compact moment transport and its Hessian cap enter §3. I did not independently prove the regularity or density argument. Using the vector energy alone loses $q/(q-1)$. A difference of two concave pressures has no forced curvature sign.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), failed as a direct substitution. In a commuting one-plaquette angle the Wilson potential $\beta(1-\cos t)$ has negative second derivative at $\pi$. A convex chart would need its boundary error controlled in the signed two-volume difference. A free quadratic test alone also passes for an abelian field.
