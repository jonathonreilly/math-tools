---
name: Adding one Gaussian direction by randomizing a threshold
does: Extend a simultaneous strip-avoidance inequality by one independent innovation through convexity in marginal probability.
use_when: One Gaussian variable is a linear combination in the controlled span plus independent noise and the bound allows unequal thresholds.
kind: comparison
field: Gaussian probability
status: proved
checked: CHECKED (Codex) by deriving the random threshold law and differentiating with the moving radial endpoint. The rank-four chamber argument is not independently certified.
source: https://github.com/enpchad/kunisky-gaussian-minima/blob/777b7dbf09ed69da8bfd48e1effa0cb90dae0441/Paper.pdf pp. 24–27, Prop. 7, §9.2
found: 2026-12-28
---

## Statement

PROVED. Let $X_i$ be jointly centered Gaussian, each of variance one, with thresholds $t_i\ge0$. Define
$$L(t)=E_{R\sim\chi_2}\left(1-\frac2\pi\sum_i\arcsin\min(1,t_i/R)\right)_+.$$
If $\Pr(\forall i,\ |X_i|>t_i)\ge L(t)$ holds for every list of $n$ variables of rank at most $r$ at all thresholds, it holds for any list of $n$ whose first $n-1$ variables span at most $r$ dimensions ($r\ge1$). The paper proves the input for rank four, hence the comparison for five variables.

## Why it works

CHECKED. For $n=1$ the bound is the Gaussian tail. Otherwise write $X_n=\rho Y+\sqrt{1-\rho^2}N$ with standardized $Y$ in the old span, $N$ independent standard normal. The conditional success probability is even and increasing in $|Y|$ by differentiating the two tails. Realize it as $\Pr(B<|Y|)$ with $B$ independent, allowing atoms at zero and infinity. Then $EH(B)=H(t_n)$ for $H(z)=\Pr(|N|\le z)$.

For at least two positive thresholds put $z=t_n$ and solve $\sum\arcsin(t_i/s)=\pi/2$ for $s>\max t_i$. In the radial integral the integrand vanishes at the lower endpoint. Substitute $y=\sqrt{R^2-z^2}$ after differentiating to get $dL/dH(z)=H(\sqrt{s^2-z^2})-1$. With $\alpha_i=\arcsin(t_i/s)$ one has $ss'=s^2/(\sqrt{s^2-z^2}\sum\tan\alpha_i)\ge z$ since the other tangents sum to at most $\cot\alpha_n$. Hence convexity and Jensen apply. Use limits for zero thresholds and the noiseless case.

## Limits

CHECKED. For a single positive threshold the bound is the one-dimensional tail. A common-threshold input alone is insufficient. This argument cannot add several independent directions without controlling the resulting higher rank. The comparison for all thresholds in arbitrary rank is stronger than an integrated second-moment statement.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no useful full-rank base case for a growing family of transfer rows.
- Kunisky’s Gaussian survival comparison (2026-12-28) — PROVED reduction removes an independent last direction. Full-rank lists of six reduce to rank five, outside the rank-four input.
