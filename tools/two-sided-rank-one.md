---
name: Eliminating an asymptotic velocity by a rank-one change
does: Force an odd limiting velocity to vanish on a cyclic subspace using two time directions.
use_when: A local parameter can be changed without perturbing evolution on the orthogonal complement of its cyclic subspace.
kind: rigidity
field: Spectral theory and random operators
status: proved
checked: Codex checked the singular separation, overlap differentiation and necessity of energy cuts.
source: Hexagon 2612.05921v1 [Appendix B, (B5)–(B9), Lemma 1, pp. 18–19](https://hexagonmath.org/pdf/2612.05921v1#page=18)
found: 2026-12-22
---

## Statement

PROVED. Fix a conjugation $K$ on a complex Hilbert space, a real unit vector $e$ and self-adjoint $H_1,H_2=H_1+b|e\rangle\langle e|$, $b\ne0$ real, commuting with $K$ in the real-operator sense. Let $X$ be one fixed self-adjoint operator. Suppose bounded self-adjoint $V_j$ commute with all spectral projections of $H_j$, satisfy $K V_j K=-V_j$, and for every $f\in C_0(\mathbb R)$
$$e^{itH_j} f(X/t)e^{-itH_j}\longrightarrow f(V_j)$$
strongly as $t\to+\infty$ and $t\to-\infty$, with the same limit. Both velocities annihilate the common closed cyclic subspace of $e$.

## Why it works

Let $P$ project onto that space. The Hamiltonians coincide on its complement. For $\psi$ in the complement put $u_j=PV_j\psi$. Use $f$ equal to identity on both velocity spectra and cut $\psi$ to any Borel energy set $S$. The two vectors $w_j=e^{-itH_j}1_S(H_j)u_j$ approach each other at both time ends. Thus the two $u_j$ have one spectral measure $\eta$, absolutely continuous with respect to both site measures.

CHECKED. The site transforms obey $m_2=m_1/(1+bm_1)$, so $\Im m_1\Im m_2\le b^{-2}$ in the upper half-plane. The singular parts live on disjoint divergence sets, forcing $\eta$ to be absolutely continuous. On bounded sets with bounded site densities $\rho_j$, write $u_j$ as $g_j$ in the site representations. The derivative of $\langle w_1,w_2\rangle$ is $-ib\,\overline{\langle e,w_1\rangle}\langle e,w_2\rangle$ with second argument linear. Its integral vanishes by the equal limits. Plancherel gives $\int_S\overline{g_1\rho_1}g_2\rho_2=0$ on every such subset. Its integrand has modulus $(d\eta/dE)\sqrt{\rho_1\rho_2}$, forcing $\eta=0$. On the now reducing cyclic space $V_j$ is a real multiplication operator, incompatible with oddness unless zero.

## Limits

One time direction leaves an overlap boundary term. A nonconstant marginal need not give two choices conditional on all other entries. I have not replayed the paper's reported Lean results or checked its passage to almost-sure limits.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. Wilson resampling need not be a rank-one Hamiltonian perturbation and vanishing ballistic current is compatible with arbitrarily low positive energies.
