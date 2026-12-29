---
name: A Poincaré lift with the horizontal zero mode removed
does: Converts global centering into exact centering on every horizontal fiber at fixed compact support cost.
use_when: An unfolded correlation has a large diagonal and the periodizing group conjugates the two generating derivatives.
kind: algebraic
field: Automorphic forms
status: proved
checked: Codex checked the compact divergence, bracket sign, periodization and derivative count by hand. No audit of the entire arithmetic QUE proof.
source: https://doi.org/10.5281/zenodo.25648357 §4 Proposition 4.1, pp. 10–11
found: 2026-12-26
---

## Statement

**PROVED.** Let \(G=\mathrm{PSL}_2(\mathbb R),\ \Gamma=\mathrm{PSL}_2(\mathbb Z)\), \(\Gamma_\infty=\{n(j):j\in\mathbb Z\}\) with \(n(x)\) upper unitriangular. Write \(g=n(x)\operatorname{diag}(\sqrt y,1/\sqrt y)k(\theta)\), \(y>0,\ \theta\bmod\pi\), \(k\) a rotation. Fix compact \(K_0\subset\Gamma\backslash G\). Every smooth \(F\) supported there of zero Haar integral admits a linear lift \(\beta\in C_c^\infty(\Gamma_\infty\backslash G)\), in a fixed strip \(0<c\le y\le C\), with
\[
 \sum_{\gamma\in\Gamma_\infty\backslash\Gamma}\beta(\gamma g)=F(g),\qquad
 \int_0^1\beta(x,y,\theta)\,dx=0\quad\text{for every }y,\theta .
\]
For nonnegative integers \(r,s\), the normalized Fourier coefficients against \(e^{2\pi ihx+2id\theta}\) satisfy
\[
 \sup_y|\widehat\beta_{h,d}(y)|\lesssim_{K_0,r,s}
 (1+|h|)^{-r}(1+|d|)^{-s}\|F\|_{C^{r+s+2}} .
\]

## Why it works

**CHECKED.** Lift a partition of unity on evenly covered patches to get compact \(f\) on \(G\) periodizing to \(F\), with zero integral. Write \(y^{-2}f\) as a coordinate divergence. Subtract its \(x\)-marginal times a fixed unit bump in \(x\), and integrate the remainder from the left to get a compact primitive. Repeat on the marginal in \(y\), retaining the \(x\) bump. The final angular marginal has zero mean, hence a periodic primitive. Multiply the components by \(y^2\) to obtain Haar divergence, with no derivative cost on a fixed box.

Use fields \(L_Z\) differentiating \(\exp(tZ)g\), a divergence-free right-invariant frame for \(X=E_{12},Y=E_{21},H=[X,Y]\). Since \([L_X,L_Y]=-L_H\), the divergence with frame coefficients \(u_i\) becomes
\[
 f=L_X(u_1-L_Yu_3)+L_Y(u_2+L_Xu_3)=L_X\psi_++L_Y\psi_- .
\]
For \(w=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)\in\Gamma\), \(\operatorname{Ad}_{w^{-1}}Y=-X\). Reindex the second periodization by left multiplication by \(w\). It now suffices to periodize \(L_X(\psi_+-\psi_-\circ\ell_w)\), where \(\ell_wg=wg\). Since \(L_X=\partial_x\), summing first over integer translations kills the horizontal mode exactly. The two frame derivatives and Fourier integration by parts give the stated cost.

## Limits

The Weyl element must implement an allowed reindexing. A tilted volume adds a divergence term, and the primitive bounds can depend on the tilt. This removes one diagonal before a shifted-sum estimate. The estimate itself is a separate input.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), failed for a direct two-axis norm bound.** Try to replace a global vacuum subtraction by conditional centering along generating color circles. The decisive test is whether the inverse stays bounded for the one-link law with all six staples aligned. See [circle-redraw](circle-redraw.md) for a two-axis obstruction and a uniform comparison after averaging axes. The compact Haar lift alone does not supply a Wilson estimate.
- **ARGUED · effective quantum unique ergodicity (2026-12-26), open for other quotients.** First test cusp widths and whether the opposite root direction is identified in the same quotient. A change of cusp can leave a second diagonal.
