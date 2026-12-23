---
name: One-sided overlap amplification for ratio kernels
does: Turn an averaged trace moment into a bound for a particular interval pair using simultaneous dilations.
use_when: The kernel has a diagonal symmetry and only one orbit of supports has small overlap.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED the divisor argument and explicit frame factor by hand
source: https://hexagonmath.org/2612.05833v1 §2.5 pp. 11–12, following (7)
found: 2026-12-22
---

## Statement

PROVED in §2.5. CHECKED quantitative form. On a finite set let $u,v$ be unit vectors and $K$ a matrix. Suppose $L$ pairs of unit vectors $u_l,v_l$ preserve $\langle u_l,Kv_l\rangle=\alpha=\langle u,Kv\rangle$, and no point belongs to more than $B$ supports of the $v_l$. For nonnegative diagonal windows $D_x,E_y$ assume at least $M>0$ window pairs per $l$ are $\ge c>0$ respectively on these two supports. Put $P_{xy}=D_x^{1/2}KE_y^{1/2}$. For any positive integer $k$,
$$LM|\alpha|^{2k}\le c^{-2k}B\sum_{x,y}\operatorname{tr}((P_{xy}^*P_{xy})^k).$$

For $K(m,n)=F(m/n)$ on residues modulo $q$ with unit columns, take simultaneous unit dilations $1\le l\le R<q$. For input support in a translated interval of length $J$ with $R^2J\le q$, one may take $B=q^{o(1)}$ as $q\to\infty$.

## Why it works

Invert square roots only on the selected supports. Cauchy and Jensen give $|\alpha|^{2k}\le c^{-(2k-1)}\langle w_l,(P^*P)^kw_l\rangle$ for $w_l=E_y^{-1/2}v_l$. The sum of their rank-one operators is bounded by $(B/c)I$ by support overlap. Sum over admissible windows.

For an input interval $b+j$, choose $1\le d\le R$ with $a\equiv db\bmod q$, $|a|\le q/R$ by pigeonholing. At any covered unit $z$, $l(a+dj)\equiv dz$ is nonzero modulo $q$ and has absolute value at most $2q$. There are at most five integer lifts and each has subpolynomially many divisors. No invertibility of $d$ is needed.

## Limits

At a nonunit such as zero the overlap can equal the whole family. The saving also requires a strong averaged moment. I did not verify (7), including the sheaf and prime-power estimates, or the nonvanishing application.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Open as a test for boundary data with many symmetry translates. Check the overlap after passing to gauge-invariant states. If all translates represent the same vector, the frame bound grows like the orbit and the gain disappears. Other target is nonvanishing of Dirichlet L-functions at the central point.
