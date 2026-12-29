---
name: Union packing from localized random signs
does: Turn a lower random-sign moment into a uniform bound on the weight carried by any union of localization sets.
use_when: Overlapping peaks have controlled tails and a lower synthesis estimate below exponent two.
kind: bound
field: Hardy space interpolation
status: proved
checked: Codex checked the Hölder exponents and the obstruction at two
source: https://hexagonmath.org/pdf/2612.08010v1 Lemma 3.1 and §§3–5, pp. 3–7
found: 2026-12-26
---

## Statement

PROVED. On a measure space \((X,m)\) take complex measurable \(v_i\), \(a_i>0\), measurable \(R_i\), \(1<q<2\). Put \(u_i=|v_i|^q\). Assume \(u_i\le M,\ \int u_i\le A_0a_i,\ \int_{X\setminus R_i}u_i\le\delta a_i\), \(A_0>0\), and for every finite \(J\) and independent uniform signs
\[
\mathbb E\left\|\sum_{i\in J}\epsilon_i v_i\right\|_q^q\ge c\sum_{i\in J}a_i,\quad c>0 .
\]
If \(\eta=(cA_0^{-q/2})^{1/(1-q/2)}>\delta\), then
\[
 \sum_{i\in J}a_i\le \frac{M}{\eta-\delta}\ m\!\left(\bigcup_{i\in J} R_i\right).
\]

## Why it works

CHECKED. Pointwise Jensen and the sign second moment bound the expectation by \((\sum u_i^{2/q})^{q/2}\le(\max u_i)^{1-q/2}(\sum u_i)^{q/2}\). Integrate by Hölder. The maximum must carry at least \(\eta\sum a_i\). Outside the union use the sum of the tails. Inside use the cap only once.

PROVED application. For simple interpolation on the polydisc in \(H^p,\ p>2\), take the conjugate \(q\), \(a_i=\prod_j(1-|z_{ij}|^2)\), \(v_i=a_i\prod_j(1-\bar z_{ij}\zeta_j)^{-1}\). Dual interpolation supplies the sign lower bound. Enlarging each boundary arc to radius \(L(1-|z_{ij}|)\) gives relative tail \(O_{q,d}((1+L)^{1-q})\). Use the strong maximal function on unions, then integrate superlevel sets.

## Limits

CHECKED failure at \(q=2\). Repeat the constant one on a probability space with all weights one and full sets. The sign bound holds exactly for any number of repetitions. The desired packing fails. I did not verify the external Hardy space inputs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Open as a multiplicity test. Try packing low-energy gauge-invariant modes by showing a sign lower bound for a subquadratic moment. A family with a common envelope and only Hilbert orthogonality fails immediately. Any useful packing must bound the entire excited trace uniformly.
