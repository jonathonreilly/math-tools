---
name: Four-point spacing from a centered phase determinant
does: Force a cubic size jump among four exceptionally accurate integer phase hits.
use_when: A centered phase has two even correction terms with nonzero residual curvature.
kind: bound
field: Diophantine approximation
status: proved
checked: Codex checked column elimination, determinant stability, parity and spacing constants
source: https://hexagonmath.org/2612.08046v1 §4, An effective four-point gap from the centered phase
found: 2026-12-26
---

## Statement

**PROVED** (determinant part). Let \(10^{30}\le q_1<q_2<q_3<q_4\) be odd integers, \(p_i\in\mathbb Z,\ \xi\in\mathbb R,\ 0.30<\kappa<0.31\). Suppose
\[
 z_i=q_i(q_i\xi-p_i)/\kappa
 =1+R/q_i^2+S/q_i^4+e_i,\quad |e_i|<10^{17}/q_i^5,
\quad R=-26231/4224,\ S=81706963/450560 .
\]
Then \(q_4>2q_1^2q_2\), improved to \(q_4>3.9q_1^2q_2\) if all \(q_i\equiv1\bmod6\).

## Why it works

**CHECKED** For \(i<j,\ t=q_j/q_i\le3.5\), the integer \(p_jq_i-p_iq_j\) differs from \(\kappa(t-1/t)\) by less than \(32\kappa/q_i^2\), forcing it strictly between zero and one. Thus all ratios exceed 3.5. Write \(u=q^2,\ W=z^2/u,\ B=S-2R^2,\ H=(z-1-RW)/B\). Eliminating \(\xi\) from rows \((u,1,p^2,qp)\) gives absolute determinant \(\kappa^3B|\det(u,1,W,H)|\). The subtraction removes the \(u^{-1}\) term and \(104<B<105\).

With the stated errors \(|uW-1|,|u^2H-1|<10^{-10}\) by expansion. Replacing \(W,H\) by \(u^{-1},u^{-2}\) gives absolute determinant \(T\prod_{i<j}(1-u_i/u_j)>T/2,\ T=u_4/(u_1^2u_2)\). Each permutation term has size at most \(T\), so total change is below \(10^{-8}T\). The integer determinant is nonzero and smaller than \(3.12T\). Subtract columns to form \(q^2-1\) and \(p^2-qp\), divisible respectively by 8 and 2, or 24 and 2 in the special case. The two thresholds follow.

## Limits

Centering matters. For \(S=2R^2\) the last column loses its leading term. I did not reproduce the recurrence asymptotics or directed-rounding continued-fraction certificate. These are unnecessary once the expansion is given.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No integral phase hits evident.
- **ARGUED** The ternary equality \(A_\delta(3n)=A_\delta(n)\). The paper applies this with \(q=2\ell+1,\ell=3n\). Spacing alone permits isolated further solutions.
