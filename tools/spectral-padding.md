---
name: Padding a two-node conjugate-gradient example to a prescribed iteration
does: Embeds a one-step residual comparison at any fixed step using distant eigenvalues with common weights.
use_when: A method shares a residual polynomial across several right-hand sides and performance depends on the seed.
kind: counterexample
field: Numerical linear algebra
status: proved
checked: CHECKED by Codex — checked the null-vector asymptotics, two-node ordering and common normalization.
source: https://hexagonmath.org/2612.09618v1 §§2 and 4, residual polynomial and sharp supremum
found: 2026-12-28
---

## Statement

PROVED. Run exact conjugate gradients from zero on one seed of a positive diagonal matrix, applying its scalar step coefficients also to another target. For fixed $m\ge1$, start with nodes $1,L>1$ and positive total seed masses $w_1,w_L$ (squared entries). Append $m-1$ coordinates $M,2M,\ldots,(m-1)M$, $M>L$, with entry 1 in both columns. As $M\to\infty$ the step-$m$ residual polynomial tends at the two old nodes to
$$1-z(w_1+w_L)/(w_1+Lw_L)$$
and vanishes in the limit at every appended node. Strict comparisons of unnormalized residual energies survive for sufficiently large finite $M$.

## Why it works

Orthogonality gives $\sum_i w_i x_i^\ell p_m(x_i)=0$ for $\ell<m$, with $p_m(0)=1$. With $m+1$ distinct nodes the weighted values are proportional to $1/\prod_{j\ne i}(x_i-x_j)$ by interpolation. CHECKED. The denominator is order $M^{m-1}$ at old nodes and $M^m$ at new ones. Thus $p_m(L)/p_m(1)\to-w_1/w_L$ and new-to-first ratios are $O(1/M)$. Lagrange coefficients at zero converge to $L/(L-1),-1/(L-1)$ at old nodes and vanish as $O(M^{-2})$ elsewhere, fixing the scale.

## Limits

For the source example take integer $N>32$, $N-16$ unit nodes, and $L=1+(N-16)/4$. Start with all ones and place a single 4 at a unit node for seed $b$ or at $L$ for $c$. CHECKED. For high-node mass $H$ the own residual square before normalization is $NH(N-H)(L-1)^2/(N+H(L-1))^2$. The comparison for 16 versus 1 reduces to $15N(7N-128)>0$. Yet $c$ is the worse target for both seeds and the ratio of worst norms tends to 4. Choose $N$ first, then $M$. Equal norms cancel in the ratio. The finite census was not replayed. No floating-point or early-stopping claim.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Diagnostic only. A fixed number of Krylov steps on a chosen observable need not resolve the full spectrum. The constructed matrices are unconstrained diagonal examples, with no Wilson realization.
