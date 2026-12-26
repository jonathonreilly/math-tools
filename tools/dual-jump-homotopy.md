---
name: Repairing commuting projections on the jump range
does: Correct biorthogonal duals by a local right homotopy while preserving their moments and mesh scaling.
use_when: A local retraction misses commutation but its defects land in a smaller exact complex.
kind: local-to-global
field: Finite element exterior calculus
status: proved
checked: Codex by hand, operator identity, projection property and mesh powers
source: https://arxiv.org/pdf/2612.40747v1, §3, eqs. (3.22)–(3.35), Lemmas 3.7–3.9 and Thm. 3.12, pp. 10–13
found: 2026-12-26
---

## Statement

PROVED in dual working spaces. CHECKED algebraic form. Let D lower degree on a finite graded vector space, D²=0. Let P be a degree-zero projection with PD(I−P)=0. Put J=DP−PD. Suppose H raises degree on im J with values in ker P. Then P′=P−HJ is a projection with ker P′=ker P, and
$$DP'-P'D=(I-DH-HD)J.$$
It commutes exactly iff DH+HD=I on im J. This permits a homotopy into the larger annihilator, without contraction of the entire ambient complex.

For the dual construction use D=d*, a dual working space closed under D, a conforming primal subcomplex with basis λ_i and biorthogonal duals A_i in the working space. Require the adjoint pairing on the conforming basis and the domain of d, and put Pv=Σ⟨v,λ_i⟩A_i. Then the annihilator is invariant by adjointness. Corrected duals A_i−HJ A_i give a commuting primal projection u↦Σ⟨u,A_i−HJ A_i⟩λ_i.

## Why it works

CHECKED. J=J P, PJ=0 and DJ=−JD. Thus im J is stable and P′P=P′, PP′=P give idempotence and the kernel. Expand the commutator using anticommutation. The correction is invisible on the conforming basis. Commutation transfers by testing against each corrected dual and using adjointness.

PROVED. For local L² bounds at degree ℓ assume initial dual size O(h^{ℓ−ρ}), derivative size O(h^{ℓ−1−ρ}), locally comparable h, bounded local derivative coefficients with bounded row counts and support enlargement, and local H of norm ≤Ch on the jumps. Corrected duals have the original scaling. With reciprocal primal sizes, uniform neighborhood overlap and bounded local counts, Cauchy–Schwarz yields local stability.

## Limits

Check the derivative domain after correction. A closed nonexact jump in the annihilator prevents the required homotopy. I did not independently verify the matching and nonmatching spline basis constructions in §§4–5.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Open for linearized blocking only. Compute the commutator of averaging and a lattice differential. For a covariant D the same calculation has the additional term H[D²,P] if H extends to it. CHECKED. A three-dimensional test already fails. Let $D e_2=e_1,D e_1=e_0,D e_0=0$, P the projection onto $e_2$, and H send only $e_0$ to $e_1$. Then $DH+HD=I$ on the jump range spanned by $e_1$, yet $H[D^2,P]e_2=e_1$. The [ring identity](../work/2026-12-25/b10/Checks.lean) checks the sign. ARGUED. Test the curved term on a single plaquette. A uniform bound on that term and a nonabelian improvement would both be needed.
