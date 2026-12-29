---
name: Cancelling nonsummable diagonal errors across a Cauchy block
does: Control the positive trace of a block operator with two individually nonsummable weights.
use_when: First-order diagonal corrections on opposite sides of a contraction have opposite signs.
kind: bound
field: Spectral theory
status: proved
checked: CHECKED by Codex entrywise and by diagonalizing the off-diagonal perturbation. Numerical continuum certificates not replayed.
source: https://hexagonmath.org/2612.07503v1 — Three-angle appendix, cancellation subsection and capacity theorem · [TeX 09](../work/09.txt) lines 426, 463, 473
found: 2026-12-27
---

## Statement

PROVED in the paper's Hermite case. CHECKED in the following form. On \(\ell^2(\mathbb N_0)\) let \(J_{jj}=1/(j+1)\), \(U\) a contraction with \(U_{jt}=p_j\bar r_t/[2(t-j+1/2)]\) and \(\alpha=Jp,\beta=Jr\in\ell^2\) coordinatewise. For real \(c\) and trace-class \(R,S\) set \(A=I+cJ+R,D=I-cJ+S\). Then \(E=AUD-U\) is trace class. For any orthogonal projection \(P\), on \(\mathrm{ran}(P)\oplus\ell^2\),
\[
 H=-\tfrac12\begin{pmatrix}I&PAUD\\(PAUD)^*&I\end{pmatrix},\qquad
 \mathrm{Tr}(H_+)\le\tfrac12\|E\|_1 .
\]
Every orthogonal compression has the same upper bound.

## Why it works

CHECKED. Since \(J_j-J_t=(t-j)J_jJ_t\),
\([J,U]=(\alpha\beta^*-JUJ)/2\).
Thus \(E=c[J,U]-c^2JUJ+RUD+(I+cJ)US\). The sandwich is trace class by two Hilbert–Schmidt factors. The reference with \(U\) alone is nonpositive. The perturbation has eigenvalues in pairs \(\pm s_j(PE)/2\). Take the supremum over finite-rank positive contractions, including those on a compressed space.

## Limits

No separate trace estimates on the first-order terms. For \(U=I\) outside the Cauchy hypothesis, equal positive first-order signs give nonsummable positive trace. Degeneracies in a block sum must still be paid.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, open. For a boundary transfer block keep the two opposite normalization errors together and look for a divided-difference identity before summing over spins. Test the resulting Hilbert–Schmidt sum with representation multiplicities. A reciprocal spin weight with quadratic multiplicity already fails. This does not produce the nonabelian gain by itself.
