---
name: One scalar matching condition per simple crossing
does: Glue stable recurrences through countably many exchanges of eigenvalue order by tuning one control per exchange.
use_when: Exact invariant lines are needed and a spectral gap closes linearly at isolated crossings.
kind: construction
field: Harmonic continuation and nonautonomous difference equations
status: proved
checked: CHECKED by Codex by deriving the two incoming signs, Gaussian window and compact product fixed point.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Three-Dimensional-Counterexample-to-Integer-Degree-Harmonic-Dimension-Comparison-September-26-2026/paper.pdf §6, stable weights and simultaneous matching (matching.tex)
found: 2026-12-22
---

## Statement

PROVED, abstracted switching case. Take countably many scalar recurrences $u_{j+1}=r_j u_j+F_j(u,z)$ on integer intervals, $r_j>0$, with independent box variables for all coordinates and controls $|z_\nu|\le1$. Each equation has its own $u$ sequence. The forces are continuous on the product of the boxes. Cut at changes of sign of $\log r$. At a change $+\to-$ prescribe zero and propagate away. At a change $-\to+$ match the two incoming values, assigning one distinct control to each such cut. Assume all intervals are covered by such two-sided pieces meeting only at their zero endpoints and each matching cut has adjacent zero cuts (a zero initial value can replace the left one). A reciprocal pair thus needs only one control per crossing.

Here are sufficient uniform bounds on each two-sided piece with matching index $N$ and small scale $\eta>0$. Use boxes of radius $\eta^{1/8}$ at interior sites, with the shared zero endpoints fixed. Require length $\le C/\eta$, $|F_j|\le C\eta^{3/4}$, and each product of $m$ consecutive stable multipliers ($r_j$ forward or $1/r_j$ backward) at most $Ce^{-c\eta m^2}$. Require $\ge c/\sqrt\eta$ incoming weights at least $c$ inside a plateau around $N$. On this plateau at $z_\nu=\pm1$ require $\pm F_j\ge c\eta^{3/4}$ after orienting the control. Outside it require incoming weights $\le Ce^{-c/\eta}$. All constants are positive and uniform in the other variables. For sufficiently small supremum of the scales there is a simultaneous solution with every control interior and $|u_j|\lesssim\eta^{1/4}$ on each piece.

## Why it works

CHECKED. With end cuts $a,b$ the mismatch is
$$
 D_\nu=\sum_{j=a}^{N-1}F_j\prod_{l=j+1}^{N-1}r_l+
       \sum_{j=N}^{b-1}F_j\prod_{l=N}^j r_l^{-1}.
$$
Both signs are positive because the backward solution is subtracted. Gaussian sums cost $O(\eta^{-1/2})$. On the control faces the central contribution dominates $O(\eta^{-1/4}e^{-c/\eta})$ from outside. Map trials to their stable solutions with forces frozen, using the left value at $N$, and map $z_\nu$ to the clamp of $z_\nu-D_\nu$ to $[-1,1]$. Freeze all but finitely many coordinates, use Brouwer, then extract a diagonal subsequence. Product continuity passes each fixed coordinate, and the strict signs force $D_\nu=0$.

## Limits

The source gets Gaussian products by summing a linearly vanishing log gap over steps of phase size comparable to $\eta$. Its smoothly varying boxes are comparable over one interval. Higher multiplicities, unilateral controls or face signs that depend on future choices can invalidate the conclusion. I did not verify the full invariant graph for the infinite-dimensional Dirichlet maps.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A rotation of trial coordinates cannot tune the Wilson operator. An arbitrary scale-dependent control would change the construction unless it came from an exact change of variables. Test whether one can reverse a mismatch while leaving both torus integrals fixed.
