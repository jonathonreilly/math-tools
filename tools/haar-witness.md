---
name: Rejecting a compression by a forced Haar marginal
does: Use one small-cost observable on a top state to show that a symmetry projection barely reduces the operator norm.
use_when: Vectors fixed by a proposed average have a prescribed marginal that conflicts with concentration under a transfer operator.
kind: comparison
field: Transfer operators and compact gauge groups
status: conditional
checked: CHECKED by hand on the Wilson action under the transfer trace identities, with scalar implications checked in Lean
source: Derived here for the trace comparison inspired by https://arxiv.org/pdf/2612.35684v1 Appendix B p. 7 and https://arxiv.org/pdf/2612.35727v1 Eq. A4 p. 12
found: 2026-12-26
---

## Statement

CHECKED by hand. This test was developed here. In \(H=L^2(X,\mu)\) let \(K\) be positive semidefinite and Hilbert–Schmidt, \(A=\wedge^2 K\). Take five orthogonal projections \(P_r\) on \(\wedge^2 H\) with \(\sum P_r\le I\). Set \(Q_r=I-P_r,\ C_r=Q_r A Q_r,\ b_r\ge\|C_r\|,\ B=\sum b_r^2\operatorname{Tr} C_r^2\).

For each \(r\) suppose there are a set \(E_r\subset X\) and a normalized top eigenvector \(u_r\) of \(K\) such that

1. \(\int_{E_r^c}|u_r|^2d\mu\le1/32\).
2. Every unit vector \(v\) in the range of \(P_r\) gives each marginal of \(|v|^2d\mu^2\) mass at most \(1/64\) on \(E_r\).

Then
\[
 \|C_r\|\ge(7/8)\|A\|,\qquad
 64B\ge147\,\|A\|^2\operatorname{Tr} A^2 .
\]
In particular the [matching comparison](matching-frame.md) cannot improve the unsplit sufficient test. These constants are uniform in the dimension and in the number of variables.

## Why it works

If \(A\ne0\), complete \(u_r\) with a unit orthogonal eigenvector \(z\) of highest remaining eigenvalue. The normalized \(w=u_r\wedge z\) is a top vector of \(A\). On \(E_r^c\times E_r^c\), its squared norm is the two-vector Gram determinant of the restrictions, at most \(1/32\). On the complement, the squared norm of \(v\) is at most \(2/64\) by the union bound. Cauchy–Schwarz on the two regions gives
\[
 |\langle v,w\rangle|^2\le 2(2/64+1/32)=1/8 .
\]
Thus \(\|P_r w\|^2\le1/8\). Reversing factors gives \(\|C_r\|=\|A^{1/2}Q_r A^{1/2}\|\ge(7/8)\|A\|\). For each unit eigenvector \(v_i\) of \(A\) put \(q_{ir}=\|P_r v_i\|^2\). The sum \(\sum_r(1-q_{ir})^2\) is at least \(5-2\sum_r q_{ir}\ge3\). Summing squared diagonal entries of \(A^{1/2}Q_r A^{1/2}\) gives \(\sum_r\operatorname{Tr} C_r^2\ge3\operatorname{Tr} A^2\). Multiply the bounds. Rank at most one for \(K\) gives the trivial case.

## Limits

The witness may vary with the projection. The bound can fail when the averaging law tracks the concentrated marginal. It excludes a gain for this norm times second-trace criterion only. It imposes no lower bound on the physical gap.

CHECKED [HaarWitness.lean](../work/2026-12-23/b05/HaarWitness.lean) verifies the scalar overlap, Rayleigh and trace inequalities, the final implication and the two-set exclusion step. Kernel log lists the axioms. The Haar marginal, Gram determinant, thermodynamic estimate and transfer hypotheses below are outside Lean.

## Tried on

- **Wilson theory after spanning-tree gauge fixing (2026-12-26) — CHECKED conditional rejection.** Consider a finite three-dimensional periodic spatial box with sides at least four. Assume a nonzero positive transfer operator \(T\), with some positive integer power Hilbert–Schmidt. Assume the periodic four-dimensional Wilson trace identities for arbitrarily long times \(m\) at this fixed spatial volume. In particular inserting a bounded spatial plaquette observable \(F\) gives expectation \(\operatorname{Tr}(M_F T^m)/\operatorname{Tr}T^m\). Use \(K=T^q\) for any positive integer \(q\) for which this is Hilbert–Schmidt. Extend by zero from the physical space on the non-tree holonomies, with any arrangement of the five rows and any constant padding as in the companion card.

  **Forced marginal.** Fix any non-tree edge. For each \(r\) choose a spatial plaquette through it missing its partner, if it has one. Two incident squares in different coordinate planes intersect in just this edge, so one works. With tree links set to the identity the plaquette word contains that variable once, and its partner is absent. One independent left rotation in the average therefore makes the word Haar in each replica separately. For invariant \(v\), the law with density \(|v|^2\) is itself invariant under this rotation. Integration over the rotation proves the two marginal laws, without asserting independence of the replicas.

  For a plaquette \(U\) put \(c(U)=1-\tfrac12\operatorname{Tr}U=1-\cos\theta\), \(0\le\theta\le\pi\), and \(E_r=\{c(U)\le1/32\}\) for the chosen word. Since \(c\ge2\theta^2/\pi^2\), this requires \(\theta\le\pi/8\). Haar on \(SU(2)\), the unit three-sphere, has radial density \(2\sin^2\theta/\pi\). Thus its mass here is at most \(\pi^2/768<1/64\).

  **Ground-state marginal.** Work in the original link integral with Haar probability and weight \(\exp(-\beta W)\), \(W=\sum_p c(U_p)\). Changing an overall normalization drops out of expectations. With \(n\) spacetime sites there are \(4n\) links and \(6n\) unoriented plaquettes. For \(\beta\ge1\) restrict all link angles to at most \(1/\beta\). The individual Haar probability is at least \(8/(3\pi^3\beta^3)\ge1/(16\beta^3)\) using \(\sin t\ge2t/\pi\) up to \(\pi/2\). The bi-invariant angle distance gives each plaquette angle at most \(4/\beta\), hence cost at most \(8/\beta^2\). Therefore
  \[
  Z\ge(16\beta^3)^{-4n}e^{-48n/\beta},\qquad
  \mathbb E_\beta c(U_p)\le \mathbb E_\beta W/n
       \le -\log Z/(\beta n)
       \le \eta_\beta=\frac{4\log(16\beta^3)}{\beta}+\frac{48}{\beta^2}.
  \]
  The first expectation inequality uses translation invariance within each orientation and nonnegativity. The second is nonnegativity of the entropy relative to product Haar, or the secant inequality for \(\log Z\).

  At fixed spatial size let \(m\to\infty\). The normalized transfer powers converge in trace norm to the normalized top eigenspace projection by summability of a fixed power. The insertion bound passes to that mixture. There is a unit top vector with mean cost at most \(\eta_\beta\) for the chosen plaquette, even if the eigenspace is degenerate. Markov's inequality gives mass at most \(32\eta_\beta\) outside \(E_r\). Once \(\eta_\beta\le1/1024\), the two hypotheses hold for every box, tree, grouping and \(q\) above. Since \(\eta_\beta\to0\), the rejection holds eventually along **any** weak-coupling box sequence. No exchange of the time and continuum limits is needed.

  **Outcome.** \(187625B\le128S\) then implies \(3002\|A\|^2\operatorname{Tr}A^2\le S\), with \(S=(\operatorname{Tr}K^4)^2\). This closes the spanning-tree variant left untreated by the [distinct-vertex argument](gauge-projection-loss.md). For another proposed average, first check whether any spatial plaquette is forced Haar. If so, the same rejection applies provided the projection sum bound and the other hypotheses still hold.
