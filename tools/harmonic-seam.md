---
name: Decoupling a transmission system by a harmonic primitive
does: Reduce derivative-coupled interface conditions to scalar Dirichlet and Neumann problems uniformly through zero slope.
use_when: A blowup produces harmonic fields on opposite sides with a normal derivative of another unknown in their value jump.
kind: local-to-global
field: Elliptic transmission
status: proved
checked: Codex checked the coefficient identity, rescaling, signs and zero-coupling limit. Nonlinear compactness not verified.
source: OpenAI math [260.07 §8, frozen interface equations and harmonic primitive](https://github.com/openai/math/blob/25d68c071b/preprints/The-Penrose-inequality-for-maximal-asymptotically-hyperbolic-initial-data-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** On the lower and upper half unit balls of $\mathbb R^3$ with coordinates $(z,t)$ let $u_i,u_o$ be harmonic respectively, and let $\phi$ on the lower side solve
\[
 (q\partial_t^2+\Delta_z)\phi=-k\partial_t u_i .
\]
On $t=0$ require $\phi=0$, $\partial_tu_i=\partial_tu_o$ in the same direction and $u_o=r(u_i+c\partial_t\phi)$. Assume $u_i,u_o\in H^1$, $\phi\in H^2$ with weak flux matching. Constants lie in a fixed compact range with $q,r>0$ and $ck=q-1$. Then $(u_i,u_o,\nabla\phi)$ has smooth one-sided bounds of every fixed order on smaller closed half-balls controlled by the corresponding state $L^2$ norms on the original halves. No lower bound on $|c|$ is needed.

## Why it works

**PROVED** Reflect $u_o$ into the lower side. Then $U=u_i+u_o^{\rm refl}$ is harmonic with homogeneous Neumann condition. Find a harmonic $D$ with $D_t=u_i$ by integrating from a fixed negative slice $t_0$ and adding a tangential solution of $\Delta_z a=-\partial_tu_i(z,t_0)$. Solve locally on a disk with zero boundary data. Interior estimates control that correction.

**CHECKED** For $V=D+c\phi$, applying $q\partial_t^2+\Delta_z$ gives $(q-1-ck)\partial_tu_i=0$. Thus $\widetilde V(z,t)=V(z,\sqrt q\,t)$ is harmonic. At the face
\[
 \widetilde V-D=0,\qquad \partial_t(D+(r/\sqrt q)\widetilde V)=U .
\]
These two harmonic combinations have invertible coefficient matrix with absolute determinant $1+r/\sqrt q$. Recover $D$, then $u_i$, then $u_o$. Solve the original scalar Dirichlet equation for $\phi$ last. Even $c=0$, $q=1$ works.

## Limits

**CITED** Local scalar elliptic boundary estimates. **ARGUED** Failure of $ck=q-1$ leaves a source in the proposed harmonic combination. Variable coefficients require a separate approximation or compactness argument.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — A doubled-box seam operator would need this specific scalar symbol, including the sign of the derivative matching. No such reduction is apparent for a gauge field. A scalar decoupling alone would survive the Abelian test.
