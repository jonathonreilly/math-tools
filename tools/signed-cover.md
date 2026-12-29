---
name: Compare signed correlations to a two-sheeted positive cover
does: Use one partition deficit to control both symmetric and antisymmetric two-point functions across a signing.
use_when: A sign-changing seam makes positive correlation inequalities unavailable on the base.
kind: comparison
field: Ising models
status: proved
checked: CHECKED by Codex by expanding the overlap law and bounding the two signed errors separately.
source: https://doi.org/10.5281/zenodo.25645392 §5.1, Proposition 5.1, pp. 14–15.
found: 2026-12-28
---

## Statement

**PROVED.** Take a finite zero-field Ising graph with finite \(J_e\ge0\), arbitrary signs \(\xi_e\), and the positive double cover crossing sheets on negative edges. Write \(Z,Z_\xi,\widetilde Z\) and \(G,G_\xi,\widetilde G\) for their ordinary spin partition sums and two-spin expectations (unsigned base, signed base, cover). At vertices \(a,b\) let \(S_\pm=\widetilde G(a_1,b_1)\pm\widetilde G(a_1,b_2)\). Put \(B=\widetilde Z/Z^2,\ D=Z_\xi^2/Z^2\). Then
\[
 0<B\le1,\quad 2B-1\le D\le B,\quad
 G(a,b)\le S_+\le G(a,b)/B,\quad
 |G_\xi(a,b)-S_-|\le 2G(a,b)(1-B)/(BD).
\]

## Why it works

**CITED** inputs are the overlap representation and ferromagnetic association. In two unsigned copies let \(U\) be the set where spins agree. Its law is proportional to \(Z_{2J}(U)Z_{2J}(U^c)\) on induced graphs, log-supermodular by Griffiths inequalities. For a vertex subset \(V\) set \(r(V)=Z_{2\xi J}(V)/Z_{2J}(V)\), \(F(V)=1_{\{a,b\in V\}}G_{2J,V}(a,b)\), and \(A(V)\) the corresponding signed quantity multiplied by \(r(V)\). The FK expansion makes \(r\) the decreasing probability of no frustrated open cycle. \(F\) increases and the high-temperature expansion gives \(|A|\le F\).

**CHECKED.** Bonds across the agreement cut cancel. The cover reweights only the disagreement set by \(r(U^c)\), giving \(B=Er(U^c)\). Two signed copies give \(D=Er(U)r(U^c)\). The bounds follow from \(0<r\le1\), symmetry, and \(xy\ge x+y-1\). Sheet sums and differences give \(G=2EF(U),\ BS_+=2E[F(U)r(U^c)],\ BS_-=2EA(U^c),\ DG_\xi=2E[A(U^c)r(U)]\). Association controls the symmetric term. In the last term dropping \(r(U)\) costs at most \(G(1-B)/D\) after division, since \(F(U^c)\) decreases and \(1-r(U)\) increases. Switching denominators costs at most \(G(B-D)/(BD)\).

## Limits

This is an absolute error on the scale of the positive correlation. A small \(B\) makes the estimate uninformative. No screening or mass assumption enters the finite result. The later continuum scattering analysis was not verified.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. An analogous seam comparison would need a positive overlap variable. For two SU(2) copies, equality of continuous links has Haar probability zero. A center-bit reduction still has to handle signed residual plaquette couplings. This blocks a literal transfer.
- Finite-size corrections with antiperiodic boundary conditions (2026-12-28), ARGUED. Test the cover ratio before estimating a small signed correlator by image subtraction.
