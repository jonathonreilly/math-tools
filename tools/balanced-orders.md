---
name: Sparse obstructions to monotone calibration
does: Computes the smallest weighted uniform error of an arbitrary monotone transform of a linear feature score.
use_when: A proposed scalar summary has free coefficients and an unknown response curve.
kind: comparison
field: Finite order theory and approximation
status: proved
checked: CHECKED by Codex by hand for endpoint ties, compression, rank count and parity flow. Lean 4.37.1 checked the three-bit integer identity in work/Checks.lean (balance). Empirical claims not audited.
source: https://doi.org/10.5281/zenodo.25644949 §§2.2–2.4 pp. 4–6, Theorems 1, 1B and 2
found: 2026-12-28
---

## Statement

**PROVED.** Let $X$ be finite nonempty, $y\in\mathbb R^X$, $\sigma_x>0$, and $V\subset\mathbb R^X$ a linear space of dimension $d$ containing constants. Put $r_{uv}=(y_v-y_u)/(\sigma_u+\sigma_v)$. Then
$$
\min_{\phi\in V,\ g:\mathbb R\to\mathbb R\ \mathrm{nondecreasing}}
\max_x\frac{|y_x-g(\phi_x)|}{\sigma_x}
=\max\left(0,\max_C\min_{(u,v)\in C}r_{uv}\right).
$$
Use nonempty finite supports $C$ admitting positive weights $w$ with $\sum_C w_{uv}(\phi_v-\phi_u)=0$ for all $\phi\in V$. If none exist take zero. At a positive optimum one needs at most $d$ pairs, with integer weights if $V$ has a rational basis. Strictly increasing maps give the same infimum.

## Why it works

**CHECKED.** At tolerance $t$ order $u$ before $v$ precisely if $b_u=y_u+t\sigma_u<a_v=y_v-t\sigma_v$. Scaling the strict feature inequalities to unit margin costs nothing. A compatible score yields $g(z)=\max_{\phi_x\le z}a_x$ on its range, extended constantly below. Gordan's alternative gives the balanced weights on failure. A normalized extreme solution has at most $d$ nonzeros since the constant column cancels. The finitely many thresholds handle attainment. Adding a small bounded strictly increasing function handles the infimum.

**PROVED.** Sort distinct $b$'s into $B_j$. Introduce nondecreasing $M_j$, impose $\phi_u\le M_{j(u)}$ for $B_{j(u)}=b_u$ and $\phi_v\ge1+M_{p(v)}$ where $p(v)=\max\{j:B_j<a_v\}$ exists. These at most $3|X|-1$ inequalities suffice by taking running maxima. In a normalized infeasibility dual enqueue upper-bound multipliers at $j(u)$ and consume them by lower-bound multipliers at $p(v)$. Chain multipliers are the unused mass, so this gives a balanced witness in at most $2|X|-1$ matches.

**CHECKED.** On $k+1$ bits with all multilinear scores of degree at most $k$, $V^\perp$ is the parity line. A positive obstruction routes equal unit mass between the two parity classes in one direction. Paths shortcut since interval order is transitive. A doubly stochastic coupling contains a perfect matching. With unit errors, sort the even and odd responses into $u_i,v_i$. Twice the optimum is $\max(0,\min_i(v_i-u_i),\min_i(u_i-v_i))$ by matching in order.

## Limits

**CHECKED.** Touching intervals impose no strict order. Multiple scores or new features can destroy a witness. Bounds on the responses must be certified to make a rigorous test.

## Tried on

- Yang–Mills (2026-12-28). **CHECKED, worked as a model test.** On three independently signed central links of a plaquette with the fourth fixed to identity, its half trace is their product. The parity formula gives error one for every monotone transform of any degree-two score, attained by zero. This rejects a particular compression of the bare action. **ARGUED, open** for pressure. Use genuine same-family tori with certified response intervals and the proposed features. One additional plaquette feature kills this example. The sign test works inside U(1) too, so cannot supply the gap.
