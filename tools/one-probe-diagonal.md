---
name: Minimax diagonal recovery from one matrix product
does: Recover reciprocal diagonal entries with sharp uniform logarithmic error from a fixed probe.
use_when: You know a relative row sum bound and can choose a single Hessian probe.
kind: bound
field: Numerical optimization
status: proved
checked: CHECKED by hand the extremizing pair, interval and divergent boundary.
source: https://arxiv.org/pdf/2612.36227v1#page=14 PDF p. 14, §4, proposition on a single secant pair
found: 2026-12-28
---

## Statement

**PROVED.** Fix $d\ge2$, $0<r<1$, and $s\in\mathbb R^d\setminus\{0\}$ before observing $y=As$. The unknown symmetric positive definite matrix satisfies $\sum_{j\ne i}|A_{ij}|\le r A_{ii}$ for each $i$. Let $q=\max|s_i|/\min|s_i|$ (infinite for a zero entry) and $p=rq$. Over deterministic positive estimates $h(s,y,r)$, the infimum of the worst-case $\max_i|\log(h_i A_{ii})|$ is $\operatorname{arctanh}p$ for $p<1$, infinite otherwise. In the finite case take $h_i=\sqrt{1-p^2}\,s_i/y_i$. Equal magnitudes minimize the risk.

## Why it works

**CHECKED.** Row dominance puts $1/A_{ii}$ between $(1\pm p)s_i/y_i$. Center in log coordinates. Permute, rescale and switch signs to start $s$ with $(1,q)$. For $t=\pm p$ take a leading block
$$\begin{pmatrix}1/(1+t)&b\\b&C-b/q\end{pmatrix},\qquad b=t/[q(1+t)].$$
Use the identity elsewhere. Choose the same $C>\max_t(b/q+|b|/r)$ for both. The row ratios are $r$ and less than $r$, so the blocks are positive definite by diagonal dominance. Both products start with $(1,Cq)$ while the first reciprocals are the two endpoints. For $p\ge1$ send a smaller admissible row bound up to $1/q$. A zero probe entry already hides an arbitrary diagonal.

## Limits

The lower bound concerns one product and absolute row control. Extra products or additional structure can distinguish the blocks. I did not check the nonlinear solver rates or experiments.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct pressure use. A free periodic Laplacian already has absolute off-diagonal row sum equal to the diagonal. The required strict margin fails on that test.
