---
name: Eliminating negative directions with free variables
does: Combines local inequalities on a tree into a positive quadratic bound using a dimension count.
use_when: Local semidefinite estimates leave a small number of negative squares and the original bound holds for all auxiliary variables.
kind: computation-to-proof
field: Computer-assisted analysis and linear algebra
status: proved
checked: CHECKED the finite-dimensional real case and a scalar example. No numerical or Lean replay.
source: https://github.com/tristanbuckmaster/navier-stokes/blob/bde3c3d81e8cf2a571cc29e90fab9d3b3231607e/paper/finite-time-blow-up-navier-stokes.pdf#page=63 · Alpöge and Buckmaster, (B.39)–(B.44), Lemma B.7 and Proposition B.8.
found: 2027-01-01
---

## Statement

**PROVED.** Write $v=(x,z)\in\mathbb R^n\oplus\mathbb R^d$. Suppose $Q(x)\ge N(x,z)$ for all $x,z$, with $N(0,z)\le0$. Decompose $N=\sum_i N_i$ over a finite rooted tree of quadratic forms. Give node $i$ an auxiliary form $V_i$, a positive weight $p_{ik}$ for each pivot $k\in U_i$ and a matrix $Y_i$ with $n+d$ rows. Require
$$ N_i(v)+\sum_{j\text{ child of }i}V_j(v)\ge V_i(v)+\sum_{k\in U_i}p_{ik}v_k^2-\|Y_i^Tv\|^2.$$
Assume $V_{\rm root}\ge0$, every coordinate is a pivot somewhere, and the total number of columns of the $Y_i$ is at most $d$. Then $Q(x)\ge\sum_{k=1}^n(\sum_{i:k\in U_i}p_{ik})x_k^2$.

## Why it works

**PROVED.** All nonroot auxiliary forms cancel. For the horizontal concatenation $Y$ of all $Y_i$, $N$ is strictly positive on nonzero vectors in $\ker Y^T$. Its intersection with pure $z$ vectors is therefore trivial. Its dimension is at least $n$, so projection to $x$ is bijective. Use that lift and discard its positive $z$ terms. For a symmetric residual $B$ with $|B_{ij}|\le R_{ij}=R_{ji}$, use $w_i>0$ and $|v^TBv|\le\sum_i(w_i\sum_jR_{ij}/w_j)v_i^2$. This lets local interval errors use part of the positive margin.

## Limits

**CHECKED.** For $N=x^2+z^2-(x-2z)^2$, lifting by $z=x/2$ gives $5x^2/4$ where setting $z=0$ gives zero. Strict control on the free subspace is essential to the dimension argument. A bound valid only for some prescribed auxiliary variables cannot use the lift.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Open.** Try in a gauge-fixed, anchored cell estimate when a quantitative coercivity margin is missing. First test whether a pure auxiliary direction survives all the negative-square constraints. Residual gauge symmetry can invalidate a strict pivot budget. No control of the anchor distribution follows.
