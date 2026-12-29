---
name: Converting scalar endpoint mixtures into a joint measurement test
does: Construct positive partial transpose entangled states from two noncommuting projections on a multiplicity space.
use_when: Every scalar slice admits endpoint weights but the slices may have no common positive matrix weights.
kind: counterexample
field: Quantum information and representation theory
status: proved
checked: Codex checked the endpoint interpolation, four-ray identity and projection obstruction. The reduced representation coefficients and author Lean files were not replayed.
source: https://doi.org/10.5281/zenodo.25643617 Main PDF §§3–6, esp. pp. 13–18, Propositions 2–6
found: 2026-12-28
---

## Statement

**PROVED.** Let $d\ge2$, $U_\mu$ be a finite-dimensional irreducible representation of $U(d)$ with decreasing (weakly) integral highest weight $\mu$, and $m\ge1$. For states invariant under $U\otimes U_\mu(U)\otimes I_m$ on $\mathbb C^d\otimes(U_\mu\otimes\mathbb C^m)$, positivity under partial transpose (PPT) implies separability across the displayed cut for all such states iff $m=1$ or $\mu$ has at most one strict descent.

Set $\ell_i=\mu_i-i$, $D_i=\prod_{k\ne i}(\ell_i-\ell_k)$ and $I_j=[\ell_{j+1},\ell_j-1]$. For every choice of endpoints $r_j\in I_j$ form $p_i=\prod_j(\ell_i-r_j)/D_i$. Let $K$ be the cone of these vectors. Write an invariant Hermitian operator as $\sum_i (P_i/\operatorname{tr}P_i)\otimes X_i$ where $P_i$ projects onto the summand of weight $\mu+e_i$ in $\mathbb C^d\otimes U_\mu$, setting absent coefficients to zero. PPT including positivity means $(u^*X_i u)_i\in K$ for every $u$. Separability means $X_i=\sum_\tau p_i^\tau W_\tau$ with the **same** positive semidefinite weights $W_\tau$ for every $i$.

## Why it works

**PROVED.** The scalar trace-one coefficients interpolate a monic degree $d-1$ polynomial $Q$ with $Q(\ell_i)=D_i p_i$. The transposed weights are $Q(\ell_i-1)/D_i$ by the branching calculation. Alternating signs put one root in each disjoint $I_j$. Independently randomize each root between endpoints preserving its mean. Multiaffinity preserves $Q$ in expectation. Endpoint states are twirled products. For a right vector entangled with multiplicity, splitting under $U(d-1)$ gives a positive partial Gram matrix per branch. Decomposing each branch into endpoints gives common weights. Compression on multiplicity commutes with transposition, proving the scalar test. With at most one free interval the endpoint rays are independent, so their dual coordinates give positive weights.

**CHECKED · Explicit failure.** Choose two nondegenerate intervals $[a,A],[b,B]$ with $A<b$. Freeze all other roots at lower endpoints with product of factors $N(x)$. Take
$$
(Y_{00},Y_{10},Y_{01},Y_{11})=
((B-A)(x-a)(x-b),(B-a)(x-A)(x-b),
(b-A)(x-a)(x-B),(b-a)(x-A)(x-B)).
$$
Then $Y_{00}+Y_{11}=Y_{10}+Y_{01}$ by evaluation at $a,A,b$. Use $Z=Y_{00}I+(Y_{10}-Y_{00})E+(Y_{01}-Y_{00})F$ for projections onto $e_1,(e_1+e_2)/\sqrt2$. Set $X_i=N(\ell_i)Z(\ell_i)/D_i$ and normalize the whole operator by its positive trace. Each scalar compression is a positive mixture with independent Bernoulli probabilities $\langle E\rangle,\langle F\rangle$. Frozen zero coordinates force all other endpoint weights to vanish. Interpolation and independence of the first three quadratics force four rescaled positive matrices $G_{ij}$ summing to identity, with marginals $E,F$. Since $G_{1j}\le E$ and $G_{0j}\le I-E$, this would give $EF=G_{11}=FE$, impossible.

## Limits

**CHECKED.** This is one irreducible right type with multiplicity. The polynomial formula does not apply unchanged to a direct sum of distinct types. The cross weights must be positive operators, not signed solutions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), untested diagnostic.** Test a proposed common positive decomposition of boundary channels on a two-dimensional intertwiner multiplicity using noncommuting rank-one projectors. A scalar proof alone is unsafe. For the exact defining-representation SU(2) case here there is only one possible descent, so this counterexample requires a different channel cone.
