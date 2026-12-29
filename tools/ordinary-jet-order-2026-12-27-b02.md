---
name: Saturated derivative rows at ordinary and regular singular points
does: Certify a zero from finitely many coefficients using pole budgets or the integer eigenvalues of an Euler residue.
use_when: Repeated differentiation closes but the rows become dependent or the origin is a regular singular point.
kind: bound
field: Differential algebra
status: proved
checked: CHECKED by Codex. Rebuilt the regular singular argument including the integer resonance correction. The ordinary case retains the library proof.
source: Ordinary-point zero estimate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quaternionic-Division-Points-on-Curves-in-the-Siegel-Threefold-September-24-2026/build/sections/02-interpolation.tex#L228-L399 | Ordinary differential multiplicity https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-Squares-and-Zilber-Pink-for-Curves-in-A2-September-24-2026/build/sections/09-interpolation-proof.tex#L128-L343 | https://hexagonmath.org/2612.09664v1 §§2–4, moment system and zero estimate, especially §3.
found: 2026-12-28
---

## Statement

PROVED (ordinary case, earlier library sources). On a smooth complex projective curve take a point with parameter $t$, a rational function $a$ of order $e\ge1$, $\delta=d/da$, and a holomorphic column $y$ solving $\delta y=B y$ with $B$ rational and $B\,da$ holomorphic there. For a rational row $r$ with $ry\ne0$ set $r_0=r$, $r_{j+1}=\delta r_j+r_jB$. Let $s$ be the first dependent index over the function field. If a common effective pole divisor of rows $0$ through $s-1$ has degree $P$, then
$\operatorname{ord}(ry)\le(s-1)e+(2s-1)P$.

PROVED in §3 for nilpotent residue, also CITED there from earlier work. Over a characteristic-zero field take $d\,\theta Y=MY$ with $\theta=x\,d/dx$, $Y$ a formal power series column of length $N$, $d,M$ polynomial of degree at most $D$, $d(0)\ne0$. For polynomial row $\ell$ of degree $\le h$ take $s$ as above using iteration $v\mapsto d\theta v+vM$. If $\ell Y\ne0$ then for nilpotent $M(0)$
\[
\operatorname{ord}(\ell Y)\le sh+D\binom s2\le Nh+D\binom N2.
\]
CHECKED extension. For arbitrary $M(0)$ add the largest positive integer eigenvalue of $M(0)/d(0)$, or zero if absent. Test through the resulting bound inclusively.

## Why it works

CHECKED. In either case differentiating the first dependence stabilizes the rational row span. In the ordinary case its kernel intersected with the regular local lattice is saturated and stable under the local connection in $t$. The projected horizontal solution has nonzero initial value by uniqueness. In Smith form for the $s$ rows all exponents are at least $-P$. Their sum is bounded by the order of a nonzero maximal minor, at most $sP$ by the global pole budget. Hence some derivative of order $j<s$ has order at most $(2s-1)P$. Each derivative lowers order by at most $e$.

For the Euler case saturate the **row span** over the power series ring and write its first $s$ rows as $BS$ in a regular basis $S$. A nonzero maximal minor has degree at most $\sum_{j<s}(h+jD)$, bounding the pole order of $B^{-1}$. Euler derivatives lose no order. Saturation injects the reduced span into the ambient residue space. Thus $SY$ satisfies a system whose residue is a restriction of right multiplication by $M(0)/d(0)$. Its first nonzero coefficient of order $m$ is an eigenvector of eigenvalue $m$. This proves the correction.

PROVED application. For $v_n=O(x^n)$ satisfying $\theta v_n=L_0v_n+nL_1v_n$ and $(n+1)^3v_{n+1}=r\sum_{j=0}^3 R_j n^j v_n$ with rational coefficients regular at zero and $L_0(0)=r(0)=0$, take $Y_j=\sum n^j v_n$. Solve $(I-rR_3)Y_3=r\sum_{j<3}R_jY_j$. The first three moments now close with strictly upper block triangular residue.

## Limits

CHECKED. $\theta y=my$ admits $x^m$ and makes the correction necessary. For several ordinary divisors preserve the lowest order by avoiding one hyperplane per divisor when combining rows. A grid from zero to the number of divisors in every coefficient suffices over characteristic zero. Global slicing degree bounds, the seven computed tables and the modular identifications were not rechecked.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested for identities in a finite character truncation. Check whether rank, degrees and positive integer resonances stay bounded as both volume and truncation grow. A jet certificate of equality alone gives no sign inequality.
- Effective André–Oort (2026-12-28) — ARGUED, untested. On a transverse curve compare poles with slice degree, verifying that the chosen slice preserves the leading term.
