---
name: Flat Euclidean data with vacuous boundary integrals
does: Constructs a nonzero smooth Euclidean restriction passing a zero boundary test under totalized integration.
use_when: A specification gives a default zero for nonintegrable functions and lacks spatial regularity off a slice.
kind: counterexample
field: Axiomatic quantum field theory
status: proved
checked: Codex · Checked the sign switch, local dominance and nonintegrability by hand. Source Lean archive not replayed.
source: https://arxiv.org/abs/2612.40437 §IV Theorem IV.3 and Lemmas IV.4–6, pp. 8–11, §§III and V for the repair
found: 2026-12-26
---

## Statement

**PROVED.** For two spacetime points $(s_j,t_j)\in\mathbb R^3\times\mathbb R$ there is an $F(z_1,z_2,s_1,s_2)$ holomorphic in times for $\Im z_1<\Im z_2$ at each fixed spatial pair, with smooth nonzero restriction at $z_j=it_j$, $t_1<t_2$. For every fixed $\eta_1<\eta_2$ and nonzero product of smooth compactly supported spacetime tests, its product with $F(t+ir\eta,s)$ is **not** Lebesgue integrable for all sufficiently small $r>0$. Thus declaring such integrals zero gives zero boundary limits.

## Why it works

**CHECKED.** Take a dense sequence $(p_k,x_k)$ in $\mathbb R^3\times\mathbb R$ with distinct $p_k$ and nonzero $x_k$. Put $\epsilon_k=\min(|x_k|/2,1/(k+1))$,
\[
 A_k(w)=i\epsilon_k[(w-x_k)^{-1}+(w+x_k)^{-1}]-1,\quad
 F=\sum_k c_k\exp(A_k(z_2-z_1)/|s_1-p_k|^2),
\]
defining each term as zero at its center. On $w=i\tau$, $A_k$ is real and at most $-1/2$. Divide $2^{-k}$ by one plus the sum of sup norms of Euclidean derivatives up to order $k$ on the radius $k$ ball to get $c_k$. Flatness and normal convergence give smoothness. For fixed height lower bound $y>0$ the tail with $2\epsilon_k\le y$ has modulus at most $c_k$, giving holomorphy.

Near a test point with $s_1=p_k$ and $t_2-t_1=x_k$, take height $y=r(\eta_2-\eta_1)\le\epsilon_k/4$. In the strip $|\Re w-x_k|\le y$, $\Re A_k\ge1$. Only finitely many other terms can grow at this height. Shrink away from their centers. The remaining singularity dominates every inverse power, so absolute integration fails.

## Limits

This attacks a boundary implication alone. It supplies neither a Wightman theory nor a counterexample to the constructed hierarchy. Genuine distributional limits require additional hypotheses.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, useful for specification review.** Check for explicit slot linearity, or just vanishing on a zero label at the selected character. It defeats this loophole in the trace argument. **PROVED** in §§III,V for the indicated construction with the source's reconstruction and trace inputs. Nonempty positive spectrum still allows accumulation at zero.
