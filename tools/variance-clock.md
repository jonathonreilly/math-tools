---
name: Exact conditional variance on a dyadic tree
does: A bounded density splits into a small residual and a martingale with deterministic conditional variances and shrinking support.
use_when: Randomness must be revealed adaptively without randomizing the second-moment budget.
kind: multiscale
field: Random Schrödinger operators
status: proved
checked: Moment repair, variance splitting, support scale and uniform scalar extension by Codex (hand check)
source: https://hexagonmath.org/2612.05808v2 §2, Lemma 2, pp. 3–5
found: 2026-12-22
---

## Statement

PROVED. Let $\mu$ have bounded support and bounded Lebesgue density on the line, mean zero and variance one. For each $0<p<1$ write $\mu=(1-p)\rho+p\tau$ with both components satisfying these four conditions. One can draw $X\sim\rho$ from successive independent uniforms. If $\mathcal F_n$ reveals the first $n$ draws, $M_n=E[X\mid\mathcal F_n]$, then
$$\operatorname{Var}(X\mid\mathcal F_n)=4^{-n},\quad
E[(M_{n+1}-M_n)^2\mid\mathcal F_n]=3\cdot4^{-n}/4,$$
and both $|X-M_n|$ and $|M_{n+1}-M_n|$ are at most $C(n+1)^2 2^{-n}$. At each fixed depth there are only finitely many conditional laws. $C$ may depend on $p,\mu$.

CHECKED by hand in this survey, full-law variant. Let $Y$ have a density supported on a bounded interval of length at least two, variance $s^2\le B$, and positive mass and conditional variance at least $d|I|^2$ on every subinterval $I$ of positive length at most two, with $d>0$. No residual is needed. Use $M_n=E[Y\mid\mathcal F_n]$ and replace $4^{-n}$ by
$$V_0=s^2,\qquad V_n=\frac{ds^2}{2(1+B)}4^{1-n}\quad(n\ge1).$$
Increment second moments are $V_n-V_{n+1}$. From $n=1$ onward the two absolute bounds become $2\sqrt{V_n/d}$. For $Y\ge0$ with $Ee^{\lambda Y}\le K$ at $\lambda>0$, the first increment satisfies $Ee^{\lambda|M_1-M_0|}\le K^2$.

## Why it works

CHECKED. In a containing interval prune cells of mass below $\alpha|I|/(j+1)^2$ from fine to coarse dyadic depth $j$, then pass to the decreasing limit $\nu$. Loss is $O(\alpha)$ for a fixed interval. Put $v=(1,x,x^2)^t$, $G=\int vv^t d\nu$. Weight $\nu$ by $1-p+b^tv$, $b=(1-p)G^{-1}\int v\,d(\mu-\nu)$. The Gram matrix stays invertible by absolute continuity. For small $\alpha$ the weight lies between $(1-p)/2$ and one. Normalize the retained and complementary pieces.

Mix the two normalized child restrictions with variable probability $t$. Variance is concave in $t$. Express the current weight as a mixture of the endpoints of the superlevel interval for the target variance. An endpoint still above target must be a pure child. Descend there until the diameter forces termination. The density on each enclosing cell is bounded by $K=O((j+2)^2/|I|)$, so at most half the mass lies within $1/(4K)$ of its mean. This gives variance at least $1/(32K^2)$. Together with variance at most $|I|^2$ this gives the claimed diameter. Nested supports shrink to a point, and integrating any continuous test against the chosen laws gives a bounded martingale. Total variance gives the increment formula.

CHECKED variant. Divide the interval into as many equal parts as its integer length rounded down. All parts have length in $[1,2]$ and variance at least $d>V_1$. Inside each part run the endpoint procedure to $V_1$. Reveal part and endpoint together in one draw, then continue inside that state. At every later stage a state carried by $I$ is a restriction or a mixture of its two child restrictions, so total variance gives $V_n\ge d|I|^2/4$. Jensen bounds the first jump.

## Limits

The small component has no such schedule in the statement. An adaptive failed trial does not erase its revealed variables. Tensorizing requires conditional independence or a replacement for it. I did not replay the Anderson formalization or its multiscale budgets.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED by hand for the conditional SU(2) radial law. With tilt $a-1\ge0$ and scalar quaternion coordinate $x$ in the staple frame, $Y=a(1-x)$ has density proportional to $\sqrt{y(2-y/a)}e^{-(1-1/a)y}$ on $[0,2a]$. Each short interval's central half has density at least $e^{-2}/4$ of the interval maximum, giving $d=e^{-2}/384$. The exponential moment at $1/4$ is uniformly bounded by splitting at $a=2$. ARGUED. Keeping only a fixed good component on every independent link fails exponentially in their number. The variant avoids that loss. It still leaves the unnormalized exterior integral uncontrolled. Test a seam estimate on nearly cancelling staples before inferring a gap.
- Anderson delocalization (2026-12-22) — PROVED use as reported. The matching of means and variances permits a separate preliminary sweep of the residual sites.
