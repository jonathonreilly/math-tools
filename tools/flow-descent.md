---
name: Thinning a circulation while preserving a tail observable
does: Reduces simultaneous linear inequalities over a balanced flow to at most twice the vertex count minus two active arcs.
use_when: The candidate losses differ only through a common vector of potential drops grouped by tail.
kind: local-to-global
field: Graph optimization
status: proved
checked: CHECKED by Codex for sign choice, support descent, rank and the connectivity criterion.
source: https://doi.org/10.5281/zenodo.25652187 §7.3 Lemmas 7.6–7.7, Theorem 7.8 and §11.3 Theorem 11.5, pp. 24–25 and 32–33
found: 2026-12-26
---

## Statement

**PROVED in the tree setting. CHECKED for arbitrary scores.** On a finite digraph with $N\ge2$ vertices take a nonnegative circulation $q$, potentials $v_a$ and costs $d_e$. Write
$$u_a(q)=\sum_{e=a\to b}q_e(v_a-v_b),\quad
E_g(q)=g\cdot u(q)+\sum_{e=a\to b}q_e(v_a-v_b)d_e.$$
There is a nonnegative circulation $p$ supported inside $\operatorname{supp}q$ with $u(p)=u(q)$ and $E_g(p)\le E_g(q)$ for every fixed vertex vector $g$ simultaneously. On its support $(\operatorname{div},u)$ is injective on signed flows. Any nonempty subset with endpoint set $A$ and tail set $B$ has at most $|A|+|B|-2$ arcs. In particular the support has size at most $2N-2$.

## Why it works

**CHECKED.** For a nonzero kernel vector $z$ arrange that some entry is positive and $\delta=\sum z_e(v_a-v_b)d_e\ge0$. For mixed signs either orientation has a positive entry. For a one-sided vector choose $z\ge0$. Balance gives $\sum z_e(v_a-v_b)^2=2v\cdot u(z)=0$, so $\delta=0$. Subtract $tz$ for $t=\min_{z_e>0}q_e/z_e$. This kills an arc and decreases every score by $t\delta$. Iterate. In the restricted map omit one divergence coordinate and one tail coordinate. The missing divergence follows from zero sum, then the last tail value follows from $\sum_a u_a(z)=v\cdot\operatorname{div}z$.

If no nonempty proper subset of vertices has zero $u(q)$ sum, the final support spans and is strongly connected. A balanced support has no flow between distinct strong components, and each component has zero observable sum.

## Limits

**ARGUED.** The thinning can change total flux, the rates and the maximizing family. The direction of comparison is useful for strict counterexamples. The no-zero-subsum condition cannot simply be imposed for fixed $v$. I did not audit the paper's small graph census.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. For a current formulation of a proposed gluing inequality, first check that all tests depend on the current through the same tail observable and linear cost. Entropy or a lost normalization already breaks the reduction.
- Fancher–Horowitz conjecture C (2026-12-26) · ARGUED. A strict separating potential can be perturbed to avoid finitely many cut equalities for positive strongly connected support. Search sparse supports first. The paper leaves six-state cases unresolved.
