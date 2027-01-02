---
name: Moment matching for a functional trapped between two cones
does: Prove an absolute-risk lower bound even when smoothing removes the exact subgradient cube.
use_when: The nonlinear remainder on a perturbation cube is comparable to the one-norm up to an additive tolerance.
kind: bound
field: Statistical decision theory
status: proved
checked: CHECKED by Codex by reconstructing the weighted polynomial argument, likelihood expansion and constants.
source: https://arxiv.org/pdf/2612.36049v1 Proposition 2.1 and Lemma 3.2, pp. 7–8 and 11–12, Appendix A, pp. 21–22
found: 2026-12-26
---

## Statement

PROVED. Observe $n\ge1$ iid samples. Suppose the model contains $P_z=P_0+\sum_{i=1}^m z_i k_i$ for all $z\in[-1,1]^m$, $m\ge1$, finite signed zero-mass $k_i$. Assume $V(P_z)$ Borel with oscillation at most $M$, and for affine $\ell$, $\gamma>0,C\ge1,\eta\ge0$,
$$\gamma\|z\|_1-\eta\le V(P_z)-\ell(z)\le C\gamma\|z\|_1+\eta.$$
Let $K\ge1$ be an integer at least $5\log(n\vee m)$ with
$$n\sup_{i,z:z_i=0}\int(dk_i/dP_z)^2\,dP_z\le K e^{-3}$$
(infinite if not absolutely continuous). The minimax expected absolute error is at least $\gamma m/(80CK)-\eta-M n^{-4}$.

## Why it works

CHECKED. Put $a=1/(20CK)$. Compare the symmetric two-point law at $\pm a$ with the mass at zero. On polynomials of degree at most $K$ bounded by $|x|+a$ on $[-1,1]$, their integral difference is at most $6Ka^2$. Indeed evenize $q$, write $q(x)-q(0)=xu(x)$, bound $|u|\le3$ outside $[-a,a]$ and use Bernstein's derivative inequality and $u(0)=0$ inside to get $\sup_{[-a,a]}|u|\le2Ka\|u\|_\infty$. Hahn–Banach and Riesz applied after division by $|x|+a$ give a signed measure representing the difference with weighted variation at most $6Ka^2$. Add its negative part to the first law and positive part to the second, normalizing by the same factor $\le1+3Ka$. Moments now match through $K$, and the first absolute moment of law one minus $C$ times that of law zero is at least $a/2$.

Take product priors. The affine part cancels. Change one coordinate at a time. Relative to its zero-coordinate law, the likelihood inner product at $x,y$ is $(1+xy\chi_i^2)^n$. Matched moments remove degrees through $K$. The total variation per replacement is at most $(\sum_{j>K}(Ke^{-3})^j/j!)^{1/2}\le e^{-K}$. Clip estimators to the range on this family and use the difference of prior means minus $M$ times total variation, divided by two.

## Limits

PROVED. For regularized transport with uniform target on $2m$ sites, zero diagonal cost and off-diagonal cost at least $g>0$, potentials with oscillation $\le g/2$ leave only $\epsilon(2m-1)e^{-g/(2\epsilon)}$ of log-sum error in the dual. ARGUED. Both cone bounds matter. The lower cone alone allows a large cost under the comparison prior. I did not check every minimax rate.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. A lower bound on estimating pressure over perturbed laws gives no upper bound for the specified Wilson law.
