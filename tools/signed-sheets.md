---
name: Simultaneous sign counts on distance sheets
does: Use one algebraic multiplicity budget for all electrostatic sign choices.
use_when: Signs multiply odd inverse powers of positive square roots.
kind: counting
field: Electrostatic equilibria
status: proved
checked: CHECKED the correspondence, span restriction and alternating-square exception
source: https://hexagonmath.org/2612.05834v1 §1 pp. 3–4, Prop. 1.2 and Thm 1.3
found: 2026-12-22
---

## Statement

PROVED using a CITED complex zero count (reference 7, Zenodo record 25502395, not independently verified). Let $N\ge2$ distinct sites $a_i\in\mathbb R^d$ have affine span of dimension $r$, with magnitudes $m_i>0$. For signs $\epsilon$ modulo simultaneous reversal put $w_i(x)=\epsilon_i m_i/\|x-a_i\|^3$. Count $n_\epsilon$ distinct real nonsite solutions of $\sum_i w_i(x)(x-a_i)=0$ with $\sum_i w_i(x)\ne0$. Let $e$ count sign classes with $\sum_i\epsilon_i m_i=0$. Then
$$\sum_\epsilon n_\epsilon\le 2^{N-1}(1-N)+\sum_{k=1}^r 2^{N-k}3^k {N-1\choose k}-e.$$

## Why it works

Nonzero total weight makes $x$ an affine combination of sites. Use coordinates on that span and adjoin $r_i^2=(x-a_i)\cdot(x-a_i)\ne0$ with complex bilinear dot product. For real $x$, choosing $r_i=\epsilon_i\|x-a_i\|$ trades signs for sheets, modulo global reversal. Distinct sign classes stay distinct even at coincident equilibria. The imported bound is on isolated complex zeros counted with multiplicities, with isolation guaranteed on the specified locus.

## Limits

CHECKED alternating signs at four corners of a square. Equal distances on the whole normal axis make both sums vanish, so unrestricted finite counting fails. I did not rederive the imported complex bound. This is a total budget, weak for any one sign pattern.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No evident transfer from finitely many distance sheets to Wilson integrals. Natural application is Maxwell’s conjecture on point-charge equilibria, where isolating one sign class still costs too much.
