---
name: Separating resonances in a stationary value
does: Extract a new linear pairing at each weight despite nonlinear terms of equal weight.
use_when: Two generating functions are coupled through diagonal contraction and only their critical value is observed.
kind: rigidity
field: Contact dynamics
status: proved
checked: CHECKED by Codex by differentiating the stationary value in two parameters
source: https://hexagonmath.org/2612.08355v1 · §3 stationary expression and §4 single-weight and balanced-flow lemmas
found: 2026-12-26
---

## Statement

PROVED. Give finitely many coordinates positive weights $w_i$, set $D=\mathrm{diag}(t^{w_i})$ and use formal Taylor series F,G with zero constant terms, gradients p,q at zero. In
$$V=\operatorname{stat}_{s,u}\{F(Du)+G(s)-s\cdot u\}$$
use $s=D\nabla F(Du)$ and $u=\nabla G(s)$. Write $F_b=p_b\cdot u_b+f_b(u_{<b})$ for its weight b part and likewise $G_b=q_b\cdot s_b+g_b(s_{<b})$. Then
$$[t^b]V=R_b+p_b\cdot q_b+f_b(q_{<b})+g_b(p_{<b}),$$
where $R_b$ is computed with both potentials truncated strictly below b. Missing blocks have dimension zero.

## Why it works

CHECKED. Substitution determines u recursively by weight. Multiply all terms of weight at least b by λ. Stationarity removes derivatives of s and u. At b the derivative is $2\lambda p_b\cdot q_b+f_b(q_{<b})+g_b(p_{<b})$. Integrate from 0 to 1. Moreover if the two potentials evolve by $F'=H(\nabla F,u)$, $G'=-H(s,\nabla G)$, with H of weight b separately in each argument, the derivative of V is $H(a,Du)-H(Da,u)=0$ for $a=\nabla F(Du)$. This allows adjustment of already identified resonances without corrupting the next comparison.

## Limits

Pairing recovery needs independently varying labels with lower blocks zero and previously matched lower jets. I did not check the return-time expansion or the passage to uniform global regularity.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A fluctuation integral involves more than its stationary value. Keeping that value alone would already lose the free-field determinant.
