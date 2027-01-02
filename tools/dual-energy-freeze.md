---
name: Freezing a changing energy by dual interpolation
does: Replaces a long-range quadratic form by a fixed-stage variational problem with a local mass penalty.
use_when: Inverse energies iterate affinely on neutral sources while the active set and interaction radius change.
kind: comparison
field: Stochastic homogenization
status: proved
checked: CHECKED by the reader by dual maximization on the zero-sum subspace.
source: https://github.com/shok-ing/anderson-3d-lean/blob/c9325291dd4e1bba1dffe10f2d530322be3e88a5/diffusion/paper/main.pdf §7.3 p. 33, (22)–(24)
found: 2026-12-26
---

## Statement

PROVED (finite form). On finite $D\subset S$, $D$ nonempty, take a nonnegative quadratic energy $E$ on $\mathbb R^S$ with kernel the constants. Put $X(z)=\sup_v(2z\cdot v-E(v))$ and extend charges from $D$ by zero to $S$. For $0<a<1$, $p_x>0$, the dual on $\mathbb R^D$ of
\[
Y(z)=aX(z)+(1-a)\sum_{x\in D}p_x^{-2}z_x^2,\qquad \sum z_x=0
\]
is
\[
Q(f)=\min_v\left\{a^{-1}E(v)+(1-a)^{-1}\sum_{x\in D}p_x^2(f_x-v_x)^2\right\}.
\]
If a later dual energy lies between $(1\pm\epsilon)Y$, $0\le\epsilon<1$, its primal differs from $Q$ in operator norm by at most $\epsilon\max_x p_x^2/((1-\epsilon)(1-a))$.

## Why it works

CHECKED. At the minimizer set $z_x=p_x^2(f_x-v_x)/(1-a)$. Stationarity against a constant forces neutrality. Stationarity against arbitrary variations says the zero extension is $a^{-1}$ times the matrix of $E$ applied to $v$. Both dual squares therefore attain equality. Invert the comparison constants and test $v=0$ for the norm bound. In the paper one first fixes the earlier stage, homogenizes with that radius fixed, then increases the stage. This avoids a homogenization estimate uniform in the final radius.

## Limits

An affine recursion on charges with controlled multiplicative errors is an input. The mass is a variational penalty. It does not imply a positive spectral gap. I did not verify the random run construction or qualitative homogenization proof.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Open as a comparison to test. Work on a common space of neutral boundary sources after eliminating fine variables. Measure whether the discrepancy of dual responses is bounded by a small relative error plus a diagonal mass term uniformly on the slow modes. Kill it if elimination creates an unsuppressed nonlocal correction. The same linear algebra holds in U(1).
