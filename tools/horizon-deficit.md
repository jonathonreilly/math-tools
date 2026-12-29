---
name: Choosing a boundary constant to expose a static deficit
does: Turn a boundary-to-volume inequality into a positive integral of a trace-free Hessian error.
use_when: A Dirichlet boundary at a zero of the lapse produces an unknown horizon term in a rigidity proof.
kind: rigidity
field: Static geometry
status: proved
checked: Codex checked the divergence identity, horizon normal sign, positivity argument and deficit coefficient.
source: OpenAI math [260.06 §11, static deficit and model identification](https://github.com/openai/math/blob/25d68c071b/preprints/The-nonmaximal-anti-de-Sitter-Penrose-Inequality-and-original-data-rigidity-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** On a smooth Riemannian three-manifold $(M,q)$ let $\nabla^2V=V(\operatorname{Ric}+3q)$, $\Delta V=3V$, with $V>0$ inside and connected compact nondegenerate horizon boundary $S=\{V=0\}$. Let a smooth relatively compact domain $\Omega$ have boundary $S\sqcup\Sigma$, where $\Sigma$ has positive outward mean curvature $H$ (trace convention). Set $A=|S|$, $\kappa=|\nabla V|_S$, $D=3A+2\pi\chi(S)$. Then $D>0$. With $c=2A/(3D)$ solve
\[
 (\Delta-3)v=-1,\qquad v|_S=c,\quad v|_\Sigma=0 .
\]
The solution is unique and
\[
 \frac23\int_\Sigma V/H-\int_\Omega V-c\kappa A
 \ \ge\ \frac32\int_\Omega V|\nabla^2v-v(\operatorname{Ric}+3q)+q/3|^2 .
\]

## Why it works

**PROVED** Begin with arbitrary $c>0$. Write $T$ for the tensor in the square and $Y=V\nabla v-v\nabla V$. Then $T$ is trace free and divergence free. The skew part of $\nabla Y$ drops out, giving $\operatorname{div}(T(Y,\cdot)^\sharp)=V|T|^2$. Write $W=\int_\Omega V,\ I=W+c\kappa A,\ J=\int_\Sigma V/H,\ K=\int_\Sigma VH(\partial_\nu v)^2,\ E=\int_\Omega V|T|^2$.

**CHECKED** The outward normal at $S$ is opposite $\nabla V$, hence $Y=c\kappa\nu$. Total geodesy and Gauss give $T_{\nu\nu}=c(3+K_S)-2/3$, where $K_S$ is Gauss curvature. Integrating gives $K+E=2W/3+c^2\kappa D$. Since $I=-\int_\Sigma V\partial_\nu v$, $K\ge I^2/J$ grows quadratically in $c$, forcing $D>0$. At the chosen $c$, $K+E=2I/3$, so $J/I\ge3/2$ and $2J/3-I\ge JE/I$.

## Limits

**CITED** Gauss–Bonnet, linear elliptic theory and a separate finite-domain rigidity theorem for the global application. **ARGUED** On exhaustions the constant must remain fixed and the outer integral must be evaluated in the same normalization. I did not verify the compactification supplying this limit.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No static lapse or corresponding trace-free equation identified.
- **ARGUED** Static anti-de Sitter uniqueness with more than one horizon (2026-12-28) — Allow separate constants. First check the signs of each topological coefficient and whether the end data can force all defects to vanish.
