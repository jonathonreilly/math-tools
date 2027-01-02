---
name: An information bound from the Fisher length of a channel
does: Bound mutual information for every input law, including atomic mixtures, by the squared length of the output path.
use_when: A hidden parameter can cross multiple wells and its conditional law is unknown, while the output varies smoothly.
kind: bound
field: Information theory and statistical mechanics
status: conditional
checked: CHECKED by hand via a two-point entropy inequality and a sharp binary example. Lean checked polynomial identities and the abstract averaging implication. No Wilson decay is assumed.
source: https://hexagonmath.org/2612.09449v1 Lemmas 3 and 6 and https://hexagonmath.org/2612.09466v1 Thm 9 motivate the separator and segment questions. The derivation below is local, with algebra in work/FisherBudget.lean.
found: 2026-12-29
---

## Statement

CHECKED local lemma. Let $T$ have any law $\nu$ on a compact interval. Given $T=t$, let $X$ have a jointly measurable probability density $p_t$ relative to one sigma-finite measure $dx$. Suppose $u_t(x)=\sqrt{p_t(x)}$ is absolutely continuous in $t$ for almost every $x$, with measurable derivative and finite $L=2\int\|\partial_t u_t\|_{L^2(dx)}\,dt$. In nats,
$$
 I(T;X)\le\frac12\int(\max_t u_t(x)-\min_t u_t(x))^2\,dx
           \le\frac{L^2}{8}.
$$
When $p_t>0$ is smooth, $L=\int\sqrt{\mathbb E_t(\partial_t\log p_t)^2}\,dt$ is the Fisher length. Conditionally on a prefix $B$ satisfying these hypotheses almost surely, the cost is at most $\mathbb E_B L_B^2/8$. The constant $1/8$ cannot be decreased uniformly.

CHECKED localization. For a finite interval partition with cell probabilities $a_i$ and lengths $L_i$ computed on the separate cells, another upper bound is
$$
 -\sum_i a_i\log a_i+\tfrac18\sum_i a_i L_i^2 .
$$
Reveal the cell first, paying at most its discrete entropy, then apply the bound conditionally within that cell. This can remove an expensive path through a rare tail. A balanced split may already cost too much.

## Why it works

CHECKED. Write $\operatorname{Ent}_\nu h=\nu(h\log h)-\nu(h)\log\nu(h)$ with $0\log0=0$. For any $0\le m\le u\le M$,
$$
 \operatorname{Ent}_\nu(u^2)\le (M-m)^2/2 .
$$
Convexity of $s\log s$ lets us replace $u^2$ by its endpoints preserving the mean. Rescale the lower endpoint of $u$ to one, treating zero by a limit. Let the two values be $x,1$ with probabilities $p,q=1-p$. Point masses are trivial. For $p\ne q$ set $c=pq\log(q/p)/(q-p)$. The trapezoid upper bound for the average of $1/t$ from $p$ to $q$ gives $c\le1/2$. Put $A=px^2+q$ and
$$
 G(x)=c(x-1)^2-px^2\log(x^2)+A\log A.
$$
Both $G$ and $G'$ vanish at $1$ and $q/p$. Direct differentiation gives
$$
 G'''(x)=\frac{4pq(px^2-q)}{xA^2}.
$$
Thus $G''$ decreases and then increases. Rolle’s theorem gives two distinct zeros of $G''$ strictly between the two contacts. It is positive outside them, so the contacts are minima. There is only one critical point of $G$ between the minima and none outside them. Hence $G\ge0$. Pass to $p=q$ by continuity.

Integrate this scalar bound for $u_t(x)$ over $x$. The integrated entropy equals $I(T;X)$ by the joint-to-product density formula, equivalently by integrating the nonnegative relative entropy integrand $a\log(a/b)-a+b$ with $b=\nu p_t(x)$. The oscillation is bounded by $\int|\partial_tu_t|\,dt$. Apply the triangle inequality in $L^2(dx)$. The [Lean checks](../work/2026-12-27/b09/FisherBudget.lean) cover the cleared third-derivative algebra, second contact algebra and abstract averaging step. The calculus and measure arguments are by hand.

## Limits

The length charges the entire path, including input values of negligible probability. Different versions on gaps in the support can give different upper bounds. Conditioning must precede the estimate. Averaging the length before squaring can undercharge rare prefixes.

CHECKED sharp test. Take $p_t(\pm)=(1\pm t)/2$ for $-\epsilon\le t\le\epsilon<1$ and equal masses at the endpoints. The Fisher information is $1/(1-t^2)$, so $L=2\arcsin\epsilon$. Direct entropy gives $I=[(1+\epsilon)\log(1+\epsilon)+(1-\epsilon)\log(1-\epsilon)]/2$. Both $I$ and $L^2/8$ have leading term $\epsilon^2/2$ as $\epsilon\downarrow0$. This test includes a completely disconnected input law.

## Tried on

- Yang–Mills (2026-12-29) — CHECKED transfer, priority test. Apply to a single omitted angle in [patch-information](patch-information.md), even for the two-well mixture in [angle-response](angle-response.md). If the record costs zero, root mean square Fisher length at most $1/80$ pays the common allowance $1/51200$ for that patch. For multiple coordinates see [link-response](link-response.md). A binary event $A$ gives $L\ge2|P_b(A)-P_a(A)|$ by differentiating its probability, applying Cauchy–Schwarz to the centered score and using $\operatorname{Var}(1_A)\le1/4$. If this lower bound already exceeds the available length, that calibration fails. The physical estimates remain open.
