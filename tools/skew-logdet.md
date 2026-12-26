---
name: Joint log-determinant convexity by skew coupling
does: Lower-bound the change of a log determinant by averaging two positive blocks under a symmetry fixing their coupling.
use_when: The same off-diagonal matrix enters a Schur complement and the diagonal blocks need simultaneous averaging.
kind: bound
field: Matrix analysis
status: proved
checked: Codex checked the skew contraction, Hessian and scalar sign reversal by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Classical-capacity-and-entropy-inequalities-for-generalized-amplitude-damping-September-24-2026/paper.pdf §§2.1–2.4 and A.2, the log-determinant comparison
found: 2026-12-22
---

## Statement

**PROVED.** For a fixed complex square matrix \(Z\), positive definite Hermitian matrices \(D,E\) of the same size give a jointly convex function
\[
 G_Z(D,E)=\log\det(D+ZE^{-1}Z^*)-\log\det D .
\]
Consequently \(G_Z(\mathbb E UDU^*,\mathbb E VEV^*)\le G_Z(D,E)\) for random unitary pairs satisfying \(UZV^*=Z\) almost surely. **CHECKED** the argument also works for a fixed rectangular \(Z\) with compatible square diagonal blocks. In singular vector coordinates average over matching diagonal signs to remove off-diagonal entries of both blocks.

## Why it works

**CHECKED.** Put \(P=\operatorname{diag}(D,E)\), \(S=\left(\begin{smallmatrix}0&Z\\-Z^*&0\end{smallmatrix}\right)\). Schur complementation gives \(G=\log\det(P+S)-\log\det P\) with positive real determinants. In a block-diagonal Hermitian direction \(H\), set \(L=P^{-1/2}HP^{-1/2}\), \(R=(I+P^{-1/2}SP^{-1/2})^{-1}\). The second derivative is
\(\|L\|_{HS}^2-\operatorname{tr}((RL)^2)\).
Skew-adjointness gives \(\|R\|\le1\) by expanding the squared vector norm before inversion. The trace is real and bounded in modulus by \(\|RL\|_{HS}^2\). Invariance then gives the stated Jensen direction.

**PROVED** use. For a factor with blocks \((A,B;C,0)\), use \(Z=\sqrt r A,\ D=I+rBB^*,\ E=I+rC^*C\) in the log determinant of its Gram matrix. The entropy deficit integrand contains \(-G_Z\), so diagonal averaging gives an upper bound on that deficit.

## Limits

**CHECKED.** Replacing the plus sign in the Schur complement by a minus sign changes the conclusion. With scalar \(E=Z=1,\ D=x>1\), the second derivative of \(\log(x-1)-\log x\) is negative. Varying \(Z\) during averaging is also outside the theorem. I did not audit the alternative Hessian argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed for ordinary symmetric gluing.** Its positive Hermitian two-block precision matrix produces the minus sign. Only revisit for a genuine skew coupling, with a separate bound for the non-Gaussian remainder.
- **ARGUED · Block norm compression (2026-12-22), open.** Test which other moment deficits have an integral representation with this sign and fixed coupling.
