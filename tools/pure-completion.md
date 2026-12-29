---
name: Transferring purity between monodromy completions
does: Force temperedness from one pure adjoint completion of a generic representation’s semisimple parameter.
use_when: A local calculation and a global weight theorem supply the same Weil part but different nilpotents.
kind: rigidity
field: Local Langlands over function fields
status: proved
checked: CHECKED by Codex for the monomial cancellation, transpose of the orbit differential and determinant contradiction.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Temperedness-at-ramified-places-for-globally-generic-exceptional-groups-October-5-2026/ramified-ramanujan.pdf §3, monodromy and adjoint regularity, §4, local coefficients, §5, Pure completion criterion
found: 2026-12-26
---

## Statement

**PROVED.** Let $k$ be a local function field of residue size $Q$, $G$ split adjoint absolutely simple and $\tau$ irreducible smooth generic over $\mathbb C$ (admitting a nondegenerate Whittaker functional). Use the semisimple local parameter $r=\rho_\tau$ with geometric Frobenius $F$, finite inertia image and semisimple Frobenius. If **some** Weil–Deligne completion $(r,N_*)$ has pure weight-zero adjoint, $\tau$ is tempered. Here $\operatorname{Ad}(r(w))N_*=|w|N_*$, $|F|=Q^{-1}$, and purity means modulus $Q^{j/2}$ on the $j$th adjoint monodromy grade centered at zero.

## Why it works

**CHECKED.** For a linear Weil–Deligne representation write $W=V^I$, $K=\ker N|_W$, $L_N(s)=\det(1-Q^{-s}F|_K)^{-1}$ and $R_N=L_{N^\vee}(1-s)/L_N(s)$ on the dual and original respectively. Each $F$-eigenvalue $c$ on $W/K$ gives $Q^{-1}c$ on $NW$, hence $Qc^{-1}$ on the dual quotient. Its contribution to $R_0/R_N$ is $(1-xc)/(1-1/(xc))=-xc$ for $x=Q^{-s}$. Thus changing completion preserves divisors of these ratios.

**PROVED.** Genericity makes the intertwiner on Whittaker lines nonzero at a positive Langlands exponent. The local coefficient comparison of §4 uses the ratios above on the dual nilradical. Tempered denominators are regular and nonzero there, forcing adjoint regularity at $1$ for the completion from the inducing Levi. The pure completion is regular too since $\ker\operatorname{ad}N_*$ has grades at most zero.

**CHECKED.** In the inertia-fixed Lie algebra let $E_a$ denote the $F$-eigenspace for $a$. Regularity excludes a kernel of $[N,-]:E_Q\to E_1$. This is the Killing transpose of the orbit differential $[-,N]:E_1\to E_{1/Q}$, by finite-inertia averaging and reciprocal pairing. Surjectivity gives an open orbit for the Weil centralizer. Two open orbits in this vector space coincide. The Levi completion therefore inherits purity. Its nilradical summand must have determinant modulus one by symmetric monodromy grades. A proper positive twist instead gives $Q^{-\sum_b b(\nu)\dim V_b}<1$ for the central weights $b$ on the nilradical spaces $V_b$.

## Limits

The CITED parameter and tempered completion results and the §4 globalization argument were not reverified. Nongeneric quotients can lose the Whittaker test. An adjoint determinant cannot see arbitrary central twists.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no transfer seen. Adjoint transversality gives no lower singular-value estimate. Rescaling $N$ by a small nonzero scalar preserves rank and destroys such a bound.
- Generalized Ramanujan over number fields (2026-12-26) — ARGUED, open. At a ramified generic place test first whether a pure completion and the required local coefficient comparison are available.
