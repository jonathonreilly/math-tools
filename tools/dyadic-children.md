---
name: Three-child sampling of dyadic quadratic profiles
does: Drop one lift per projective cell while retaining the whole capped valuation profile.
use_when: A parity interpolation formula is available and the final lift involves two binary tangent directions.
kind: counting
field: Nonarchimedean interpolation
status: proved
checked: Codex checked the lifting congruences and tangent argument. The sharp lower-bound witnesses were not all verified.
source: https://hexagonmath.org/2612.05781v1 §1 projective grid and §6 Three children out of four
found: 2026-12-22
---

## Statement

PROVED. For $X=(x,t)$ put $m(X)=(x^2,t^2,xt)^t$ (superscript denotes transpose). Let $Q(X,Y)=m(X)^t C m(Y)$ for an arbitrary integral $3\times3$ matrix. Read $c_H(Q)=\min(H,v_2(Q))$ with $c_H(0)=H$, integer $H\ge4$. In each slot a primitive vector has an odd entry. Modulo $2^j$ divide by a unit to use $(1,t)$ or $(x,1)$ with $x$ even in the second chart.

Above each ordered pair of projective classes modulo $2^{H-2}$ there are four lifts modulo $2^{H-1}$. Query any three, one representative per lift. Agreement of two forms at these $27\cdot4^{H-3}$ points implies agreement at **all** integral inputs, including even content.

## Why it works

The three parity representatives in one slot give values $a,b,a+b+c$ for a quadratic with coefficients $a,b,c$. Hence agreement of grid parities in both slots gives $Q'-Q=2R$ integrally. For any cap $h\ge2$, complete projective sampling modulo $2^{h-1}$ suffices because lifting representatives changes the two values by the same amount modulo $2^h$. Lower costs are unchanged and at costs $h-1,h$ the residue is determined exactly. Apply this first at $h=H-1$.

Put $m_0=2^{H-2}$. Inside a parent the active lifts $2m_0\mid Q$ are empty or the solutions of one affine binary equation by Taylor expansion. At inactive lifts agreement is known. At active lifts it means $4m_0\mid2R$. If all four are active the alternating mixed difference is divisible by $2m_0^2$, enough to fill in the missing one. If two are active let $w$ denote their binary displacement. At one active point $P$, both $P,P+2w$ are roots modulo four. The already known cap-three agreement forces $2R$ to vanish modulo eight at both. Subtraction makes $D_wR(P)$ even, so the two active differences agree modulo $4m_0$. At least one was sampled. Apply full-grid lifting and factor common powers of two from each slot.

## Limits

Agreement of forms is preserved, not individual readings. The two-active-child case needs $H\ge4$. The paper proves optimality of 108 at cap four, without claiming optimality of this count at all higher caps. I checked sufficiency only.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A real-valued box estimate has no known tangent congruence of this kind.
- ARGUED — the fixed-probe minimum at higher precision is the immediate open optimization problem.
