---
name: Stability of a planar gap by marking the perturbation
does: Gives a volume and coupling independent Poincaré inequality for a free Wilson layer with a small local invariant tilt.
use_when: A large reference interaction can be peeled off face by face and an extensive tilt has a small derivative per link.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: CHECKED by Codex by hand for the marking bound, exposed link integration and final operator estimate. Geometry and imported flow not fully checked.
source: https://doi.org/10.5281/zenodo.25644014 §7 pp. 28–38, especially Theorem 7.1, Lemmas 7.2–7.8 and (36)–(38)
found: 2026-12-28
---

## Statement

**PROVED.** On any finite rectangular patch of the square lattice with free boundary take SU(2) links, one Haar probability per link and density proportional to
$$
\exp\left(2b\sum_p\operatorname{Tr}U_p+2\sum_X\phi_X(U_X)\right),\qquad b\ge0.
$$
Here $X$ ranges over nonempty connected link sets, each term is smooth, real and invariant under site gauge transformations, and the metric has orthonormal generators $i\sigma_j/2$. There exist absolute $\kappa_0,\epsilon_0,c>0$ such that
$$
\sup_e\sum_{X\ni e} e^{\kappa_0|X|}a_X\le\epsilon_0,\quad
a_X=\max_{f\in X}\|\nabla_f\phi_X\|_\infty
\quad\Longrightarrow\quad
c\,\mathrm{Var}(F)\le\tfrac12\sum_e E|\nabla_e F|^2
$$
for every smooth gauge invariant $F$.

## Why it works

**PROVED.** Reveal plaquettes by rows. In two replicas with a common revealed part split each paired tilt factor into its infimum plus a nonnegative remainder. Mark the remainder. **CHECKED.** Conditional on configurations, marks are independent with probabilities at most $1-e^{-4\,\mathrm{osc}\,\phi_X}\le8\pi |X|a_X$. Joint domination survives any conditioning on the revealed links. There is no $b$ in this bound.

**PROVED.** Fill holes in the marked clusters together with the frozen set. An adjoint transport across a free bridge averages to zero. For a covariance, swap copies on one filled component unless the two supports are connected. **CHECKED.** Where the two incident faces are in the exterior and the exterior dual graph remains connected to the outside avoiding the bridge and retained links, integrate along a dual tree from outside in. Each new face loses its parent link at constant cost, so the bridge is Haar and independent of retained data. The geometry needed to find such a bridge is essential.

**PROVED.** With $B=\max(1,b)$ take the least $r\ge2$ with $r(r-1)\ge B$. The **CITED** unperturbed transport flow splits on successive blocks. Its mean squared amplitude contracts after a block since the perturbation of the adjoint mean per plaquette is $O(\epsilon_0/B)$. Differentiating a conditional mean now costs a transported gradient and a covariance with the derivative of the tilt.

**CHECKED.** For that covariance the martingale increment matrix in Lemma 7.8 has majorant $\rho^{i+|s|}+B^{-1/2}\rho^{|s|}1_{i\le2r+C}$, where $i,|s|$ are coordinate separations and $\rho<1$. Both row and column sums are $O(1+r/\sqrt B)$. The flow matrix has sums $O(r)$ by geometric contraction. Duality and orthogonality of increments therefore give squared covariance cost $O(\epsilon_0^2r^2)\mathrm{Var}(F)$. The conditional face gap of order $B$ absorbs this since $r^2\le9B$.

## Limits

**ARGUED.** Constants are existential. The long path geometry, the full covariance estimate and earlier one-face estimates have not been independently established here. A closed surface can keep the last face constraint. The corresponding anisotropic stack theorem needs small transverse couplings and disjoint strong direction pairs.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, open only as a subsidiary estimate.** Try marking the residual interaction after conditioning on a coarse skeleton, with the large planar action kept exact. First compute the weighted derivative sum for one transverse plaquette. In the isotropic bare action it grows with the coupling, so direct application fails. A seam estimate must also handle winding. Haar averaging kills the SU(2) adjoint transport whereas the U(1) adjoint is trivial.
- Yang-Mills mass gap (2026-12-29), row 2753, gpt-6.3-astra max, four sessions, author only, not checked. Suggested the marking of layers for a covariance bound on good cubes (section 13.5), which was proved separately. The result bounds local noise and gives no gap. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-tools-on-field.md).
