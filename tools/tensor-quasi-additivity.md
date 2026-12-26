---
name: Quasi-additivity of the upper support functional
does: Recover weighted contributions of two tensor blocks when only the terms with one exceptional input vanish.
use_when: Blocks enter a restriction in order and higher mixed terms preclude direct sums.
kind: bound
field: Extremal combinatorics and tensors
status: proved
checked: CHECKED by Codex for the pivot exchange, cancellation and cost minimum
source: https://arxiv.org/pdf/2612.41326 · §§3.1–3.3, Theorem 3.1, pp. 7–11
found: 2026-12-26
---

## Statement

**PROVED.** Let $T$ be a $k$-linear form, $k\ge3$, on finite-dimensional $V_i=U_i\oplus W_i$ over a field of characteristic $p>0$ dividing $k-1$. Require vanishing on every block with exactly one $W$ input. Define $\Phi$ as the infimum over bases in each factor and positive real costs $c_i(v)$ of $\frac1k\sum_{i,v}c_i(v)$, subject to $\prod c_i(v_i)\ge1$ at every nonzero basis entry. With restrictions to pure blocks,
$$\Phi(T)\ge\Phi(T_U)+m^{(k-2)/k}\Phi(T_W),\qquad m=1-(k-1)k^{-k/(k-1)}.$$

## Why it works

**CHECKED.** A basis replacement using only vectors no dearer than the replaced one preserves feasibility at unchanged costs. Sort by cost, take a pivot whenever the prefix span gains a dimension in $U$, and replace pivots in reverse order by adapted $U$ vectors. Process remaining vectors by increasing cost. Eliminate already paired $U$ components by subtracting earlier mixed vectors, then subtract affordable pure $U$ components. If a $U$ part remains, use it to replace its costliest constituent. This gives disjoint pairs $u,w=u+d$ with $d\in W$, costs $\lambda,z\lambda$, $0<z<1$. The projected $d$'s together with pure $W$ vectors still form a basis by triangularity.

Put $\gamma=m^{(k-2)/k}$. Assign $u,d$ costs $\lambda z^{1/k},\lambda(1+z-z^{1/k})/\gamma$. Leave pure $U$ costs unchanged and divide pure $W$ costs by $\gamma$. The weighted sum is unchanged. A nonzero pure $U$ tuple survives any single substitution $u\to w$, so multiply all $k$ product constraints and take the $k$th root. In a nonzero pure $W$ tuple expand $d=w-u$, using $u=0$ if unpaired. Terms with at least $k-1$ copies of $u$ sum to $\pm(k-1)T(u_1,\ldots,u_k)=0$. Some surviving tuple uses at most $k-2$ costly $u$'s. Since $1+z-z^{1/k}\ge z$ and has minimum $m$ at $z=k^{-k/(k-1)}$, the new product is at least $m^{k-2}/\gamma^k=1$. Take infima.

## Limits

In other characteristics the same argument gives $m^{(k-1)/k}$ since an all-$u$ entry forces a one-substitution entry. When adding a block keep earlier blocks together in $U$ to avoid discounting them repeatedly. I did not verify the entire asymptotic gadget optimization.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Support ignores coefficient size. Rescaling nonvacuum weights with support fixed defeats any proposed decay conclusion.
- **ARGUED · Sunflower bounds (2026-12-26), worked in §3.3.** Multiplying local forms supported on multiplicities $0,1,k$ turns earlier maximal sets into diagonal blocks. Add smaller sets in decreasing size so the one-exception block vanishes.
