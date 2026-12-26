---
name: Factorial truncation from residual row mass
does: Control a nonlinear forward substitution by counting subsets of one paid support.
use_when: The dependence graph is ordered but has unbounded depth and large branching.
kind: bound
field: Space complexity
status: proved
checked: CHECKED by Codex by counting initial segments and testing a cyclic obstruction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Derandomization-of-Logarithmic-Space-L-equals-RL-equals-BPL-September-23-2026/paper.pdf §4, fixed point and factorial truncation, then the copy step
found: 2026-12-22
---

## Statement

PROVED · Let $C\ge0$ on a finite totally ordered set have $C_{xy}=0$ for $x\ge y$, row sums at most one and entries at most $0<f\le1$. Fix $0\le g_y\le1$, $0<\theta_1<\theta_2$ and nondecreasing $L$-Lipschitz $Q$ on $[0,\infty)$ between $(t-\theta_2)_+$ and $(t-\theta_1)_+$. Start $E_0=0$ and set
$$
 E_{i+1,xy}=fg_y Q((C+E_iC)_{xy}/f).
$$
There is a unique nonnegative forward fixed point $E_*$. Entrywise,
$$
 0\le E_*-E_k\le f e^{1/\theta_1}(L/\theta_1)^k/k!.
$$
The residual $D_i=C-E_i+E_iC$ is substochastic. Where $g_y=1$, its entries are at most $\theta_2 f$ plus this error. The reward changes by $W\mapsto(I+E_i)W$ if $W=(I-C)p$.

## Why it works

CHECKED · Solve left to right in each row. Monotonicity sandwiches iterates between zero and the solution and gives $E_i\le C+E_iC$. The residual has row mass at most one by $D_i1=C1-E_i(1-C1)$. Every positive fixed-point entry leaves at least $\theta_1 f$ behind, hence a row has at most $m=1/(\theta_1 f)$ active columns. Substitution keeps the **source** fixed. Each subset of $j$ intermediate columns occurs in at most one order, giving $E_{*,xy}\le f(1+f)^{\lfloor m\rfloor}$. For errors, each of $k$ substitutions costs $Lf$ and selects an ordered subset, giving the factorial. Also $D_i-D_*=(E_*-E_i)(I-C)\le E_*-E_i$ entrywise. The reward identity follows by multiplication.

## Limits

CHECKED · The proof needs no smooth root of $Q$. The paper needs that later. The constants explode at small $\theta_1$. Drop the order and even a scalar $C=1,\ Q(t)=(t-\theta_1)_+,\ g=1,\ \theta_1<1$ gives unbounded iteration. I did not check the complete recursive space analysis.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · Failed for the direct periodic transfer. Unrolling time orders the steps but costs a column per time copy. The scalar return above already breaks an unordered version. A useful application would have to charge time-ordered defects to a single finite residual budget independent of the mesh.
- Directed reachability in deterministic log space (L versus NL), ARGUED · Test a layered walk with a unique accepting branch. The absolute error must resolve an exponentially small probability, so a fixed truncation does not suffice.
