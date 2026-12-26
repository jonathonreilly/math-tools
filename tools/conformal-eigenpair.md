---
name: Coercive conformal removal of an eigenfunction potential
does: Turn a four-dimensional Schrödinger eigenpair into a metric eigenpair at the same frequency and with the same signs.
use_when: A weighted construction has finished except for an unwanted small zero-order potential near a high eigenvalue.
kind: construction
field: Spectral geometry
status: proved
checked: Codex checked the sign of the transformation, both inverse bounds and the contraction. The collar localization was not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Smooth-counterexamples-to-Yaus-nodal-upper-bound-in-dimensions-three-and-four-September-23-2026/paper.pdf §9, conformal equation with coercive linearization
found: 2026-12-22
---

## Statement

**PROVED.** Fix a smooth closed Riemannian four-manifold $(M,h)$ and even integer $s>2$. Use fixed $h$-Sobolev norms and $\Delta=\mathrm{div}\nabla$. For some $\delta,C_s>0$, whenever a smooth metric $h_1$ and real smooth potential $V$ satisfy $\|h_1-h\|_{C^s}+\|V\|_{H^s}\le\delta$ and $\Lambda\ge1$, there exists a smooth $Z>0$ with
\[
 \Delta_{h_1}Z=VZ+\Lambda(Z^3-Z),\qquad
 \|Z-1\|_{H^s}\le C_s\Lambda^{-1}\|V\|_{H^s}.
\]
If $\Delta_{h_1}v=(V-\Lambda)v$, then $g=Z^2h_1$, $u=v/Z$ give $-\Delta_g u=\Lambda u$. For a weighted equation $\Delta_{h_1}f+\langle d\log w,df\rangle+\Lambda f=0$, $w>0$ smooth, take $v=\sqrt w f$, $V=\Delta_{h_1}\sqrt w/\sqrt w$ subject to the same smallness.

## Why it works

**CHECKED.** In dimension four $\Delta_g(v/Z)=Z^{-4}(Z\Delta_{h_1}v-v\Delta_{h_1}Z)$, so the cubic enters with the coercive sign. Set $Y=Z-1$. Apply $(\Delta_h-2\Lambda)^{-1}$ to
\[
 (\Delta_h-\Delta_{h_1})Y+V(1+Y)+\Lambda(3Y^2+Y^3).
\]
Its inverse multiplier in absolute value is $1/(\mu+2\Lambda)$ for $\mu\in\operatorname{spec}(-\Delta_h)$. Use the bound $(1+\mu)/(\mu+2\Lambda)\le1$ for the two-derivative loss, and $1/(2\Lambda)$ on the remaining terms. The Sobolev algebra estimate gives contraction on a small fixed ball after choosing $\delta$ small. Embedding gives positivity and elliptic regularity gives smoothness.

## Limits

**ARGUED.** The solution is global even for supported $V$. Cutting it off reintroduces an error. The source repairs this on a collar with a nondegenerate background gradient. This change preserves the zero set but changes its metric measure.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** The physical dimension four does not make the space of link configurations four-dimensional. The first check is whether the proposed operator has the displayed conformal divergence law. The Wilson transfer kernel does not come with such a law.
