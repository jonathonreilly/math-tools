---
name: Exact trace range at fixed determinant and reduction
does: Read the extra trace congruence directly from the distance of a two-by-two matrix to scalars.
use_when: One varies a matrix through a principal special-linear congruence subgroup, including at two.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED here, nilpotent directions and the scalar completion
source: https://arxiv.org/pdf/2612.36415 §2, Lemma 2, p. 3
found: 2026-12-27
---

## Statement

PROVED. Let $s\ge1$, $g\in\mathrm{GL}_2(\widehat{\mathbb Z})$, $K_s=\ker(\mathrm{SL}_2(\widehat{\mathbb Z})\to\mathrm{SL}_2(\mathbb Z/s))$. Let $c$ be the largest divisor of $s$ for which $g$ is scalar modulo $c$. Then
$$\operatorname{tr}(gK_s)=\operatorname{tr}g+sc\,\widehat{\mathbb Z}.$$

## Why it works

CHECKED. At a prime $p$ put $b=v_p(s), a=v_p(c)$. For $b=0$ a companion matrix suffices. Otherwise the determinant of $g+p^b X$ forces $\operatorname{tr}(\operatorname{adj}(g)X)=-p^b\det X$. If $a>0$ the adjugate is a unit scalar modulo $p^a$, so $p^a\mid\operatorname{tr}X$.

If $a<b$, one of $N=E_{12},E_{21},\left(\begin{smallmatrix}1&1\\-1&-1\end{smallmatrix}\right)$ has $\operatorname{tr}(gN)$ of valuation $a$ by the three scalar tests. Each has trace and determinant zero, so $g(I+p^bzN)$ sweeps the full progression. If $a=b$, lift the scalar to $\lambda$. For proposed trace $t$, put
$$x=\begin{pmatrix}\lambda&p^b\\(\lambda(t-\lambda)-\det g)/p^b&t-\lambda\end{pmatrix}.$$
The numerator is $\lambda(t-\operatorname{tr}g)-\det(g-\lambda I)$, divisible by $p^{2b}$. Thus $x$ has the prescribed reduction. Assemble locally.

## Limits

Requires the entire congruence fiber. Arbitrary determinant constraints in a smaller subgroup may couple primes. No higher-rank extension checked.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. The unipotent directions used here are unavailable in compact SU(2).
