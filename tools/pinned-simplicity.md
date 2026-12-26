---
name: Splitting spectral multiplicity while pinning an eigenfunction
does: Make a chosen Laplace eigenvalue simple by a compactly supported volume-preserving metric change fixing its eigenfunction.
use_when: The gradient norm varies along a level set and an exact eigenfunction must survive the perturbation.
kind: construction
field: Spectral geometry
status: proved
checked: Codex generalized the transverse projection argument to any dimension at least three and checked the maximal-rank and compactness steps.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Smooth-counterexamples-to-Yaus-nodal-upper-bound-in-dimensions-three-and-four-September-23-2026/paper.pdf §5, fixed eigenfunction simplicity and §10, simplicity preserving an eigenfunction
found: 2026-12-22
---

## Statement

**PROVED** on the two background geometries of the paper. **CHECKED** in the following local form. On a connected smooth closed Riemannian $d$-manifold, $d\ge3$, suppose $-\Delta_g u=\lambda u$ with $u$ smooth real nonzero and $\lambda>0$. If $du\wedge d|\nabla u|^2$ is nonzero at a point of an open set $O$, then arbitrarily small smooth metric changes compactly supported in $O$ make $\lambda$ simple while preserving $u$, $\lambda$ and the volume form exactly.

## Why it works

**CHECKED.** Work on a smaller patch of independence. For any nonzero same-eigenvalue $v\perp u$, $p=P\nabla v$ cannot vanish throughout the patch, where $P$ projects onto $(\nabla u)^\perp$. Otherwise locally $v=F(u)$, so $F''|\nabla u|^2=\lambda(uF'-F)$. Vary the second coordinate $|\nabla u|^2$ at fixed $u$ to force $F''=0$, then $v=cu$. Unique continuation (CITED) contradicts orthogonality.

For smooth symmetric trace-free $K$ supported there with $K\nabla u=0$, consider $M_K(v,w)=\int\langle K\nabla v,\nabla w\rangle$. A nonnegative bump times $p\otimes p^\flat-|p|^2P/(d-1)$ gives positive diagonal value $(1-1/(d-1))\int\chi|p|^4$. Some single form is nonsingular on the orthogonal eigenspace. Indeed if a maximal-rank form has a null vector, add a small multiple of a form detecting it. The determinant on a nonsingular complement plus this vector has nonzero linear term.

Put $g_t=g(e^{-tK}\cdot,\cdot)$. Its volume is fixed and its inverse acts on the old gradient by $e^{tK}$, preserving the equation. If multiplicity persists along nonzero $t\to0$, normalized orthogonal eigenfunctions have bounded $H^1$ norm and a unit $L^2$ limit after extraction (CITED Rellich). Testing against the old orthogonal eigenspace, subtracting and dividing by $t$ places that limit in the null space of $M_K$, impossible.

## Limits

**CHECKED.** In dimension two the coefficient of the bump vanishes. A transnormal function with $|\nabla u|^2$ determined by $u$ fails the patch hypothesis. Simplicity supplies no uniform separation as the perturbation shrinks.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed as a gap argument.** Even exact simplicity of the transfer vacuum at every finite volume permits the next eigenvalue to approach it. The quickest test is a two-level family with ratio $1-1/D^2$ at side $D$.
