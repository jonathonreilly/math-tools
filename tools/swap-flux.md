---
name: Optimizing a divergence bound for a swap defect
does: Choose the best amplitude of a centered angular correction by a weighted median and test every such choice by a dual witness.
use_when: An integral ratio has a positive denominator and a known zero-mean mode in a small number of conditional coordinates.
kind: decay-and-gaps
field: Transfer operators and geometric analysis
status: conditional
checked: Codex derived the optimization and spherical example by hand. Lean checked the cleared integer thresholds and mode expansions.
source: [A uniform area gap for incompressible surfaces in hyperbolic three-manifolds](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.12/uniform-area-gap.pdf) · §2 equations (6)–(9) for the divergence strategy only. The swap and median calculation is a separate deduction in work/wilson.md.
found: 2026-12-29
---

## Statement

CHECKED local deduction inspired by the paper. For a continuous positive real kernel $K$ on compact probability spaces put $A=K(x,y)K(x',y')$, $B=K(x,y')K(x',y)$ on four independent coordinates, $G=(A-B)^2/2$, $m=(A^2+B^2)/2$. Then $\int G/\int m=1-\mathrm{Tr}[(K^*K)^2]/(\mathrm{Tr}K^*K)^2$. Average both densities over the same measure-preserving involution if desired, denoting the results by bars. Use a product decomposition into outside variables $z$ and inside variables $\xi$, and a bounded real $s(\xi)$ with $\int s=0$, $\int |s|>0$. Take all functions measurable. For a fixed real $a$ let $F=\bar G-a\bar m$. For every bounded measurable $W(z)\ge0$,
$$\frac{\int G}{\int m}\le a+\frac{\int[F-Ws]_+}{\int m}.$$
For each $z$ a minimizing $W$ is the lower weighted median of $F/s$ under $|s|\,d\xi$, clipped below at zero. Ignore $s=0$ in the median. Equivalently the minimum conditional numerator is
$$\sup_{0\le h\le1,\ \int hs\,d\xi\le0}\int hF\,d\xi.$$

## Why it works

CHECKED. Integrate the square to obtain the trace identity. The signed mean of $F-Ws$ is independent of $W$. Since $2[r]_+=r+|r|$, minimize the conditional weighted absolute error, adding the fixed contribution on $s=0$. The median is measurable by rational threshold tests and bounded by $2\|F\|_\infty/\int|s|$ since a median has at least half the mass on either side. Any admissible $h$ lower bounds the optimum by $[F-Ws]_+\ge h(F-Ws)$. At a minimizer take $h=1$ on the positive residual and zero on the negative one. On the zero set interpolate between choosing $s<0$ and $s>0$. The two one-sided slopes of the convex cost allow $\int hs=0$ for a positive minimizer and $\int hs\le0$ at zero. This attains the dual. In particular $[\int F\,d\xi]_+$ is a quick lower test.

CHECKED extension. The minimization also works with a measurable probability kernel $d\mu_z(\xi)$ and a measurable shape $s_z$ centered under that kernel. Allow measurable $W\ge0$ with integrable $W|s_z|$. Take zero when the shape vanishes almost everywhere. Otherwise the median choice satisfies $W\int|s_z|\,d\mu_z\le2\int|F|\,d\mu_z$ by the upper half of the weighted distribution. The proof of the dual inequality is unchanged.

For four independent round $S^{n-1}$ coordinates, $n\ge2$, let $u,u',v,v'$ be their first components and $Q=(u-u')(v-v')$. Use $s=C(Q^2-4/n^2)$ with constant $C>0$. Write $(u-u')^2$ as $2/n$, $u^2+u'^2-2/n$ and $-2uu'$ summed together. Their eigenvalues under $-\Delta$ are $0,2n,2(n-1)$ respectively. Pair each with its partner term in the $v$ variables. For every product except the constant divide by the sum of its eigenvalues, and sum to form $\Psi$. Thus $-Ws=\mathrm{div}_\xi(CW\nabla_\xi\Psi)$ without differentiating the fitted amplitude.

## Limits

This optimizes one selected shape. Even the optimal cost can be positive when the desired integral inequality holds. A proof for a family still needs a uniform upper bound for the cost over the outside variables. The source does not assert any transfer estimate.

## Tried on

- Yang–Mills (2026-12-29) · CHECKED in [the finite test](../work/2026-12-26/b39/wilson.md) with $K=\exp(uv/16)$, simultaneous sign reversal of $v,v'$, $n=4$, $C=1/496$ and $a=1/1984$. The choice $W=1$ works for one SU(2) trace. The U(1) counterpart and two independent SU(2) copies fail the target. In the actual Wilson family the [degree obstruction](flux-bandwidth.md) rules out a fixed gain from this unweighted polynomial at any fitted amplitude.
- Yang–Mills (2026-12-29) · ARGUED, open. Use $d\mu=\bar m\,d\mathrm{Haar}/\int m$, $F=\bar G/\bar m-a$ and $s_z=Q^2-\mathbb E_\mu[Q^2\mid z]$ on one loop per boundary in each rectangle. Reject this shape if a conditional dual witness has integrated cost above $1/1501-a$. No cutoff-uniform estimate.
