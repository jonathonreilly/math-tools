---
name: Integral block shears from modular projection factorizations
does: Realizes a trace minus rank discrepancy as an exact logarithmic determinant of an integral group-ring matrix.
use_when: A rational projection factors through fewer columns after reduction modulo two.
kind: algebraic
field: Operator algebras
status: proved
checked: Codex · Checked the corner inverse, divisibility, Schur complement and unnormalized trace formula.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-the-Group-Ring-Determinant-Conjecture-September-23-2026/paper.pdf §§3–5, lifting, trace criterion and determinant
found: 2026-12-27
---

## Statement

PROVED · Let $G$ be discrete, $P=P^*=P^2\in M_m(\mathbb Q[G])$, $m,r\ge1$, and $D$ positive odd with $DP$ integral. If $\bar P=uv$ over $\mathbb F_2[G]$ with sizes $m\times r,r\times m$, then for every $q=2^k>1$ with $q\equiv1\bmod D$ there exists $A\in M_{r+m}(\mathbb Z[G])$ invertible over $\mathbb Q[G]$ with
\[
 \log\det_{\mathcal N(G)}A=(r-\tau(P))\log q .
\]
Here the left regular action is used and $\log\det A=\tfrac12\tau(\log(A^*A))$ with unnormalized matrix trace of the identity coefficients.

## Why it works

Reduce $P$ to $e$ modulo $q$, lift $u,v$ arbitrarily there to $u_0,v_0$, and put $W=e-eu_0v_0e$. Every coefficient is even, so $W^k=0$. The inverse of $e-W$ **in the corner** is $Q=e+W+\cdots+W^{k-1}$, understood as $e$ when $k=1$. Lift $Qeu_0,v_0e$ integrally to $U,V$. Use
\[
 A=\begin{pmatrix}qI_r&V\\ U&(UV-P-q(I_m-P))/q\end{pmatrix}.
\]
CHECKED · $qI+(1-q)P$ is integral and agrees with $UV$ modulo $q$. Eliminating the off-diagonal blocks leaves $J=-P/q-(I-P)$ with inverse $-qP-(I-P)$. Interpolate the lower and upper shears with entries $xU/q,xV/q$. Along this path $M$, cyclicity gives $(\tau\log(M^*M))'=2\Re\tau(M'M^{-1})=0$, since each term is strictly triangular or conjugate to one. The logarithm series after fixed rescaling differentiates uniformly by compactness and invertibility. The diagonal positive square is $q^2I_r$ and $q^{-2}P+I-P$, giving the formula.

## Limits

The probability-normalized log integral has the extra factor $2/(r+m)$. Only $\tau(P)>r$ gives a determinant below one. Without orthogonality the positive square calculation breaks. No determinant approximation or uniform inverse norm follows. The binary input is separate, see lamp-separation.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A shear can remove an exactly represented Gaussian determinant factor. The Wilson integral lacks the required determinant representation and a bound on the interacting remainder.
