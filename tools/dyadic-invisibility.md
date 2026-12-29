---
name: Propagation of small observation through all Poisson bands
does: Control the restricted square function of a one-sided spectrum by its observed norm with no factor counting the bands.
use_when: Separate convergence for each scale cannot justify selecting one scale among a growing number.
kind: multiscale
field: Hardy spaces and dispersive equations
status: proved
checked: CHECKED by Codex by an outer-factor derivative calculation and the weighted orbit norm comparison.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/cylinders.pdf §2, Lemma 5, pp. 2–3. https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/moving-line.pdf §2.1, Eq. (3), p. 2. https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/intersections.pdf §2, Lemmas 2–3, pp. 3–4.
found: 2026-12-28
---

## Statement

PROVED. For $u\in L^2$ on a line or circle of any length with nonnegative frequencies $k$, $U_r=e^{-rk}u$ in multiplier notation, measurable $A$, $0<d<1$, $Q>1$,
\[
 \sum_{j\in\mathbb Z}\|1_A(U_{2^j}-U_{2^{j+1}})\|_2^2
 \le C d\|u\|_2^2+C Q^{-d}(\|u\|_2^2+Q^2\|1_Au\|_2^2).
\]
Passive variables and fiber-dependent sets are allowed. On the line paper 12 gives the alternative $C\lambda^{-1}(\|u\|_2^2+e^{2\lambda}\|1_Au\|_2^2)$ for $\lambda>0$.
 
Weighted version (paper 11). For finite lists of compact-spectrum $v_i\in L^2(\mathbb R^2)$ let $L_i=c_i+V_i\cdot\xi\ge0$ on their respective spectra. Let individually bounded measurable $w_i\ge0$ satisfy $w_i(x+tV_i)\le C(1+|t|)^C w_i(x)$ uniformly. Use squared norm $\sum_i\int_E w_i|v_i|^2$. If full norms stay bounded and norms on varying $A$ vanish, the **sum** of squared norms on $A$ of $(e^{-rL_i(D)}-e^{-4rL_i(D)})v_i$ over $r=4^{-j},j\ge0$ vanishes.

## Why it works

In the first proof integrate the derivative square over heights with weight $r$ times the Poisson extension $\theta$ of $1_A$. On $\theta\ge d$, logarithmic submean makes $|U|\le Q^{-d}P_r*(|u|Q^{1_A})$. A logarithmic energy function controls the derivative there. The alternative line proof takes an analytic $g$ with real part $\theta$, $b=e^{-\lambda g}$, $G=U/b$. CHECKED $U'=2\sqrt b(\sqrt bG)'-bG'$, so $\theta|U'|^2\lesssim\lambda^{-1}(|(\sqrt bG)'|^2+|G'|^2)$. Vertical Cauchy–Schwarz and derivative submean move the restriction into $\theta$ up to constants. Integrate using $\int_0^\infty r k^2 e^{-2rk}\,dr=1/4$ for $k>0$.
 
For the weighted variant lift to $(1-iz)^{-N}e^{izL_i(D)}v_i(x)$ in the upper half-plane. Its boundary translates by $tV_i$. CHECKED integrating $w_i(x)$ after this translation costs at most $\int(1+t^2)^{-N}C(1+|t|)^Cdt$, finite for $2N>C+1$ and bounded below on $|t|\le1$ using reverse comparison. Pull back $A$ by the same translation. Removing the prefactor costs summable squared errors $O(r^2)$ vanishing for each fixed height by single-height propagation.

## Limits

Take the sequence limit before $Q\to\infty$ then $d\downarrow0$, or before $\lambda\to\infty$. Two-sided spectra can grow under the analytic extension. I did not rederive the entire logarithmic Hessian proof.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED try only for a family of time matrix elements with positive energy and a common bounded Hardy norm. A single unconstrained zero-energy atom escapes every difference. Check whether a trace-weighted family normalized by the vacuum has a uniform norm without assuming the desired trace bound. Open. There is no source of small observation from positivity alone.
- Moving thick detectors on the line (2026-12-28) — PROVED a frequency selection step valid for arbitrary measurable masks. It leaves the spatial interference problem.
