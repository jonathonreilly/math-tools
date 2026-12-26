---
name: An invisible level in irreducible measurement triples
does: Construct identical directional characteristic functions with different generated algebras.
use_when: Restricted observables are claimed to identify all spectral sectors.
kind: counterexample
field: Quantum tomography
status: proved
checked: Codex checked the exponential series and generated matrix units.
source: https://arxiv.org/abs/2612.40167 Supplement §VII p. 15, Proposition S14
found: 2026-12-26
---

## Statement

PROVED. Let $X_2=x\sigma_x+y\sigma_y+z\sigma_z$ in state $I_2/2$. In dimension three take state $e_1e_1^*$ and
\[
X_3=\begin{pmatrix}0&x-iy&z\\ x+iy&0&0\\ z&0&0\end{pmatrix}.
\]
For all real $x,y,z$ both expectations of $e^{iX}$ equal $\cos\sqrt{x^2+y^2+z^2}$. The triples generate respectively $\mathfrak{su}(2)$ and $\mathfrak{su}(3)$ under the Hermitian bracket. The second pencil has an extra eigenvalue zero at every nonzero direction.

## Why it works

CHECKED. With $r^2=x^2+y^2+z^2$, $X_2^2=r^2I$ and $X_3^2e_1=r^2e_1$. Odd expectations vanish. In the second triple the real and imaginary 12 edges give a diagonal difference. Bracketing with the real 13 edge supplies its imaginary partner, then a second diagonal difference. The 12 and 13 edges produce both 23 directions. This spans eight traceless coordinates.

## Limits

The second measured span is not closed under commutation and its state is nonfaithful. Ordered words can distinguish the examples. In particular this is not a counterexample to reconstruction from all ordered correlations on a cyclic algebra.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED obstruction to using only directional scalar statistics for S3(b). Already the expectation of the ordered product of the first two generators is zero in the qubit and $i$ in the qutrit. ARGUED, the actual full-field question remains open. Test totality of the measured cyclic domain before transporting a gap.
