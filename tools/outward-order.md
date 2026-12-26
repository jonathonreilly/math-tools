---
name: Retaining ordered pairs across random stages
does: Convert favorable endpoint tests at growing scales into a simultaneous polynomial lower bound for preserving a signed gap.
use_when: Success can increase a separation buffer by a fixed fraction and a failed stage can retreat at small cost.
kind: multiscale
field: Random walks in random environments
status: proved
checked: CHECKED by Codex for the conditional stage count, final partial stage and localization. Clipping and the Gaussian subsequence argument were not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Directional-transience-implies-ballisticity-September-23-2026/paper.pdf §§2.3, 5, 6 final proposition, equation (33)
found: 2026-12-22
---

## Statement

PROVED. In dimension $d\ge2$, let nearest-neighbor transition rows be iid over sites with every step probability at least $\kappa>0$. Assume the first coordinate tends to $+\infty$ almost surely under the averaged law. At fixed environment let $K_H(x)$ be the subprobability of the position at the first hit of height $x_1+H$ before height $x_1-1$. For $x_1=y_1$, let $p_H$ be the mass under $K_H(x)\otimes K_H(y)$ of $(u,v)$ with $v_2-u_2\ge y_2-x_2$. There are $A,c>0$ and $Z(x,y)\ge0$ with
$$-\log p_H\le A\log(1+H)+Z(x,y)\quad(H=1,2,\ldots),\qquad
\sup_{x,y:x_1=y_1}E e^{cZ(x,y)}<\infty.$$
Every fixed cap of $Z$ can be approximated in probability uniformly over pairs by bounded functions of upper rows within a fixed radius of the two starts.

## Why it works

PROVED inputs in §§3–5. At a buffer $R$ above the initial gap, run a stage of planned height $h(R)\ge c'R$. A common narrow tube gives mass at every intermediate height and a one-sided spread for one walker gives endpoint growth. For an arbitrary starting pair law, average the fraction of good starting pairs before thresholding it. This supplies conditional chance at least $s>0$ of retaining a fixed mass and growing $R$ to $(1+a)R$, with $s,a$ independent of small fractional retreat $\ell$. Test each intermediate height separately. At first failure extend the last passing law by two straight steps, costing $\kappa^2$, retaining $(1-\ell)R$. Restore a fixed floor by a bounded script. New layers are fresh.

CHECKED. With $S_j$ successes, $W=\sup_j(sj/2-S_j)_+$ has exponential tails by the supermartingale with exponent $\theta(sj/2-S_j)$ for small positive $\theta$. Choose $\ell$ so $(s/2)\log(1+a)+(1-s/2)\log(1-\ell)>0$. Then $\log R\ge c_1j-C(W+1)$ and $R\le C(1+H)$ at completed stages. Multiply retained masses, including just the test for the last offset. Doubling the resulting log-height coefficient leaves only bounded heights in the positive remainder supremum on $W\le M$. At fixed height the strip exit has a geometric block tail, and $p_H\ge\kappa^{2H}$ permits taking logs after truncation.

## Limits

The two walks are conditionally independent in the same field. There is no simultaneous pathwise order assertion. Uniformly positive endpoint mass and a success probability independent of how small a retreat is prescribed are costly hypotheses.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen for proving a gap. This preserves separated mass from below. Even an analogue for two Wilson transfer paths would first require a translation coordinate and positive stopping kernels. A lower bound for surviving tails can obstruct decay.
