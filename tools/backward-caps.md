---
name: Backward budget crossings for an adversarial oracle
does: Construct a smooth convex example that amplifies a final gradient at every crossing of remaining step budget.
use_when: An algorithm commits in advance to nonnegative steps with arbitrary large jumps.
kind: counterexample
field: Optimization
status: proved
checked: Codex checked the endpoint equation, error inequality and tangency at the crossing.
source: https://hexagonmath.org/2612.07570v1 §2, finite lower bound
found: 2026-12-28
---

## Statement

PROVED — For $N\ge1$, any predetermined $h_0,\ldots,h_{N-1}\ge0$ of sum $S$ and $0<d<1$, there exist a convex function with 1-Lipschitz gradient, minimum zero and $f(x_0)>0$, and errors $\|e_i\|\le d\|\nabla f(x_i)\|$ for $x_{i+1}=x_i-h_i(\nabla f(x_i)+e_i)$ such that
$$\frac{\|\nabla f(x_N)\|^2}{2f(x_0)}\ge
\frac{((1+S)/4)^\alpha}{1+2S},\quad
\lambda=(1-9d^2/16)^{-1/2},\quad\alpha=\log_4(\lambda^2).$$
Dimension at most $N+1$ suffices.

## Why it works

PROVED — Set $T_i=1+\sum_{j=i}^{N-1}h_j$. Starting at $b=N$, while $T_0>4T_b$ choose $a<b$ with $T_a\ge4T_b\ge T_{a+1}$ and continue backward from $a$. Use separable functions with derivative $\min(x,c)$ and value zero at zero. Start a cap-one coordinate at $T_0$ and all others at zero. Build the selected intervals in forward order. For an old gradient norm $P$ on its plateau put $z=dP$, $R=T_a/T_b$, $J=T_{a+1}/T_b$, and
$$c=z(R-J+\lambda(J-1))/J.$$
Report $-z$ in a fresh coordinate at $a$, then $c-\lambda z$ until $b$ exclusive and the true gradient thereafter.

CHECKED — The endpoint is $h_a z-(T_{a+1}-T_b)(c-\lambda z)=cT_b$. Since $J\le4$ and $R>\lambda$, $c/z\ge3\lambda/4+R/4-1$. Thus $\lambda^2 z^2\le d^2(P^2+c^2)$. If the report is positive the position decreases to at least $c$. Otherwise the squared error minus allowance increases with the true derivative in $[0,c]$. Concavity gives $R^\alpha\le\lambda^2[1+\alpha(R/4-1)]\le1+(c/P)^2$. For the slope, $\lambda\alpha\le 3d^2/2$ follows from $-\log(1-u)\le u/(1-u)$, $\log4\ge4/3$ and $\lambda\le14/9$. The constant terms agree. Multiply the ratios, losing at most four on the initial prefix.

## Limits

The adversary knows all future steps. No lower bound against feedback follows. Flat steps at a crossing cause no trouble if the crossing is selected with the indicated inequalities. The number of fresh coordinates can grow.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. To test an abstract scale-iteration argument, ask whether it allows an unobserved error to move into a fresh persistent direction at each crossing. Such an example would refute that argument's assumptions as sufficient, without realizing Wilson data.
