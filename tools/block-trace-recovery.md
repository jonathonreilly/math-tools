---
name: Recovering multiplicities from conjugacy-averaged probes
does: Turn compressed central trace data into lower bounds on the rank of a noncentral projection.
use_when: Individual directions do not transform equivariantly but conjugacy averages can be measured.
kind: algebraic
field: Representation theory and arithmetic geometry
status: proved
checked: Central projector saturation and quaternionic sign splitting (Codex, by hand)
source: https://hexagonmath.org/2612.08080v1 Appendix B Lemmas B.6–B.7 and §B.5 pp. 42–45
found: 2026-12-26
---

## Statement

PROVED as a step after the realization in Appendix B. CHECKED finite-dimensional form. Let a compact group $U$ act orthogonally on a finite real space $W$. For inequivalent real irreducibles $S$, write $\tau_S$ for ordinary trace divided by real dimension on $S$. Suppose there are subspaces $V_S$ of dimension $m_S>0$ with
$$m_S^{-1}\operatorname{tr}_{V_S}\big(P_{V_S}R(\bar a)|_{V_S}\big)=\tau_S(a)$$
for all $a$, where $\bar a$ denotes the Haar average of conjugates of $(a+a^{-1})/2$. For every self-adjoint projection $e$ in the represented real group algebra,
$$\operatorname{rank}R(e)\ge\sum_S m_S\tau_S(e).$$
It suffices to test on the support of the density of the central projector of the corresponding $S$.

## Why it works

CITED compact-group orthogonality gives the central isotypic projector by integrating against the real character times $\dim_{\mathbb R} S/\dim_{\mathbb R}\operatorname{End}_U(S)$. The density is conjugation and inversion invariant. CHECKED. Its compressed trace is $m_S$ because the same integral acts identically on $S$. For an orthogonal projection this forces every basis vector of $V_S$ into its range. The entire orbit span is now in that block. On a direct sum of copies the normalized trace of $e$ remains $\tau_S(e)$. Add over orthogonal blocks. If a commuting left quaternionic action is available and the projected space carries a commuting right complex structure $I$, the two eigenspaces of $-L_i I$ have equal dimension since $L_j$ swaps them.

## Limits

The subspaces must coexist in a single representation. This step supplies no realization or arithmetic input. I did not verify the paper's imported analytic estimates, simultaneous realization, width calibration, or descent to rational points. The rank conjecture claim receives no independent certification here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. Character-averaged twist measurements can expose hidden multiplicities in a finite invariant spectral window. This gives a lower bound, useful to falsify a proposed small trace only. Kill the test if the available measurements resolve just the center and all target states are neutral.
