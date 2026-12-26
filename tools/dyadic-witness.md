---
name: Counting the entire singular tail by positive witnesses at dyadic cuts
does: Bound the squared Hilbert–Schmidt mass outside one singular direction using independent operator-norm tests with a summable trace cost.
use_when: A single low-rank approximation in operator norm misses multiplicities and no shorter-time heat trace is available.
kind: decay-and-gaps
field: Spectral theory and operator approximation
status: conditional
checked: Codex derived the variational formula and infinite sum by hand. Lean checked finite rational telescoping, scalar bounds, purity and budget implications.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026/The-trace-cone-classifies-Razak-Jacelon-stabilizations-September-25-2026.pdf §6.3, positive lower-rank test under averaging, inspiration only. The dyadic theorem and application are derived here, see coverage.md and work/Checks.lean
found: 2026-12-22
---

## Statement

**CHECKED — hand derivation from the idea of [positive witnesses](rank-witness.md).** This is a separate result. No priority claim. Let \(Y\) be a Hilbert–Schmidt operator between separable Hilbert spaces with \(\|Y\|_{\rm HS}^2\le1\). Write \(x_i=\sigma_i(Y)^2\) in decreasing order including multiplicities and padding by zeros. For \(t>0\) set
\[
 r(t)=\inf_{X,B}\operatorname{Tr}B,\qquad
 \operatorname{rank}X\le1,\quad 0\le B\le I,\quad
 (Y-X)^*(I-B)(Y-X)\le t I .
\]
Here \(X\) maps between the same spaces and \(B\) acts on the output. The witnesses may change at every cut. Put \(t_j=2^{-j}\) for \(j\ge1\) and \(W=\sum_{j\ge1}t_jr(t_j)\). Then
\[
 r(t)=\sum_{i\ge2:x_i>t}(1-t/x_i),\qquad
 \frac43 W\ \le\ \sum_{i\ge2} x_i\ \le\ \frac32 W .
\]
Both constants are sharp. Any feasible choices give an upper certificate by replacing \(r(t_j)\) by their traces. In particular \(B\) can be a probability mixture of projections at mean rank cost. An arbitrary trace-class effect also admits that description by integrating its spectral cuts against uniform measure on \([0,1]\).

## Why it works

**CHECKED.** Write \(Z=Y-X\). Each squared singular value \(z_i>t\) with left vector \(v_i\) forces \(\langle v_i,Bv_i\rangle\ge1-t/z_i\), by testing the matching right vector. The diagonal choice in these left vectors with exactly those weights and zero elsewhere attains that cost. For every rank-one subtraction, \(z_i\ge x_{i+1}\). Indeed the first \(i+1\) right singular directions of \(Y\) meet \(\ker X\) in at least \(i\) dimensions. Apply the min–max principle there, with the zero case automatic. Removing the first singular term attains all those bounds together. Equivalently for fixed \(B\), the test permits one exceptional direction exactly when the second singular value of \((I-B)^{1/2}Y\) is at most \(\sqrt t\). For the reverse implication take \(X=Y\) times projection onto a top right singular vector.

For one \(0<x\le1\), let \(s\) be the largest tested dyadic number at most \(x\). Thus \(s\le x\le 2s\), including at \(x=1\). Its contribution is
\[
 c=\sum_{k\ge0} s2^{-k}(1-s2^{-k}/x)
   =2s-\frac{4s^2}{3x}.
\]
Indeed \(6sx-4s^2\) drops by \(3s(x-s)\) on halving \(s\) and tends to zero. The two differences \(3xc-2x^2=2(x-s)(2s-x)\) and \(9x^2-12xc=(3x-4s)^2\) are nonnegative. Sum over the tail by nonnegativity. A two-term spectrum with \(x_2=1/4\) attains the upper constant. Taking \(x_2=1/3\) attains the lower constant. Use \(x_1=1-x_2\) in both examples.

**CHECKED — finite termination.** Suppose the full \(Y\) has squared Hilbert–Schmidt norm one. For an orthogonal compression \(C=P Y Q\) of rank at most \(n\ge1\), write \(d=1-\|C\|_{\rm HS}^2\). With feasible tests for \(C\) only up to \(J\), let
\[
 w=\sum_{j=1}^J 2^{-j}\operatorname{Tr} B_j+(n-1)2^{-J}.
\]
Then \(1-\|Y\|_{\rm op}^2\le d+3w/2\). Indeed \(\|C\|_{\rm op}\le\|Y\|_{\rm op}\), and every further optimal test costs at most \(n-1\). One can also use any rigorously larger \(d,w\). An arbitrary approximate kernel need not be a compression.

## Limits

At one cut \(t\), the squared spectrum \((1/2,1/(2N),\ldots,1/(2N))\) with \(N\) equal small entries passes with zero trace cost for \(N\ge1/(2t)\), despite tail mass \(1/2\). Independent upper bounds have to sum. On a finite compression the required \(J\) may grow like \(\log_2 n\). Existence of witnesses defined by the unknown singular basis is no improvement in a proof. Useful witnesses must come from other data.

**CHECKED** kernel scope in [Checks.lean](../work/openai/b21/Checks.lean). Over the rationals, witness_cost gives the scalar inequality, telescope and remainder_bound certify the partial numerator sum and bound, dyadic_atom and dyadic_list give the factors after clearing denominators, purity treats finite spectra, and one_axis and four_axes certify the remaining scalar implications assuming a logarithmic upper bound. Functional analysis, limits, logarithms and estimates of the actual witnesses are outside those checks.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), worth testing, uniform estimate open.** For \(Y=T^{D/2}/\sqrt{\operatorname{Tr}T^D}\) on each of the four spatial boxes, \(6002d+9003w\le2\) suffices. Reject proposed budgets on a single cut if a lower bound for its cost already exhausts the allowance. A necessary lower test can be obtained by restricting \(Y\) to a small space of explicit physical trial vectors. See the worked coverage calculation.
- **ARGUED — low-rank approximation of integral operators (2026-12-22), untested.** Rank-one removal can be replaced by rank \(k\) by intersecting with a codimension-\(k\) kernel. Use a scale-dependent dictionary for the remaining directions. Failure to control the discarded Hilbert–Schmidt mass is decisive.
