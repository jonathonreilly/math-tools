---
name: Exact mode cycling after a long diagonal evolution
does: Retune a finite control word to include derivative errors before an arbitrarily anisotropic period of growth.
use_when: A small error at the end of a pulse can seed a faster growing mode in the following interval.
kind: construction
field: Harmonic functions of polynomial growth
status: proved
checked: CHECKED by Codex by deriving the diagonal bound, the side of multiplication and the rate of an exact cycle.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-integer-degree-harmonic-dimension-comparison-September-25-2026/paper.pdf §§6.4–6.5, diagonal evolution and retuning the period (transmission.tex)
found: 2026-12-22
---

## Statement

PROVED, finite transfer form. On a positive length interval solve independent scalar equations $y_i''+p(t)y_i'-A_i(t)y_i=0$ with continuous coefficients and $A_i>0$. Let $U,V$ be diagonal value propagators from initial data $(1,0),(0,1)$ respectively. A preceding pulse sends a vector $x$ to data $(Bx,PBx)$. Given $\theta>0$, set $D=U+\theta V$ and $K=D^{-1}V$. The full value transfer $T$ satisfies
$$
 0<K\le I/\theta,\qquad D^{-1}T=(I+K(P-\theta I))B.
$$
For a sequence of such periods in fixed dimension $n$, suppose $D,K$ are independent of the current parameter $h$ near zero in $\mathbb R^{n^2-1}$, $P\to\theta I$ in $C^1$ and positive scalar multiples of $B$ tend to $B_*(h)\in GL_n^+$ in $C^1$, uniformly over admissible past choices. If $B_*/(\det B_*)^{1/n}$ takes the desired $\Pi\in SL_n$ at zero with invertible differential, all late periods can be tuned successively to $T_j=s_jD_j\Pi$, $s_j>0$. The same holds jointly for finitely many blocks with joint invertibility.

## Why it works

CHECKED. The integrating factor for $y'$ keeps both fundamental values positive after the initial time. Divide the exact $(U+VP)B$ on the **left** by $D$. The bound on $K$ is independent of $\max D_{ii}/\min D_{ii}$. Determinant normalization removes the common scalar. In a chart at the target, multiply the residual by the inverse limiting derivative and subtract from $h$. On a small fixed ball this is a contraction mapping the ball to itself for every late period.

For a signed cycle through $m$ selected axes, if $\log(D_j)_{ii}=j^7(d_i+o(1))$ and $\log s_j=O(j^6)$, each selected column has log norm divided by $\sum_{j\le N}j^7$ tending to $\sum_{\rm cycle}d_i/m$. Group $m$ consecutive periods. Each visits each rate once and the relative spread of the weights is $O(m/j)$.

## Limits

This is a period-end statement. Intermediate growth needs a separate bound. A nonzero off-cycle term can eventually dominate. The scalar bound is additional input for the growth conclusion. I did not check the uniform pulse limit, the Ricci computation or the full spectral count.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, useful as a warning only. A changing coarse basis can exchange slow and fast directions. Check any proposed iteration on a diagonal two-mode evolution interleaved with swaps. Exact cycling averages rates, while a fixed transfer operator on one box has no freely tunable pulses.
