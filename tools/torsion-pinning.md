---
name: Three-torsion test for rotation pinning
does: Determine whether a cubic rotation fixes the basis weights of a state from its sector multiplicities.
use_when: A degenerate Abelian ground space has known diagonal modular phases but an unknown state within it.
kind: rigidity
field: Topological order
status: proved
checked: CHECKED by Codex via character orthogonality, the large-rank inequality and both rank-nine patterns at full three-torsion. Lean checks the small-rank arithmetic.
source: https://arxiv.org/abs/2612.39805 pp. 3–4 equations 4–8, Supplement S1–S2
found: 2026-12-26
---

## Statement

PROVED. Let \(A\) be a finite abelian group of order \(r\ge2\), with phases \(\theta_0=1,\ \theta_{x+y}=\theta_x\theta_y B(x,y)\) where \(B\) is a nondegenerate bicharacter and \(B(y,y)=\theta_y^2\). Suppose a unitary \(U^3=I\) on the basis indexed by \(A\) has diagonal \(U_{aa}=\zeta\theta_a^{-3}/\sqrt r\), \(|\zeta|=1\). For multiplicities \(n_i\) of the three cube roots,
\[
 \tfrac12\sum_{i<j}(n_i-n_j)^2=|A[3]|,\qquad A[3]=\ker(3:A\to A).
\]
At a simple eigenvalue \(\lambda\), squared basis amplitudes are \((1+2\operatorname{Re}(\bar\lambda U_{aa}))/3\). A simple sector occurs for ranks 2–6, never for 7, 8 or \(r\ge10\). At rank 9 the equation allows \(4,3,2\) for torsion size 3 and either \(4,4,1\) or \(5,2,2\) for size 9.

## Why it works

CHECKED. Compute \(|\mathrm{tr}\,U|^2\) twice. In the double sum substitute \(a=b+y\). The sum over \(b\) kills all but \(3y=0\). There \(\theta_y^9=\theta_y^6=1\) from the quadratic and diagonal relations. For ordered multiplicities with adjacent gaps \(d,e\), the left side is \(d^2+de+e^2\). Use \(3n_{\min}+2d+e=r\) with gaps measured from the minimum and the allowed powers of three dividing \(r\) to get the small cases. If one multiplicity equals one, the left side is at least \((r-3)^2/4>r\) above nine. The weights are the diagonal of \((I+\bar\lambda U+\lambda U^2)/3\).

## Limits

Testing an actual microscopic rotation requires verifying the diagonal phases. Rank one is within the given subspace. CITED cylinder entropy asymptotics and finite-size diagonalizations were not checked. Equality of boundary terms is needed to subtract cuts at one size.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Failed as a route from symmetry to a Wilson gap. Replicating an excited invariant multiplet leaves vacuum pinning untouched while the excited trace grows. No modular ground-space hypothesis is known here.
