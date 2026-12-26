---
name: Energy cost of an unordered observation event
does: Turn conditioning an eigenstate on multiscale noisy data into a trial state with polylogarithmic rarity cost.
use_when: A local comparison must survive selecting a rare event without a factor for the number of particles.
kind: concentration
field: Many-body Schrödinger operators
status: proved
checked: Codex checked the score, square-root regularization and conditional tail integral. No quantum screening bootstrap checked.
source: OpenAI math, [§5, observation event cost](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-excess-charge-for-Coulomb-molecules-and-the-outer-radius-of-neutral-atoms-September-24-2026/build/sections/05-observations.tex#L125-L239), [§3, use at positive price](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generalized-ionization-energies-for-full-Coulomb-atoms-September-24-2026/build/sections/03-comparison.tex#L19-L116)
found: 2026-12-22
---

## Statement

**PROVED.** Let $\Psi$ be a normalized antisymmetric $n$-electron eigenstate of a nonrelativistic Coulomb Hamiltonian $H=-\tfrac12\sum_i\Delta_i+V(x)$ in three dimensions with fixed nuclei, eigenvalue $E$, quadratic form $q$. Draw positions and spins from $|\Psi|^2$. Observe finitely many arrays $x_{i,b}+\ell_h U_{hi,b}$ for coordinates $b=1,2,3$, with independent scalar noise of density proportional to $e^{-1/(1-u^2)}\mathbf1_{|u|<1}$, independent of the state. Forget particle labels separately in each array. Assume positive widths with $\sum_h\ell_h^{-2}\le C_0\ell^{-2}$. For any Borel event $A$ of the resulting data, $p=P(A)>0,\ a(x)=P(A\mid x)$,
$$
 \Phi=\sqrt{a/p}\,\Psi,\qquad q[\Phi]-E\le C(C_0)\ell^{-2}\log^5(e/p).
$$
It is a normalized antisymmetric form vector with precisely the conditioned raw marginal. No $n$ or number of arrays enters $C$.

## Why it works

**CHECKED.** Keep sorting inside the event and differentiate the translated noise density. Its score $2u/(1-u^2)^2$ has $L^s$ norm $O(s^2)$ for $s\ge2$ by the exponential tail of $(1-U^2)^{-1}$. Symmetric signs and the square sum bound give $O(\sqrt{C_0}s^{5/2}/\ell)$ in every unit direction. Hölder with $s=\max(2,\log(e/a))$, followed by the supremum over directions, bounds $|\nabla a|$ by $C a\log^{5/2}(e/a)/\ell$. The regularizations $\sqrt{a+\epsilon}$ are uniformly Lipschitz. Their limit has gradient zero almost everywhere on its zero set.

Testing the eigenvalue equation with $(a/p)\Psi$ leaves just $\tfrac12\int|\nabla\sqrt{a/p}|^2|\Psi|^2$. Under the selected law $P(-\log a>t\mid A)\le\min(1,e^{-t}/p)$. Integrating at the split $t=\log(1/p)$ gives the stated fifth moment.

## Limits

**CHECKED.** Labeled events can break antisymmetry. The energy identity requires the eigenstate equation, and a nonlocal kinetic operator changes the error. The library's directional score tensorization gives a different conclusion, an $L^1$ Poincaré inequality.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Select anomalous gauge-invariant coarse data by a compactly smoothed readout. For a local electric Laplacian first compute the operator norm of the map from link derivatives to all readout derivatives with their noise weights. A divergent physical cost kills this use. For the Wilson transfer the logarithm need not have that kinetic form. A cheap trial alone gives no lower spectral bound.
- **ARGUED · Ionization conjecture for individual removal energies (2026-12-22), open.** Test whether the event cost is smaller than the desired single-electron energy increment. The cumulative energy asymptotic alone cannot certify it.
