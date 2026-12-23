---
name: Removing low orders by a signed mixture
does: Subtract a controlled mixture of positive laws to cancel the first orders of a perturbation without bounding its individual Taylor coefficients.
use_when: A one-site change is a derivative of a positive family and low-degree measurements cannot see the higher-order terms.
kind: comparison
field: Approximation theory and probability
status: proved
checked: CHECKED by Codex by endpoint interpolation. I derived the quadratic cost separately from the source bound.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000020-unconditional-pke/tex/degree.tex#L16-L43 One planted solution, Markov lemma and its application
found: 2026-12-22
---

## Statement

**PROVED** in 000020 with cost \(24H^3/M\) for a planted density. **CHECKED** generalization and sharper constant. On a probability space let \(P_t=1+\sum_{d=1}^D t^d A_d\) be nonnegative, normalized densities for \(0\le t\le1\) with integrable coefficients and integers \(D,H\ge1\). Suppose a linear measurement \(L\) on their span kills every \(A_d\) for \(d>H\). Then \(P_*=1+A_1/M\), \(M>0\), has a signed replacement \(Q\) of mass one with
\[
 LQ=L1,\qquad \|P_*-Q\|_1\le 2H^2/M .
\]
The same replacement works for all such measurements at once. No positivity is asserted for \(Q\).

## Why it works

In the paper, the alternating binomial row of order \(2H\) annihilates powers below \(2H\). At \(j\ne H\) put \(t_j=((j-H)/(2H))^2\), \(h_j=(-1)^j\binom{2H}{j}\), \(w_j=-h_j/(h_Ht_j)\). Applying the row to \(t_j^{d-1}\) gives \(\sum w_j t_j^d=1_{d=1}\) for \(1\le d\le H\). Use \(P_{t_j}-1\) to remove constants. This turns one distinguished factor in a product into a derivative. The higher support terms must separately have zero projection onto the tested frequencies.

**CHECKED alternative.** Take nodes \(s_j=(1-\cos(j\pi/H))/2,\ 0\le j\le H\), cardinal Lagrange polynomials \(\ell_j\), and \(b_j=\ell'_j(0)\). These weights differentiate degrees through \(H\), including constants. For \(j>0\) their signs are \((-1)^{j-1}\) by the product formula, and \(b_0<0\). The polynomial \(-T_H(1-2t)\), where \(T_H(\cos u)=\cos Hu\), takes those signs at the nodes. Its slope at zero is \(2H^2\), so \(\sum|b_j|=2H^2\). Set \(Q=P_*-M^{-1}\sum b_jP_{s_j}\). Normalization gives both the mass claim and the norm bound. Applying \(L\) leaves a polynomial of degree at most \(H\), hence gives exact cancellation. The same extremal polynomial certifies optimal weight norm for exact differentiation on that interval.

## Limits

The sample points require positivity over the indicated interval. If only \([0,c]\) is available the derivative cost grows by \(1/c\). If the high orders merely have small projection one must bound their weighted leakage. A ratio of two polynomials is not covered. I did not recheck the source's circuit application.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, first test.** For a positive product interpolation over a family of seams, test whether low observables really annihilate terms with many insertions. Repeated local insertions can project onto the trivial representation. Compute the first neighboring pair before using a high-order cancellation. Even \(1/M\) per-site error alone is too large after restoring the pressure volume if \(M\) is only a surface count.
- **Boolean Fourier concentration · ARGUED.** A dual witness for approximate-degree lower bounds when the perturbation support forces high Fourier degree. It gives no such support theorem by itself.
