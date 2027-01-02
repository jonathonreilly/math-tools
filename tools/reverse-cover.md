---
name: Forward and reversed cover clocks on a simplex
does: Bound stationary mean cover time below by twice Kemeny's constant for arbitrary finite irreducible chains.
use_when: The last target is future-dependent and the directed occupation kernel is asymmetric.
kind: bound
field: Probability on networks
status: proved
checked: Codex · checked the stopped telescope, transpose and support minimum argument
source: https://hexagonmath.org/2612.09399v1 §2, opposite clocks through the simplex minimum
found: 2026-12-29
---

## Statement

PROVED · For a finite irreducible discrete chain on at least two states, started with stationary law $\pi$, let $C$ be the first time all states have appeared, counting time zero. Put $K=\sum_j\pi_j E_iT_j$, independent of $i$. Then $E_\pi C\ge2K$ without reversibility.

More generally put $L=\mathrm{diag}(\pi)(I-P)$. Run the continuous network walk of generator $-L$, charging $w_i$ per unit time at $i$, with any probability vector $w$ also used as starting law. Its expected charge to full cover is at least $2K(w)$, where $K(w)=\sum_j w_j H^w_{ij}$ for the corresponding mean hitting charges.

## Why it works

CHECKED · Let $Z_J$ be the padded inverse of $L$ off a nonempty target set $J$. Inclusion-exclusion for the cover gives occupation matrix $G=\sum_J(-1)^{|J|+1}Z_J$. Reversal transposes it and preserves $g_j=w^TZ_{\{j\}}w$. The inverse $A$ of $L$ on centered vectors, zero on constants, gives $H^w_{ij}=(e_i-e_j)^TA(w-e_j)$. Thus $K(w)$ is independent of start and the commute matrix $R$ is independent of $w$, with $Rw=K(w)\mathbf1+g$.

List the support in reverse discovery order $i_j$, with masses $b_j$, prefix masses $s_j$, discovery charges $t_j$. Telescope $t_1-\sum b_jt_j$ as
$$\sum_{j\ge2}\frac{b_j}{s_js_{j-1}}\sum_{l<j} b_l(t_l-t_j).$$
At discovery $i_j$ the whole unvisited set is known. Replace the inner sum in expectation by hitting charges, then bound each by $H^w_{i_j i_1}-H^w_{i_l i_1}$. A second telescope gives $g_{i_1}$. Thus both cover costs from a support point minimizing $g$ are at least $(Rw)_i$.

Minimize $w^TFw$ with $F=(G+G^T)/2-R$ on the closed simplex. At a minimum $Fw$ is constant on the support, so that one good row proves nonnegativity everywhere. Take $w=\pi$ to restore step means.

## Limits

The minimizer can lie on a face. Full cover dominates support cover. Conditioning on the last label before applying Markov would be invalid. I did not check the reversible inverse theorem.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Untested. The transferable part is the simplex argument for a finite seam kernel after symmetrization. Test whether every nonnegative mixture has a nonnegative residual on at least one occupied row. A negative diagonal defeats it immediately. There is no hitting-clock identification.
