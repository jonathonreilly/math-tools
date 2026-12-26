---
name: Read a Runge–Kutta tableau off a feature fit
does: Turn a frozen least-squares time step into an explicit tableau and test consistency before solving the differential equation.
use_when: A fitted trajectory has a linear readout, fixed derivative samples and a repeated normalized window.
kind: computation-to-proof
field: Numerical analysis
status: proved
checked: Codex derived the pseudoinverse conditions and a rank-deficient counterexample by hand.
source: https://arxiv.org/pdf/2612.41224v1, pp. 6–8, (18)–(25), and §4.3 on p. 11
found: 2026-12-26
---

## Statement

PROVED algebraic equivalence. For an autonomous \(y'=F(y)\), a step of length \(h>0\) uses \(x\in[0,1]\), fixed differentiable features \(f_k\), and ansatz \(y_0+\sum_k(f_k(x)-f_k(0))c_k\). At nodes \(x_i\), let \(D_{ik}=f'_k(x_i),\ B_{ik}=f_k(x_i)-f_k(0),\ e_k=f_k(1)-f_k(0)\). Assume the alternating fit has reached a fixed point with the minimum Euclidean norm least-squares update \(c=hD^+F(Y)\), applied componentwise. Then
\[
A=BD^+,\quad b^T=e^TD^+,\quad
Y={\bf1}y_0+hAF(Y),\quad y_1=y_0+hb^TF(Y).
\]
The first two autonomous order tests are \(b^T{\bf1}=1,\ b^TA{\bf1}=1/2\).

## Why it works

Substitute the fitted coefficients. CHECKED Taylor expansion on the branch through \(y_0\) gives coefficients \(b^T{\bf1}\) of \(hF\) and \(b^TA{\bf1}\) of \(h^2 DF\,F\). For defects \(\delta_0,\delta_1\) relative to one and one half, the modified vector field starts with \((1+\delta_0)F+h(\delta_1-\delta_0-\delta_0^2/2)DF\,F\). The paper linearizes this in the defects and tests the response numerically.

If the shifted span contains \(x,x^2\), full column rank of \(D\) suffices for both tests. More generally it suffices that \(B,e^T\) annihilate \(\ker D\). Then \(A{\bf1}=(x_i)\) and \(b^T(2x_i)_i=1\).

## Limits

CHECKED a failure of an unrestricted span claim. Use one midpoint node and features \(x,x^2,x^3\). Then \(D=(1,1,3/4)\), \(e=(1,1,1)\), so \(b^T{\bf1}=44/41\). Conversely \(x+(x-1/2)^2-1/4=x^2\) alone is consistent at that node. Direct nonlinear residual minimization need not give the alternating fixed point. I did not reproduce the circuit or shower runs.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, untested for numerical renormalization flows. Apply the constant-vector-field test before interpreting an apparent plateau. It cannot justify replacing the actual Wilson trajectory or certify a mass gap.
