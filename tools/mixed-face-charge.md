---
name: Superquadratic sensitivity charged on mixed faces
does: Prove subadditivity of a weighted sensitivity moment at monotone gates.
use_when: The only deficit occurs where two increasing Boolean events hold and have different pivotal bits.
kind: bound
field: Boolean analysis
status: proved
checked: Codex by hand, checked the face multiplicities and scalar minimization
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000151-majority-superquadratic-formulas/tex/monotone.tex#L22-L76 (Subadditivity of a moment of sensitivity)
found: 2026-12-22
---

## Statement

PROVED. For increasing Boolean $f,g$ on the binary cube let $s_f$ count single flips changing the value. Take $1/2\le\delta\le1$, $q=2+\delta$, $0<\theta\le1$, $2\theta^2\ge q\delta^{\delta/(1+\delta)}$. Suppose positive weights satisfy $w(y)\ge\theta w(x)$ on every oriented edge. Then $\Psi(f)=\sum_x w(x)s_f(x)^q$ obeys $\Psi(f\wedge g),\Psi(f\vee g)\le\Psi(f)+\Psi(g)$.

## Why it works

CHECKED. For AND put $d=s_f^q+s_g^q-s_{f\wedge g}^q$. A deficit occurs only at type $(1,1)$. With sensitivities $A,B$, mean $M$, and private pivotal counts $a,b$, integrate the mixed second derivative of the power over the $a$ by $b$ rectangle above the common count. Concavity gives $-d\le ab\,q(q-1)M^\delta$. There are $ab$ faces with types $00,10,01,11$ below this top.

At a bottom with private counts $u,v$ there are $uv$ such faces. Give each $(u^q+v^q)/(uv)$ from the bottom, and $s_f^{q-1}/v,s_g^{q-1}/u$ from the two side vertices respectively, each times its own weight. Each bottom-to-side edge occurs $v$ or $u$ times, so these payments fit the budgets. Side sensitivities are at least $A,B$ by monotonicity. Dividing by $\theta^2w(\mathrm{top})$, Hölder and power means give at least $2M^{1+\delta}/r+2r^\delta$, $r^2=(u^2+v^2)/2$. Minimize at $r=M\delta^{-1/(1+\delta)}$ to cover the top by hypothesis. Complement inputs and outputs for OR.

## Limits

Uniform weights work at $\delta=1/2$ since $(5/4)^3<2$. The separate nonmonotone shrinkage analysis is not checked here.

## Tried on

- Yang–Mills (2026-12-22) — No direct Wilson use. Frustrated signs lack this increasing order and even adjacent weights can differ exponentially in the coupling.
- Formula complexity of majority (2026-12-22) — PROVED use for monotone formulas. ARGUED, open for sharpening the exponent by retaining the common-pivotal slack.
