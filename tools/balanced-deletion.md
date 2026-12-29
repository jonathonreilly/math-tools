---
name: Summable deletion errors by a moving determinant correction
does: Correct a balanced product estimate so its weighted deletion recursion has relative error of order inverse size squared.
use_when: Local ratios miss by inverse size, the balance Hessian has a known null direction and a scalar collision statistic is available.
kind: counting
field: Asymptotic enumeration
status: proved
checked: CHECKED (Codex) by the complementary minor normalization, cancellation and telescoping argument. The uniform stochastic estimates were not independently proved. Lean verified the leading cancellation as a polynomial identity.
source: https://github.com/gabrielareto/green97/blob/18cc95acd269873ef9c8845834b258024a594aeb/Green97_G2.pdf pp. 1, 3–6, 8, 13, Prop. 4 and eqs. (7)–(13)
found: 2026-12-28
---

## Statement

PROVED locally in a proof proposal. Take $m$ rows, $m$ columns, available cells carrying their two axes and $d\ge1$ extra distinct labels each, fixed $d$. Two different cells share at most one label. Let $r_e$ be the incidence vector. Suppose $p_e=e^{r_e^\top z}$, $s_i=e^{z_i}$ on extra labels and zero on axes, $u=\sum_e p_e r_e$, $u+s=\mathbf1$. Assume $\max p_e=O(1/m)$ and $M=\operatorname{diag}s+\sum_e p_e r_e r_e^\top$ has a uniform lower bound on the orthogonal complement of $g=(\mathbf1_{\rm row}-\mathbf1_{\rm col})/\sqrt{2m}$.

Set $\Gamma=\det(M+gg^\top)$, $S=\sum p_e^2$, $\lambda=d(d+1)/2$ and
$$F=\frac{m!}{m^m}e^{-dm-\sum z_i}\sqrt{2/\Gamma}\ e^{-\lambda S/2}.$$
Delete the labels of one cell and all incident cells, rebalancing the survivors. For large $m$ every child admits a balance and $\sum_e F_{\rm child}/(mF)=1+O(m^{-2})$.

## Why it works

PROVED calculation. Let $\langle f\rangle=\sum p_e f_e$ (mass $m$), $J=M-I$, $H=(M+gg^\top)^{-1}$, $C=J(H-gg^\top)J$, $Y=\operatorname{tr}(\operatorname{diag}(s)C)$, $B=\sum p_e^2r_e^\top u$. The leading log-weight update on surviving coordinates is $(I-H)r_e$ because each other deleted cell meets $e$ once. For the prefactor $T=m!m^{-m}e^{-dm-\sum z_i}$ the three means of $\Delta\log T-\log p_e,\Delta\log\Gamma,\Delta S$ are respectively
$$-\lambda S+Y/2,\quad Y-\lambda B,\quad B-2S$$
up to $O(m^{-1})$.

CHECKED. The restricted $g$ has squared norm $1-1/m$, so the complementary minor $\det H_{ee}$ needs division by $1-1/m$ when the child null direction is renormalized, before the remaining perturbation determinant. Combining the three means with coefficients $1,-1/2,-\lambda/2$ gives zero. The individual log errors are $O(m^{-1})$ by the paper, so exponentiation after dividing the mean by $m$ costs only $O(m^{-2})$. The product down to size $L$ then costs $1+O(1/L)$.

## Limits

ARGUED. This is local. For a count one still needs a terminal estimate and typical regular histories under both the child-weight law and the uniform solution law. The proposed global theorem assumes a full initial board with doubly stochastic witness comparable to $1/n$ and fixed slack below one on every extra label. No independent audit of that theorem or its endpoint.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED open as a cancellation test. On paired tori try subtracting the same local determinant and collision term before taking absolute values of scale increments. Reject if multiple shared labels destroy the three-term closure or a low Hessian mode makes the remainder grow. An abelian quadratic cancellation alone cannot give a gap.
- Rainbow perfect matchings (2026-12-28) — PROVED application proposed in §9 for proper colourings with fixed relative slack. Saturated colour classes invalidate that hypothesis.
