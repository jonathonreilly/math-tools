---
name: A sharp plaquette cutoff can destroy relative form bounds
does: Exhibit centered gauge-invariant boundary data on which one marked temporal plaquette costs arbitrarily much relative to the unmarked transfer even in the neutral sector.
use_when: A rare-event bound under a positive measure is being used inside a quadratic form with signed endpoint insertions.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: CHECKED by Codex — hand derivation including local and spatially invariant neutral variants, separate tensor-power check of the smooth coefficient and Lean 4.36.0 for the last inequality only
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §2 (2.4), §10.1 p. 42 and Appendix B.3–B.4 motivate the test only. Scan derivation below, using the transfer setup of library entry plaquette-moments.
found: 2026-12-26
---

## Statement

ARGUED here. This counterexample is a test of a proposed transfer of two ideas from the Higgs paper. It is not a result or an assumption of that paper.

Fix $\beta>0$ and a periodic spatial cubic lattice of side $D\ge3$. Use four-dimensional SU(2) Wilson transfer over one time step, Haar probability, with $d(U)=1-\operatorname{Re}\operatorname{tr}(U)/2$ and factor $e^{-\beta d(U)}$ per plaquette. Split the spatial weights equally between the two endpoints. Call the unmarked transfer $T$. Let $T_c$ include the additional factor $\mathbf1_{\{d(U_p)>c\}}$ on **one fixed temporal plaquette**, $0<c<2$.

For every $C\ge0$ there is a gauge-invariant square-integrable real boundary function $v$, odd under a spatial center flip, such that
$$\langle v,T_c v\rangle>C\langle v,Tv\rangle>0$$
for $C>0$, and both forms are positive for the witness when $C=0$. In particular it is orthogonal to every center-even vacuum vector. The failure already occurs for a fixed finite lattice and coupling.

**ARGUED stronger versions.** The inequality also fails on the center-even subspace, even after imposing *any finite number of real linear homogeneous constraints* on the boundary data. One may require either of the following extra properties.

1. The function depends only on the links in the spatial plaquettes touching one fixed elementary spatial loop through the marked link, including that loop.
2. The function is invariant under the entire group of spatial lattice translations, axis permutations and reflections. This version works even if the mark is averaged uniformly over temporal plaquettes in the step.

These are two choices of witness. In particular take one constraint to be orthogonality to the ground vector.

## Why it works

CHECKED by hand. Let $M$ multiply by the square root of the full spatial weight at a slice. It has bounded inverse at fixed size. An integration over temporal links implements the gauge average on one endpoint. For invariant data, changing the spatial links at that endpoint by the vertex rotations absorbs all the temporal links. Thus the forms on $v$ reduce to the forms on $Mv$ for a product of central link convolutions. The cut changes just the factor at one link $e$. This works even for the discontinuous weight since it is a class function.

Take a straight spatial loop winding once through $e$ and let $Mv$ be the character of its ordered product in the dimension-$n$ irreducible representation, with $n$ even. Flipping the sign of the links crossing a perpendicular dual section leaves $M$ invariant and multiplies this character by $(-1)^{n-1}=-1$. Every loop link carries the same representation and the other links are constant. By centrality each convolution acts by its character integral divided by $n$. In the angle variable $0\le\theta\le\pi$ the Haar class density is $2\sin^2\theta/\pi$ and $\chi_n=\sin(n\theta)/\sin\theta$. Hence the two forms are $r_n A_n,r_n B_n$ with the same $r_n>0$, where
$$
 f(\theta)=e^{-\beta(1-\cos\theta)}\sin\theta,\quad
 A_n=\int_0^\pi f(\theta)\sin(n\theta)\,d\theta,\quad
 B_n=\int_{\theta_0}^\pi f(\theta)\sin(n\theta)\,d\theta,\quad
 \theta_0=\arccos(1-c).
$$
CITED background used here is the SU(2) character formula and Schur's lemma. For positivity expand $e^{-\beta}e^{\beta\chi_2/2}$ in powers of $\chi_2$. The recurrence $\chi_2\chi_j=\chi_{j+1}+\chi_{j-1}$ with $\chi_0=0$ shows all multiplicities are nonnegative and $\chi_n$ first appears at power $n-1$. Orthogonality gives $A_n>0$. It also bounds $A_n$ by $(\pi/2)e^{-\beta}\sum_{\ell\ge n-1}\beta^\ell/\ell!$ since multiplicities at power $\ell$ are at most $2^\ell$.

CHECKED independently for the size comparison. Twice integrating by parts gives, with $K=1+\beta+\pi(1+3\beta+\beta^2)$,
$$
 n^2 A_n\le K,\qquad
 n^2 B_n\ge n f(\theta_0)\cos(n\theta_0)-K .
$$
Indeed $|f'|\le1+\beta$ and $|f''|\le1+3\beta+\beta^2$. Only the cut integral has an interior boundary term of order $1/n$. Arbitrarily large even $n$ have $\cos(n\theta_0)\ge1/2$. For rational $\theta_0/\pi$ use multiples of the period. Otherwise pigeonhole the first $N+1$ multiples of $\theta_0/\pi$ into $N$ equal intervals. Nonzero differences approaching an integer require unbounded indices. Double these indices. Choose $n f(\theta_0)/2>(C+1)K$ to finish. For $c=1$ simply take $4\mid n$.

**CHECKED local construction.** Choose one elementary spatial square $P$ through $e$. Factor $M=M_{\rm near} M_{\rm far}$, where the near product includes exactly the spatial plaquettes containing a link of $P$. Put $v_n=M_{\rm near}^{-1}\chi_n(U_P)$ for the same large even dimensions as above. A global center flip crosses a contractible plaquette evenly. Now $Mv_n=\chi_n(U_P)M_{\rm far}$, a tensor product in the four loop links versus the rest. Thus the other links contribute the same strictly positive quadratic form to both kernels, and the ratio is still $B_n/A_n$. Distinct dimensions are mutually orthogonal for **both forms**, by character orthogonality on a loop link and diagonality of each central convolution. Given $d$ constraints, take $d+1$ such dimensions with ratios above $C$. A nonzero real combination satisfying the constraints exists by dimension and preserves the strict inequality by diagonality.

**CHECKED invariant construction.** Instead put $Mv_n=\sum_P\chi_n(U_P)$ over every geometric spatial square, counted once. Reversing orientation has no effect. Distinct squares are orthogonal in both forms because one has a link absent from the other and its nontrivial character averages to zero on that link. All squared unmarked norms in this sum are equal. Of $3D^3$ squares, four use $e$. On the rest the ratio is the cut constant-mode coefficient divided by the full one, $B_1/A_1>0$. The combined ratio therefore exceeds or equals $4B_n/(3D^3 A_n)$. Take this above $C$ at the fixed volume and apply the same dimension argument. Spatial symmetry gives the assertion about the averaged mark. Neither construction needs the asymptotic behavior of a vacuum wavefunction.

[Obstructions.sharpCut](../work/2026-12-23/b01/Obstructions.lean) checks the last comparison given the coefficient estimates and a common positive multiplier. The integrals, representation theory and construction of the witness are hand arguments.

## Limits

ARGUED. The witnesses can have very high spin and depend on the requested constant. A local boundary function here uses Haar coordinates. It need not be a fixed local observable multiplied by the interacting vacuum wavefunction. This leaves estimates for a specified fixed observable or a proven spectral restriction open. There is no contradiction with a joint tail probability under the positive Wilson measure, or with an analytic change of coupling. A pointwise upper bound on the kernel need not be an upper bound in quadratic-form order.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Failed transfer. Replacing a bad plaquette by a scalar multiple of the unmarked kernel in every reflected form fails even for one defect, including on the neutral subspace. Check the high-spin coefficients before using a majorant with signed endpoints. A viable replacement must bound the relevant vectors or allow an additive error small enough for the two-time test. This supplies no mass estimate.
