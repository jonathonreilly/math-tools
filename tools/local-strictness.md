---
name: Globalizing strict positivity without changing a multiplier ideal
does: Strict curvature on one continuous patch gives adjoint vanishing with the original global singularity ideal.
use_when: A semipositive singular metric has a good open ball but the exact multiplier ideal is needed elsewhere.
kind: local-to-global
field: Complex geometry
status: proved
checked: CHECKED by Codex for the jet exponent, hyperplane budget and both Hölder inclusions
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cohomological-transfer-and-equivariant-anticanonical-sections-September-26-2026/build/source/sections/local-ideal.tex#L16-L109 (§ on localized multiplier-ideal vanishing)
found: 2026-12-26
---

## Statement

**PROVED.** On a smooth connected projective complex variety $Y$ of dimension $d>0$, let a line $R$ have plurisubharmonic metric weights $\psi$. On one coordinate ball assume continuity and curvature bounded below by a positive smooth form. Then for $q>0$,
$$
 H^q(Y,\mathcal O(K_Y+R)\otimes\mathcal I(\psi))=0,\qquad
 \mathcal I(\psi)=\{g:|g|^2e^{-\psi}\text{ is locally integrable}\}.
$$

## Why it works

**PROVED.** For very ample $A$ obtain a nonzero section $\sigma$ of $lR-A$ in $\mathcal I(l(1+\delta)\psi)$ for small fixed $\delta>0$ and large $l$. Indeed compensate the negative smooth term in $l((1+\delta)\psi-\delta\psi_0)$ with $j_l A-K_Y$, $j_l=\lceil C\delta l+C'\rceil$. Add a cutoff log pole $\eta l\log|z|^2$ inside the positive patch. Nadel vanishing (**CITED**) supplies jets through $\lfloor\eta l\rfloor-d$. The resulting $cl^d$ dimensions exceed the cost of removing $j_l+1$ hyperplanes, each costing $O(l^{d-1})$ by comparison with a fixed ample multiple. Avoid associated centers of the ideal quotient so division preserves membership.

**CHECKED.** A monomial of order $m$ at the pole is integrable exactly when $m+d>\eta l$. Put $\psi'=(\log|\sigma|^2+\phi_A)/l$, $V=\psi'-(1+\delta)\psi$. Then $e^{lV}$ is integrable. For $\rho=(1-\epsilon)\psi+\epsilon\psi'$ one has $-\psi=(-\rho+\epsilon V)/(1+\epsilon\delta)$. Hölder using $e^{V/\delta}$ when $l\ge1/\delta$ gives $\mathcal I(\rho)\subseteq\mathcal I(\psi)$. Conversely strong openness (**CITED**) gives a common $\gamma>0$ preserving the ideal at $(1+\gamma)\psi$. Use Hölder weight $(1-\epsilon)/(1+\gamma)$ and small-exponent integrability of $\psi'$ for the remaining factor. Now $\rho$ is globally strict with the same ideal. Apply Nadel again.

## Limits

Choose $\eta$ independent of small $\delta$, then $\delta$, then $l$, then $\epsilon$. The global curvature gain can be tiny. I did not reprove the vanishing or openness inputs.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. This selects holomorphic sections with an unspecified curvature gain. There is no cutoff-uniform coercivity estimate.
