---
name: Compactness for colliding nodes in bridge energy
does: Passes signed quadrature rules to one limit for all Lipschitz multipliers despite unbounded individual weights.
use_when: Adjacent nodes can coalesce and opposite coefficients can diverge.
kind: bound
field: Statistical design
status: proved
checked: CHECKED by Codex — rederived the tail-sum coercivity estimate and the common test subsequence.
source: https://hexagonmath.org/2612.09633v1 §3, bridge energy compactness lemma
found: 2026-12-28
---

## Statement

PROVED. Fix $1\le d\le k$, $0<q<1$. Consider sequences of $0=p_0<p_1<\dots<p_k=q$ and real weights satisfying $\sum_i w_i p_i^j=1$ for $1\le j\le d$. Write $K(x,y)=\min(x,y)-xy$ and $E(p,w)=\sum_{i,j}w_i w_j K(p_i,p_j)$. If $E$ stays bounded, one subsequence admits a rule $(t,u)$ of the same type with
$$ E(t,u b(t))\le\liminf E(p,w b(p)) $$
along it for **every** Lipschitz $b$ on $[0,q]$, with pointwise multiplication.

## Why it works

CHECKED. For $a_i=p_i-p_{i-1}$ and $W_i=\sum_{j\ge i}w_j$, the energy is $\sum a_i W_i^2-(\sum a_i W_i)^2\ge(1-q)\sum a_iW_i^2$. Extract all nodes and $\sqrt{a_i}W_i$. In $\sum_i W_i(g(p_i)-g(p_{i-1}))$ every collapsing gap costs $O(\sqrt{a_i})$ for Lipschitz $g$ vanishing at zero. Collect surviving endpoint coefficients, retain $q$, pad with zero weights and test monomials. For lower semicontinuity expand positivity of the energy of the difference between the multiplied old and limiting rules. The cross term converges by taking $g(x)=b(x)K(x,t_j)$.

## Limits

Fixed node count and $q<1$ give the compactness used here. The signed mass itself can diverge. This does not prove convergence of the energies. I did not check the later optimization over grids.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Possible only for a fixed number of scale differences with a coercive bridge-type bound. Test the smallest ratio of the actual quadratic form to the weighted tail norm as the cutoff shrinks. No such control identified.
