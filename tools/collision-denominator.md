---
name: Common denominators at colliding poles
does: Pass from convergence of samples to convergence of a whole cluster of residues without bounding individual residues.
use_when: Poles merge in a parameter limit and isolated coefficients diverge.
kind: comparison
field: Analytic continuation
status: proved
checked: CHECKED by Codex — checked the near-maximal minor argument, root avoidance and uniform convergence on a separating circle.
source: https://hexagonmath.org/2612.05733v1 — §12, Taking the collision as a group
found: 2026-12-22
---

## Statement

PROVED (denominator argument adapted from a CITED precursor). Let $f_p(n)$, $n\ge0$, be uniformly bounded scalar sequences converging coefficientwise as $p\to p_0$. For some fixed $s\ge2$, $D<\infty$, $0<\theta<1$ suppose uniformly over $n\ge1$ and arbitrary nonnegative integer row offsets $i_a$,
$$|\det[f_p(n+i_a+j)]_{a=1,\ldots,s,\ j=0,\ldots,s-1}|
\le D^s\theta^{(n-1)s}.$$
For $1<R_1<R_2<1/\theta$, $U_p(z)=\sum f_p(n)z^n$ has a polynomial multiplier $Q_p$ with $\deg Q_p<s$ and coefficient sup norm one such that $Q_pU_p$ extends analytically to $|z|<R_1$ with a common bound. Along any subsequence with $Q_p\to Q$, the continued $U_p$ converge locally uniformly there away from zeros of $Q$. Thus a fixed circle avoiding these zeros passes integrals of the entire enclosed pole group to the limit.

## Why it works

Choose rows with determinant at least half the supremum. Cramer bounds every other row's coefficients in these rows by two. A smallest singular vector, normalized in sup norm, gives one linear recurrence on the whole tail with error $O_s(D\theta^{n-1})$. If all minors vanish take an exact dependence. Reverse the vector into a degree-at-most-$m=s-1$ denominator $Q_n$ and truncate $Q_nU_p$ below degree $n+m$ to $P_n$.

CHECKED. $P_{n+1}Q_n-P_nQ_{n+1}$ lives in degrees $n+m$ through $n+2m$ and is $O((\theta R_2)^n)$ on the larger disk. Avoid all root moduli by $\delta/(n+1)^2$ on one intermediate circle per parameter. The excluded lengths sum to less than the radius interval for small fixed $\delta$. Coefficient normalization gives $|Q_n|\gtrsim(n+1)^{-2m}$ there. Sum the rational differences, bound $P_n$ inside, and extract a limiting denominator. Coefficientwise convergence and the common analytic bound finish the argument.

## Limits

A zero of the limiting denominator may be removable. Never pass individual residues through a collision without isolation. The preprint's separate arithmetic identification of the FK coefficients is unchecked.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open for a cutoff limit if shifted determinant bounds hold uniformly in lattice spacing. Check whether a contour can isolate the vacuum without a zero drifting to it. Bounded pole count alone permits such a collision.
