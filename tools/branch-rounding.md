---
name: Rounding strict bin charges across a tree of exits
does: Converts a strict bound in each future into a discrete saving on a shared prefix and one violated competitive ratio.
use_when: An online algorithm must keep identical decisions until a fork and many futures can charge a common opening.
kind: bound
field: Online algorithms
status: proved
checked: Codex checked the lattice of charges, stop telescoping, adaptive exception and depth-two arithmetic. No exhaustive packing simulation. Lean checked the two depth-two polynomial signs after denominator clearing.
source: https://github.com/yeohj0710/ai-found-math/blob/ccbc448282fb1845c0f7450de68fdf2ad5c1d6b1/studies/online-bin-packing-lower-bound/paper/Online-Bin-Packing-Lower-Bound-EN-HJ-Yeo.pdf §§3–10, pp. 3–10
found: 2026-12-28
---

## Statement

**PROVED.** Simulate a deterministic, irrevocable bin algorithm on a finite rooted tree of batches, with a stop after each batch. Give each item at its node one combined weight, counted once. An opening event persists in all its descendant histories. Suppose that in the entire subtree the charges to each bin opened at $v$ sum to at most $K_v$. If $\lambda_v=K_v-\sum_{z\text{ child of }v}K_z\ge0$ and $F_v\ge\mathrm{OPT}_v$, total weight $T$ satisfies
$$
\sum_v\lambda_v(\mathrm{ALG}_v-tF_v)\ \ge\ T-t\sum_v\lambda_vF_v \quad (t\ge0).
$$
If the right side divided by $K_{\rm root}>0$ is unbounded over the family, ratio $t$ with any fixed additive loss fails. Design multipliers across exits so that every charge in a bin belongs to $d_v\mathbb Z$. A strict bound $<H_v$ with $H_v\in d_v\mathbb Z$ then gives $K_v=H_v-d_v$.

## Why it works

**CHECKED.** Each opening contributes exactly $\sum_{z\succeq v}\lambda_z=K_v$. Different children need never realize their placements together. The total stop weight is $K_{\rm root}$, so one ancestral path suffices.

**PROVED · How to arrange the strict bound.** Set $a_0=6,\ a_{i+1}=a_i(a_i+1),\ n\ge1,\ B=7a_n$. Use $N$ a multiple of $2B,\ 0<\tau\le1/(100B^2)$. First send $N$ items $U$ of size $1/B-10\tau$. In decreasing order $j=n-1,\ldots,0$, send $N$ items $C_j$ of size $(1+28\tau)/(7(a_j+1))$. After each $C_j$ permit an exit into its own adaptive batch of $M=6N/a_j$ items $A$ of size $(1+\tau+v)/7$. Common small items use nominal sizes at $\tau=0$, and $A$ has nominal size $1/7$. For offline packing, one of each small type so far has nominal sum $1/(7a_j)$ by telescoping. Group $a_j/6$ such sets per $A$ for an actual bundle of size at most $1/42-9\tau$.

**CITED** adaptive separation, made explicit by the paper. Take $v=\tau5^{-d}$ at the median of the remaining integers in $[1,2^{M+1}-1]$. Keep larger exponents after an opening, smaller otherwise. The surviving exponent gives $\gamma=\tau5^{-d_*}$, separating opener $v\ge5\gamma$ from other $v\le\gamma/5$. The three futures after $A$ start respectively with $(1+2\tau)/2,\ (1+\tau)/3,\ D=(5-2\tau-3\gamma)/14$. In the last two, follow with $(1+\tau)/2,\ (7+\gamma)/14$, respectively. Counts after $A$ can be arbitrary for the bin caps.

**CHECKED.** On one exit charge small items seven times nominal, adaptive openers $w=3-5t/4$ for $1.54\le t\le1.55$, everyone else one. In a small bin of nominal load $u$ through $A$, let $k$ count additions over all three futures. For $k=0,\ldots,5$ the caps on $u$ are $1,2/3,9/14,1/2,1/3,2/7$. Indeed sort the five cumulative nominal space requirements $1/3,5/14,1/2,2/3,5/7$. Downward errors are at most $(10B+1)\tau<1/B$, less than one grid unit. Thus $7u+k\le7$. Without $U$ this is strict. At $k=0$ all items were inflated. At $k=5,u=2/7$ at least $1/7$ is $C$ load, adding at least $4\tau$, more than two $D$'s save. For an adaptive opener bin with $i=1,\ldots,6$ adaptive items, additions across the futures total at most $5,4,3,2,0,0$. At $i=2$, two $D$'s are excluded by $v_1+v_2>3\gamma$. Hence the cap is $w+5$.

Choose $d_{n-1}=1,\ d_j=a_jd_{j+1}$ backwards, $q_0=7d_0,\ q_j=d_j$ for $j>0$, $Q_j=\sum_{i\le j}q_i=d_j(a_j+1)$. Multiply exit $i$ by $q_i$. A $C_j$ item now weighs $d_j$, and all later charges in that bin are multiples of $d_j$. Take $K_U=7Q_{n-1}$, $K_j=7Q_j-d_j$. The stop weights are one at $U$, $K_j-K_{j-1}-(w+5)q_j$ at $C_j$ with $K_{-1}=0$, $wq_j$ at $A$, $q_j$ at each subsequent stop. They are positive. At depth two $(K_U,K_1,K_0)=(301,300,288)$.

## Limits

Forks after the adaptive phase alone lose the earlier rounding gain. Offline bounds for all stops and nonnegative stop differences are essential. For the paper's ratio one still needs the particular counts and packings in §§4–5 and the cancellation in §9. I did not independently verify the limiting optimization or the cited prior bound.

## Tried on

- Optimal asymptotic ratio for online bin packing (2026-12-28) · **PROVED** improvement in the source. **ARGUED** for a new fork, compute the smallest stop difference first. A negative value invalidates that certificate.
- Yang–Mills (2026-12-28) · **ARGUED** no fixed lattice of positive charges for the logarithmic defect is apparent.
