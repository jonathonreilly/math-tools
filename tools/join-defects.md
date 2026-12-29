---
name: Boundary defects of repeated affine words
does: Replace the fixed point of a long affine composition by a sum over joins with exact scaling.
use_when: A bounded number of long periodic runs have short exceptional connectors.
kind: algebraic
field: Arithmetic dynamics
status: proved
checked: CHECKED by Codex by following one orbit relative to successive reference points
source: https://hexagonmath.org/2612.09579v1 pp. 1–5, (1)–(11) and Proposition 5
found: 2026-12-28
---

## Statement

**PROVED.** Write \(U_i=E_i\circ P_i^{n_i}\) for affine maps with nonzero slopes, with \(P_i(s_i)=s_i\). Put \(s_{r+1}=s_1\), \(Y_i=\prod_{h\le i}\operatorname{slope}(U_h)^{-1}\). If \(Y_r\ne1\), the fixed point of \(U_r\circ\cdots\circ U_1\) is
\[
 x=s_1+\frac{\sum_iY_i(E_i(s_i)-s_{i+1})}{Y_r-1}.
\]
For primitive binary words of length \(L\to\infty\) acting in order by \(x/2,(3x+1)/2\), allow a cyclic rotation into \(r\) such runs with nonempty bases and positive repetitions, \(r\) fixed and total base and connector lengths \(o(L)\). With \(p\) ones and reduced denominator \(d\), every subsequential limit of \(\log d/\log\max(2^L,3^p)\) is rational in \([1/r,1]\). Its denominator eventually divides both \(L,p\) along that subsequence.

## Why it works

**CHECKED.** For the successive orbit values \(x_i\), subtract \(s_{i+1}\) and multiply by \(Y_i\). The incoming term becomes \(Y_{i-1}(x_{i-1}-s_i)\), so the sum telescopes. **PROVED** in the application, retain positive relative length runs along a subsequence. Express limiting length and weight vectors in an integral basis of the subgroup they generate, with total vector \(g\) times the first generator. Lift back to actual exponents. Discrepancies have sublinear height. The denominator becomes \(\beta z_1^g-1\), the numerator a Laurent sum of at most \(r\) join terms. A common factor of degree \(j\) gives limit \(1-j/g\). Its root product raised to \(g\) equals \(\beta^{-j}\), giving divisibility by valuations. In each fixed transverse monomial group, distinct powers modulo \(g\) forbid a run of as many zero Fourier values as terms by Vandermonde.

## Limits

**CITED** moving gcd and Subspace Theorem inputs control the residual height. I did not verify them. General affine maps give only the identity.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. The scale maps of a Wilson action are nonlinear and are not exact repetitions about known fixed points.
- **ARGUED** Collatz conjecture (2026-12-28) — rules out arbitrarily long integer cycles of this restricted form since \(d=1\). Unbounded run complexity escapes.
