---
name: Dyadic velocity control with endpoint errors
does: Turns stepwise bounded errors in quadratic infimal convolution into logarithmic growth of a slope bound plus one end error.
use_when: Function values drift linearly with time but only spatial increments matter.
kind: multiscale
field: Nonlinear PDE and optimal control
status: proved
checked: CHECKED by Codex, variance comparison and arbitrary-length dyadic chains by hand
source: https://arxiv.org/pdf/2612.32945v1#page=12 (§5.2, Lemma 5.3, pp. 12–13)
found: 2026-12-22
---

## Statement

PROVED. Fix $h>0,D\ge0$ and an integer $n\ge1$. Let $F_0,\ldots,F_n$ Lipschitz on $\mathbb R$, $F_0$ differentiable with $|F'_0|\le B$. Suppose
$$F_{j+1}(x)=\inf_z\{F_j(z)+(x-z)^2/(2h)\}+e_j(x),\qquad |e_j|\le D.$$
Then
$$|F_n(y)-F_n(x)|\le[B+2(1+\lfloor\log_2n\rfloor)\sqrt{8D/h}]|y-x|+2D.$$

## Why it works

CHECKED. Trace minimizing predecessors backwards. Quadratic growth ensures attainment. The first velocity $w_0$ is $F'_0$ at the initial point. Any contiguous run of $m$ steps minimizes the perturbed cost between its endpoints. Comparing with constant speed costs at most $2mD$ in errors and saves $(h/2)\sum(w_j-\bar w)^2$. For nested runs with length ratio at most two their means differ by at most $\sqrt{8D/h}$. Double prefixes and suffixes to the full length, clipping the final step. Both ends are now compared to the same mean. Reuse the final predecessor at a neighboring endpoint for a linear bound plus displacement squared over $2h$. Subdivide to kill that quadratic remainder **before** adding the last error.

## Limits

A log loss can still diverge. This is an increment bound without derivative estimates for the errors. I did not check the PDE comparison or replay its formalization.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed for direct blocking. Integrating out links gives a log integral. Even two equal minimizers give an entropy correction. Test whether the configuration-dependent part of that correction can be bounded uniformly and made summable along the scale chain before using a minimum principle.
