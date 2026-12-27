---
name: Joint plaquette tails from convolution order
does: Control arbitrary marked Wilson faces on periodic boxes and in transfer strips, in even Schatten norms and operator norm.
use_when: A pointwise cancellation leaves powers of the local action, or large connected regions of high action must be discarded in a pressure comparison.
kind: concentration
field: Lattice gauge theory
status: claimed
checked: CHECKED the strip extension by hand only. Earlier entry reports Lean 4.37.1 checks limited to polynomial identities and rational walk constants. No kernel check of either transfer argument.
source: https://doi.org/10.5281/zenodo.25549767 Lemmas 1–2 and Thm. 3. https://doi.org/10.5281/zenodo.25552433 Lemma 1. Four-dimensional scalar argument in ../work/2026-12-25/b08/wilson-packets.md §§1–5 prompted by https://arxiv.org/pdf/2612.40498v1 Appendix D, pp. 46–47. Strip extension in 24 December scan §8.
found: 2026-12-26
---

## Statement

ARGUED. Use the periodic four-dimensional SU(2) Wilson measure of rectangular integer periods at least three with Haar probability per positive link and weight $\exp(-\beta\sum_p d_p)$, $\beta>0$, once per geometric plaquette, $d_p=1-x_p$, $x_p=\frac12\operatorname{Re}\operatorname{tr} U_p$. For arbitrary distinct faces $S$ and $0\le\theta_p<1/2$,

```math
E e^{\beta\sum_{p\in S}\theta_p d_p}
 \le \prod_{p\in S}(1-2\theta_p)^{-3/4}.
```

If all faces contain one common direction the product can be replaced by $\prod(1-\theta_p)^{-3/2}$ for $0\le\theta_p<1$. For integers $r_p\ge1$ this implies

```math
E\prod_{p\in S} d_p^{r_p}\ \le\
 \prod_{p\in S}2^{3/4}\left({4r_p\over e\beta}\right)^{r_p}.
```

**CHECKED.** Take the symmetric transfer $`T`$ with temporal gauge integral and spatial half-weights on a periodic spatial section as above. Insert any function dominated in absolute value by $`F=\exp(\beta\sum_{p\in S}\theta_p d_p)`$ on a strip of $`n\ge1`$ steps. Marks may cover any temporal faces and any strictly interior spatial faces. For the resulting kernel $`M`$,

```math
\|M\|_{2r}\le \|T^n\|_{2r}\prod_p(1-2\theta_p)^{-3/4}
```

for integer $`r\ge1`$ with $`2rn\ge3`$, and likewise in operator norm. The common-direction improvement still holds.

## Why it works

ARGUED. For central convolution $C_b$ with $e^{-b(1-x)}$ on SU(2), write $a(b)$ for its scalar integral. On the dimension-$n$ modes the eigenvalue is $a(b)I_n(b)/I_1(b)$ by the character sine formula. This normalized Bessel ratio is nondecreasing in $b$ since each successive quotient $I_{j+1}/I_j$ is the mean of $x$ under the density proportional to $e^{bx}(1-x^2)^{j-1/2}$ on $[-1,1]$, with derivative a variance. Also $b^{3/2}a(b)$ increases by substituting $u=b(1-x)$ into the Haar integral. Hence $0\le C_c\le (b/c)^{3/2}C_b$ in quadratic-form order for $0<c\le b$.

Take the common direction as time. Lower couplings on marked temporal faces to $\beta(1-\theta_p)$. Tensor the convolution inequalities within each step, compress to vertex gauge invariants by integrating temporal links, and sandwich by the square root of the spatial weight. This gives $0\le T_t\le A_t T$ with $T$ the original transfer and $A_t$ the product of the factors on the slice. CITED Schatten Hölder and eigenvalue min–max give

```math
|\operatorname{Tr}\prod T_t|\le\prod(\operatorname{Tr}T_t^D)^{1/D}
 \le(\prod A_t)\operatorname{Tr}T^D .
```

This proves the common-direction comparison. For each of the four directions double the tilts on containing faces and set the others to zero. The geometric mean of the four integrands is the required one since each face is counted twice. Apply ordinary Hölder. To get powers use $u^r e^{-\beta u/4}\le(4r/(e\beta))^r$.

**CHECKED.** Take absolute values after expanding $`\mathrm{Tr}[(M^*M)^r]`$ as $`2r`$ alternately reflected strips. All marks remain distinct. Divide by $`\mathrm{Tr}(T^{2rn})`$, apply the periodic bound and take the $`2r`$-th root. Let $`r`$ grow for operator norm. This does not give a relative error on a matrix element with small denominator.

## Limits

The reference action must give the same positive transfer at every time. Matrix factors after changing the couplings may fail to commute. Multiplication of their order inequalities would be invalid. In the general estimate the tilt range shrinks by two. CHECKED by hand in §5 of the derivation, U(1) has the same bounds with smaller exponents $1$ and $1/2$. This step cannot distinguish the two gauge groups.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, open beyond a reduction. Remove configurations having any link-connected set of $m\ge\lceil8\log D/\log4\rceil$ faces with mean $\beta d_p\ge32$. A rooted tree traversal gives at most $6D^4 400^{m-1}$ such sets. The exponential bound costs $(2^{3/4}e^{-8})^m$ each, so the removed fraction is at most $8D^{-4}$. Thus the original defect is at most the restricted defect plus $128/(D^4-8)$. The flat-sign test in §5 of that derivation kills any implication from the tail bound alone. Check the unmarked holonomy term first.

- Yang–Mills one-fold (2026-12-24) · **CHECKED.** On a $`D`$-step strip of spatial periods $`2D`$, $`D\ge3`$, use threshold $`\lceil10\log D/\log4\rceil`$ and mean 32 on eligible faces. The rejected kernel costs at most $`(4/25)D^{-6}`$ of each indicated norm and of the periodic diagonal integral. A whole-strip cut can couple its two halves. Use the conditional swap inequality in the scan's (9). The exchange and record estimates are open.
