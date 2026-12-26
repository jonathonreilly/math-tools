---
name: Relative transfer through annihilators
does: Turn a singular limiting positivity check into a uniform lower bound with error proportional to the exact energy.
use_when: Fixed local modes deform by a common change of coordinates and many spectators remain.
kind: comparison
field: Mathematical physics
status: proved
checked: Hand check by Codex of the factorization, error and multiplicity bound. No replay of the positivity tables.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Fock-space-inequality-and-the-Laughlin-spectral-gap-September-24-2026/A-Fock-space-inequality-and-the-Laughlin-spectral-gap-September-24-2026.pdf §§3–6, especially the transfer lemma in §5, and Appendix A.3
found: 2026-12-22
---

## Statement

**PROVED** in §5 for fermionic contractions. **CHECKED** here in operator notation. Work on fixed finite Hilbert spaces. Stack maps \(A_b:V\to W\) into \(A\). Suppose
\[
 A^\dagger A\le C h_*,\qquad A^\dagger(M_*\otimes I)A\ge0,\qquad
 D_q h_* D_q\le h_q .
\]
Here \(h_*,h_q\ge0\), \(D_q>0\) acts on the input, \(E_q>0\) on the output, \(M_q,M_*\) are Hermitian on the row indices. Set \(A_q=(I\otimes E_q^{-1})A D_q\). Then
\[
 A_q^\dagger(M_q\otimes I)A_q\ \ge\
 -C\|M_q\otimes E_q^{-2}-M_*\otimes I\|\, h_q .
\]
If \(E_q\to I,\ M_q\to M_*\) in norm this is \( -o(1)h_q\), also after tensoring by any identity. The limiting test only needs positivity on the actual image. For a coefficient map \(W_0\), testing \(W_0 C_0 W_0^\dagger\ge0\) is equivalent to \(G C_0 G\ge0\) for \(G=W_0^\dagger W_0\).

## Why it works

**CHECKED.** Subtract the limiting form on \(A D_q v\), then bound the difference by the displayed norm times \(\|A D_q v\|^2\). The Gram test uses \({\rm ran}\,G={\rm ran}\,W_0^\dagger\). No inverse on that range enters.

**PROVED** construction. Let \(B(v)\) be adjoint to exterior multiplication and \(c_j=B(e_j)\). In modes 0 through 24 take \(A_b=c_kc_j B(v_p^*)\), \(h_*=\sum_{p=0}^{23}B(v_p^*)^\dagger B(v_p^*)\). Use the maximum number of triples per \(p\) for \(C\). With \((Q)_x\) falling factorial, multiply each occupied mode by \(d_x=\sqrt{(Q)_x/Q^x}\), \(Q\ge24\), giving a diagonal \(D\). On pairs \(i+j=p+1\) the exact coefficients are the limiting ones times \(r_p d_i d_j\), \(r_p=\sqrt{(2Q)^p/(2Q-2)_p}\). Thus \(B_p=r_pD^{-1}B(v_p^*)D\). The four removals have the scalar \(r_p/(d_jd_k)\) outside the conjugation, absorbed into \(M_Q\). Since \(r_p\ge1\) and \(D\le I\), \(Dh_*D\le\sum B_p^\dagger B_p\) over the retained pairs. Averaging each pair over rotations with the spin dimension as prefactor gives the full energy. For orthonormal coefficient rows before wedging, Bessel charges each triple once, even when the wedged images coincide.

## Limits

**CHECKED.** With \(p+j+k=s,\ j<k\) nonnegative there are \(\sum_{n=1}^s\lceil n/2\rceil=\lfloor(s+1)^2/4\rfloor\) triples. Summing from 1 to 23 charges 1222 times the allowance. [Lean arithmetic](../work/openai/b19/TraceBudget.lean) checks the recurrence total and
\[
1-0.93527408868499-61/4096-1222(3/10^6)=0.04616733319001>1/25 .
\]
The allowance and the other numerical inputs come from the manuscript. The matrix comparisons in the appendix remain unchecked. A small additive error on the kernel or a mode set growing without norm control defeats the transfer.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Try this before summing local errors in a comparison of blocked transfer forms \(I-T/\lambda_0\). Check whether the proposed reference rows, after one common coordinate map, annihilate the exact top vector. A single nonzero residual kills a relative bound of this type. Even success requires a uniform averaging cost and a nonabelian gap input. Operator norm alone misses trace multiplicities.
- **ARGUED · Fractional quantum Hall gaps (2026-12-22), untested.** For higher Laughlin exponents first test simultaneous diagonal conjugacy for all forbidden pair channels.
