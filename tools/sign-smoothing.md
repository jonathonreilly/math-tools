---
name: Two-moment replacement after repeated sign measurements
does: Bound total variation between noisy measurements of normalized sums using only the first two moments and a norm bound.
use_when: A discontinuous test sees independent signs whose means encode a noisy vector.
kind: comparison
field: Probability
status: proved
checked: Codex checked the likelihood expansion and a stronger Frobenius error bound by hand
source: Note 000064 [Definition 8.3 and Lemmas 13.1–13.2, pp. 12, 28–29](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000064-key-agreement-from-planted-clique/key-agreement-from-planted-clique.pdf)
found: 2026-12-22
---

## Statement

**PROVED.** Let $I$ be finite, $d=|I|$, $R,M$ positive integers. Given $u\in\mathbb R^I$, write $C_M(u)$ for the law of $M$ independent signs per coordinate, all conditionally independent, with means $\operatorname{clip}_{[-1,1]}(u_i/\sqrt M)$. Mix over the input. Let $X_j$ be independent vectors, and likewise $Y_j$, with Euclidean norms $\le b$, $b\sqrt R\le\sqrt M/2$. For each $j$ assume $\mathbb EX_j=\mathbb EY_j$ and every entry of $D_j=\mathbb E(X_jX_j^t-Y_jY_j^t)$ has magnitude at most $\eta_j$. Then, for $S_X=R^{-1/2}\sum_{j=1}^R X_j$ and similarly $S_Y$,

$$d_{\rm TV}(C_M(S_X),C_M(S_Y))\le 4b^3/\sqrt R+(2d/R)\sum_j\eta_j.$$

Here TV is half the $\ell^1$ distance. **CHECKED.** One can replace $d\eta_j$ by $\|D_j\|_F$.

## Why it works

Condition on all but the replaced summand in a hybrid sum. Let $a$ be the background means on the repeated coordinates, so $|a_k|\le1/2$. A shift $e$ multiplies its law by $\prod_k(1+e_k(z_k-a_k)/(1-a_k^2))$. Distinct subsets are orthogonal. Repeating $X_j$ with scale $1/\sqrt{RM}$ gives $\|e\|\le b/\sqrt R$. Thus the squared norm of degree $h$ is at most $t^h/h!$ with $t=4b^2/(3R)$.

**CHECKED.** Degrees zero and one cancel after averaging. The map $U$ repeating each coordinate divided by $\sqrt M$ is an isometry. Degree two uses the off-diagonal entries of $UD_jU^t/R$, so its norm is at most $4\|D_j\|_F/(3R)$. For $t\le1$ the squared tail per side is bounded by $t^3\sum_{h\ge3}1/h!<t^3$. Average, use half the $L^2$ norm for TV, and sum over $j$. For $t>1$ the displayed cubic bound already exceeds one.

## Limits

More repetitions reduce each bias. They do not remove the added noise. Neither the latent law nor its density ratio is controlled. No replay of the source formalization.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open.** Compare distributions of bounded, weakly marked plaquette sums on opposite cuts after conditioning on a separator. First test the sum of the conditional Frobenius mismatches divided by $R$ and $b^3/\sqrt R$ on successive meshes. Drop this comparison if either grows. Even a perfect match needs a separate estimate for the variation hidden by the marks. Independent summands and a distinction from weak U(1) remain to be shown.
