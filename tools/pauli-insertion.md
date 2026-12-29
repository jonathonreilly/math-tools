---
name: Two simultaneous Pauli insertions detect a determinant defect
does: Upgrade a trace bound on a two-dimensional product to a quadratic budget for all three traceless directions.
use_when: A product of two-by-two matrices can be cut at two locations and one wants a phase-sensitive rank test.
kind: bound
field: Quantum information
status: proved
checked: CHECKED the polarized determinant identity and the nuclear-norm step by hand. No global posterior certificate or LOCC constant replayed.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-posteriors/bell-posteriors.pdf §3.1–3.3 pp. 3–5, §8.1 p. 20
found: 2026-12-28
---

## Statement

PROVED (algebraic form). Let $A,B$ be complex $2\times2$ matrices and $\sigma_i$ the three standard Pauli matrices. Write $c=\operatorname{tr}(AB)$, $u_i=\operatorname{tr}(\sigma_iAB)$, $v_j=\operatorname{tr}(A\sigma_j B)$ and $Z_{ij}=\operatorname{tr}(\sigma_i A\sigma_j B)$. With plain transposes, $\chi=c^2-u^Tu=4\det(AB)=c^2-v^Tv$,
\[
ZZ^T=uu^T+\chi I,\qquad \|Z\|_F^2\ge |c|^2+2|\chi|.
\]
More generally if $Z=LUR^T$ with $\|L^TL\|_{\rm op},\|R^TR\|_{\rm op}\le1$ and square factors, the same lower bound holds for $\|U\|_F^2$.

## Why it works

CHECKED. For any matrix $Y$, $\sum_j\operatorname{tr}(\sigma_jY)^2=\operatorname{tr}(Y)^2-4\det Y$ by the Pauli basis. For every real unit $a$, $I\pm a\cdot\sigma$ has rank one. Insert it before $A$, giving $(v\pm Z^Ta)^T(v\pm Z^Ta)=(c\pm u^Ta)^2$. Average the signs and polarize. The eigenvalues of $ZZ^T$ are $c^2,\chi,\chi$ with multiplicities, also for isotropic $u$. Cycle the square factors to $U(R^TR)U^T(L^TL)$. The sum of absolute eigenvalues is bounded by nuclear norm, then by the product of Frobenius norms of the two factors containing $U$.

## Limits

CHECKED. The determinant identity uses complex bilinear squares. Replacing transpose by adjoint changes it. Increments inherit the rank argument only when a single factor varies in a fixed frame.

## Tried on

- Yang–Mills (2026-12-28). CHECKED · On a single SU(2) product the determinant is one, so the unnormalized lower bound includes a constant eight even for widely separated cuts. It cannot directly prove decay. ARGUED · Try a connected subtraction before averaging. Test the same formula on diagonal U(1) matrices, where the determinant term is identical. A necessary extra input is control of the noncommuting part.
- Single-copy Bell crossing (2026-12-28) · PROVED ingredient in the posterior estimate. The sharp local optimum is open.
