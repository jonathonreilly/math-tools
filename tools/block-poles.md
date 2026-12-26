---
name: Precision-dependent poles in simultaneous block elimination
does: Eliminate an arbitrary number of coupled blocks with a pole bound linear in precision and independent of the number of blocks.
use_when: The matrix splits modulo a prime and a global determinant would accumulate a pole from every block.
kind: algebraic
field: Integral linear algebra
status: proved
checked: Codex verified the matrix inverse expansion, the pole count and sharpness for one scalar block.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-pointwise-2-converse-for-elliptic-curves-with-rational-two-torsion-October-7-2026/paper.pdf §5.4, Laurent expansion and simultaneous Schur elimination
found: 2026-12-26
---

## Statement

**PROVED** Put \(\Lambda=\mathbb Z_2[[t]]\) and \(\mathcal O=\varprojlim_M(\mathbb Z/2^M)((t))\), the completed localization at \((2)\). Let \(A=\operatorname{diag}(A_j)\) be a finite block matrix of square power-series blocks such that \(\det A_j\bmod 2\) is nonzero of \(t\)-order \(d_j\le h\). For any power-series matrix \(E\) of matching size set \(B=A+2E\). Then \(B\) is invertible over \(\mathcal O\). Modulo \(2^M\), \(M\ge1\), its inverse and every conforming Schur complement \(P-QB^{-1}S\) with \(P,Q,S\) over \(\Lambda\) have no exponents below \(-Mh\).

## Why it works

**CHECKED** Write \(\det A_j=t^{d_j}v_j+2w_j\), with \(v_j\) a unit, and form \(C=\operatorname{diag}(\operatorname{adj} A_j/(t^{d_j}v_j))\). Then \(BC=I+2F\) with \(F=\operatorname{diag}(w_j/(t^{d_j}v_j)) + EC\), using scalar identities on the diagonal blocks. Both \(F,C\) have pole order at most \(h\). Hence
\[
 B^{-1}=C\sum_{k=0}^{M-1}(-2F)^k\bmod 2^M.
\]
The \(k\)-th summand has pole order at most \((k+1)h\), independent of the number of terms in each matrix entry. The inverses are compatible as \(M\) increases. For a binary group-ring matrix with augmentation \(A\), each sign evaluation differs from \(A\) by a multiple of two, so one bound works for all characters.

## Limits

**CHECKED** For \(h>0\), the scalar \(t^h-2\) already needs pole order \(Mh\), with coefficient \(2^{M-1}\) there. The estimate requires a uniform block bound. It gives no specialization at \(t=0\) of the completed Laurent ring.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use seen. A real resolvent version needs a norm bound on the coupling uniform in the number of blocks. Entrywise smallness fails for a constant matrix since its norm grows linearly with block count. For higher-rank Selmer interpolation test the orders of the residual block determinants first.
