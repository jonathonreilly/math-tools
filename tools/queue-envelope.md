---
name: Queue quantiles as least area majorants
does: Solves a continuum family of integral inequalities and discretizes it with a one-mesh error.
use_when: A positive weight must satisfy every forward interval constraint and its cumulative tail is the cost.
kind: bound
field: Optimal stopping and renewal theory
status: proved
checked: CHECKED by Codex by hand for the renewal identity, equality interval, comparison and mesh correction. Source formalization not replayed.
source: https://doi.org/10.5281/zenodo.25644247 §§1.2, 3, 5 pp. 2, 4–5, Lemmas 19, 21 and 22
found: 2026-12-28
---

## Statement

**PROVED.** Fix $0<p<1$, $0<\sigma<1$. Among nonnegative nonincreasing $Q$ on $[p,1]$ satisfying
$$\int_x^z(Q(x)-Q(u))\,du\ge\sigma z-x\quad(p\le x<z\le1),$$
the pointwise least is $T_\sigma(x)=\min\{t\ge0:\Pr(W>t)\le x\}$, where $W$ is the sum of $N$ independent uniforms on $(0,\sigma)$ and $\Pr(N=k)=(1-\sigma)\sigma^k$ for $k\ge0$, independently. Set $T_0=0$.

For $p=K_1<\dots<K_{n+1}=1$ of mesh $\delta$ and $a>0$, minimize $as+\sum_{\ell=1}^n w_\ell$ over $s\in[0,1],w\ge0$ with
$$sK_j+\sum_{i\le\ell<j}(K_j-K_\ell)w_\ell\ge K_j-K_i\qquad(i<j).$$
The value lies between $M-a\delta/p$ and $M$ where $M=\inf_{0\le\sigma<1}[a(1-\sigma)+T_\sigma(p)]$.

## Why it works

**CHECKED.** The tail $y(t)$ equals one for $t<0$ and by the geometric restart satisfies $y(t)=\int_{t-\sigma}^t y(v)dv$ for $t\ge0$. For $x<\sigma$, $t=T_\sigma(x)$, the area on the left for $T_\sigma$ equals $\int_0^t(z-y(v))_+dv$. Keep the signed integral over the final interval of length $\sigma$. Equality holds at $z=y(t-\sigma)$ and $z-x\ge p(1-\sigma)$. For $x\ge\sigma$, $T_\sigma(x)=0$.

At each equality interval $T_\sigma-Q$ is bounded above by its own interval average. Subtract $\epsilon(2-x)$ to make this a strict inequality with uniform slack $\epsilon p(1-\sigma)/2$, excluding a positive supremum. Let $\epsilon$ decrease to zero. Discretize by $s=1-\sigma$, $w_i=T_\sigma(K_i)-T_\sigma(K_{i+1})$ and use right sums. Conversely use $Q(x)=\sum_{K_i\ge x}w_i$. Round $x$ up, interpolate the upper endpoint by linearity and absorb $\delta$ by decreasing $1-s$ by $\delta/p$. If nonpositive, $as$ alone suffices.

## Limits

**CHECKED.** The cutoff $p>0$ controls both errors. This argument uses the linear right side and monotonicity.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** Only try if the comparison of scales actually gives a family of forward interval inequalities. A cost for each lattice step with no telescoping tail would fail.
