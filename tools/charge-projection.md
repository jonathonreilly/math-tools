---
name: Projecting closed fluxes onto the total charge
does: Preserve both total charges while absorbing electromagnetic momentum in a rank-one change of metric.
use_when: Only a global flux vector must survive and a cross term prevents separate field estimates.
kind: comparison
field: Einstein–Maxwell initial data
status: proved
checked: Codex checked the frame identity, scale powers and the loss on separate components by hand.
source: OpenAI math [260.01 §8, flux-preserving field projection](https://github.com/openai/math/blob/25d68c071b/preprints/The-spacetime-Penrose-inequality-with-charge-and-original-data-rigidity-October-5-2026/paper.pdf) and [260.03 §18, retention of the two total charges](https://github.com/openai/math/blob/25d68c071b/preprints/Spacetime-Penrose-inequalities-enclosing-area-charge-and-rigidity-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** On an oriented Riemannian three-manifold $(M,g)$ take smooth divergence-free fields $E,B$. Let $(q_1,q_2)$ be their fluxes through one fixed oriented closed surface, in the same units. Take $|w|_g<1$, $\bar g^{-1}=g^{-1}-w\otimes w$ and $\tilde g=\lambda^2\bar g$ with $\lambda\ge1$. Assume on a region
\[
 \lambda^2 R_{\tilde g}/2\ \ge I=|E|^2+|B|^2+2w\cdot(E\times B).
\]
There are globally closed two-forms $\tilde\alpha_i$ with the same flux vector, whose associated fields $\iota_{\tilde X_i}dV_{\tilde g}=\tilde\alpha_i$ satisfy $\sum_i|\tilde X_i|_{\tilde g}^2\le R_{\tilde g}/2$ on that region. They are pointwise collinear.

## Why it works

**PROVED** Choose a constant $O\in SO(2)$ sending the flux vector to $(|q|,0)$, identity if zero. Put $(X,Y)=O(E,B)$, $\alpha=\iota_XdV_g$ and $\tilde\alpha=O^t(\alpha,0)$. Closure and total flux follow by linearity. The determinant-one rotation preserves the cross product, giving
\[
 I=|Y+w\times X|^2+|\alpha|_{\bar g}^2.
\]
**CHECKED** In a frame with first direction $w$, the two-form norm is $X_1^2+(1-|w|^2)(X_2^2+X_3^2)=|X|^2-|w\times X|^2$. Scaling the squared norm costs $\lambda^{-4}\le\lambda^{-2}$. This is why one transports the contracted volume forms.

## Limits

**CHECKED** Individual periods need not be preserved. For component fluxes $(1,0),(0,1)$ the projected vectors are both $(1/2,1/2)$. A point-dependent rotation creates derivatives and need not preserve closure. I did not check the coupled construction producing the scalar lower bound.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — A projection retaining only total center charge cannot bound the full trace. Two opposite nonzero fluxes and the vacuum have the same total. Failed as a way to preserve multiplicities.
- **ARGUED** Multi-horizon charge inequalities (2026-12-28) — Use for a total-charge functional. The two-component example immediately tests whether a stronger target survives.
