---
name: Analytic pole recovery outside a polar set
does: Extracts a leading exponential and its residue holomorphically from pointwise spectral isolation without a uniform gap to the next pole.
use_when: Analytic data have a different unknown isolation margin at every real parameter.
kind: rigidity
field: Complex analysis and statistical mechanics
status: proved
checked: Codex checked determinant cancellation, the nonzero denominator induction and the residue product. Cartan’s theorem is cited.
source: https://doi.org/10.5281/zenodo.25646303 §10, pp. 13–14, Lemma 10.1
found: 2026-12-27
---

## Statement

**PROVED** (analytic step). Let \(F_j\), \(j\ge1\), be holomorphic on a plane domain containing a real interval \(I\), with \(j^{-1}\log |F_j|\) locally uniformly bounded above. At each \(u\in I\) suppose
\[
F_j(u)=A(u)\lambda(u)^j+O_u((\lambda(u)e^{-\eta(u)})^j),
\quad A(u)>0,\quad\lambda(u)>0,\quad\eta(u)>0.
\]
Then \(A,\lambda\) extend holomorphically locally about each point of \(I\) except a relatively closed set of logarithmic capacity zero.

## Why it works

**CHECKED** With \(\Delta_j=F_jF_{j+2}-F_{j+1}^2\) the leading square cancels. At a real point the upper exponential rate of \(\Delta_j\) is strictly below \(2\log\lambda\). **CITED** Cartan's upper-envelope theorem makes each tail supremum of \(j^{-1}\log|\Delta_j|\) equal to its upper semicontinuous regularization off a polar set. Take their countable union. At any remaining point \(u\), some tail on a complex disk has \(|\Delta_j|\le r^{2j}\) with \(0<r<b<\lambda(u)\).

**CHECKED** Start sufficiently late at \(J\). On a smaller disk \(|F_J|>b^J\) and \(|q_J|>b+\epsilon\), \(q_j=F_{j+1}/F_j\). Since \(q_{j+1}-q_j=\Delta_j/(F_jF_{j+1})\), each step costs at most \(b^{-1}(r/b)^{2j}\). Make the tail sum less than \(\epsilon\). This proves the lower bounds inductively and gives a nonzero analytic limit \(q\). The normally convergent product \(F_J q^{-J}\prod_{j\ge J}(q_j/q)\) recovers the residue by telescoping. Remove the union of all successful neighborhoods from \(I\).

## Limits

**CHECKED** \(F_j=e^{-ju}+e^{-j}\) on \(u>0\) has a pointwise isolated leading term even at \(1\) when weights combine. Its rate has a corner there. Isolation alone cannot remove the exceptional set. I did not verify the Ising scaling inputs used to construct the holomorphic data.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no entrance seen. A pole can disappear by vanishing residue or collide with another sector. Check first for a cutoff-independent complex coupling neighborhood and pointwise isolation. Neither follows from reflection positivity.
