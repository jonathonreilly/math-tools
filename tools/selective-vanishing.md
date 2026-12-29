---
name: Selective vanishing in a comparison of genera
does: Recover every marked fibre degree from a total genus inequality by imposing zeros only where the special degree increases.
use_when: Use two Hilbert polynomials with the same slope and a local lower bound which allows signed cancellation.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: Codex checked the selection, sign, factor two and stability with additive errors.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Blockwise-Alperin-Weight-Conjecture-September-23-2026/paper.pdf §7, reduction of sections, residue genus and vanishing conditions
found: 2026-12-28
---

## Statement

**PROVED** in the cover setting below. **CHECKED** in this abstract form. Take a projective integral regular curve \(Y\) and a finite disjoint union \(C\) of such curves, possibly over different fields. Use dimensions over their respective base fields. Let \(D_Y,D_C\) be ample of the same total degree, \(\nu=-2\chi(\mathcal O)\), and \(m>0\). There are finitely many matched labels with normalized reduced degrees \(b_i,q_i>0\). Assume
\[
 \nu(Y)/m=\sum(1-b_i),\qquad
 \nu(C)/m\ge\sum(1-q_i+\delta_i q_i),\qquad \delta_i\ge0.
\]
For \(I=\{i:q_i>b_i\}\) require effective divisors \(T_Y,T_C\) of degrees \(m\sum_I b_i,m\sum_I q_i\), defined on their own bases. Require for arbitrarily large \(j\)
\[
 h^0(Y,jD_Y-T_Y)\le h^0(C,jD_C-T_C).
\]
Then \(b_i=q_i,\ \delta_i=0\) for every \(i\), and \(\nu(Y)=\nu(C)\). In particular a full-dimensional reduction injection for the uncut systems in high degree is onto.

## Why it works

**CHECKED.** Riemann–Roch cancels the slopes and gives \((\nu(Y)-\nu(C))/m\ge2\sum(q_i-b_i)_+\). Moving the signed sum to the other side leaves \(\sum(|q_i-b_i|+\delta_i q_i)\le0\). More generally allow an upper error \(u\) on the generic formula, a lower error \(v\) on the special one and \(k\) extra dimensions on the right of the section inequality. The same sum is at most \(u+v+2k/m\). The two errors in genus are in normalized units.

**PROVED.** For a degree \(m\) cover of a marked genus-one curve the paper uses \(b_i=1/e_i\) from generic ramification, \(q_i=1/(r_i a_i)\) from inseparable and separable ramification on the residue curves and \(\delta_i=1_{p\mid a_i}\). Agreement of the two permutation actions on marks permits the cut. A section \(f\) in the integral norm ball satisfies the monic equation from \(\prod_g(X-gf)\) over deck transformations. The coefficient in slot \(k\) has poles bounded by \(kjD\). If the entire selected generic fibre is killed, all nonleading coefficients vanish at that mark and reduce to zero there. The equation becomes \(X^m=0\) in each residue field, exactly enough for vanishing on the reduced fibre.

## Limits

The norm lattice must retain dimension on the cut subspace. The paper obtains this over a spherically complete field with divisible value group and uses [inseparable rounding](inseparable-rounding.md) in the genus bound. I did not reconstruct the construction of that valued field. With just uncut systems take \(b=(1/2,1/3),q=(1/3,1/2)\) and zero penalties. All numerical totals agree while the labels disagree.

## Tried on

- **Yang–Mills (2026-12-28), open as an analogy only.** A cut would have to survive gluing with a saving for every selected sector. Test a projection onto one intermediate spin in two pairings. The recoupling mixes the selected subspace with its complement, so the required simultaneous selection is missing.
