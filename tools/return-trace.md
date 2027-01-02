---
name: Charging two crossings in a thermal trace
does: Bounds the excited trace by two diagonal power traces and a quadratic price for off-diagonal leakage.
use_when: Coupled subspaces have different mode counts and a uniform worst-mode bound wastes the trace budget.
kind: decay-and-gaps
field: Transfer operators and matrix approximation
status: conditional
checked: CHECKED by Codex by hand. Lean 4.33.1 checked parity, scalar recurrence and comparisons in work/TraceTest.lean, work/BlockPolynomial.lean and work/WeakModes.lean.
source: https://arxiv.org/pdf/2612.41024v1 §III Prop. 3 pp. 3–4 and https://arxiv.org/pdf/2612.41085v1 Lemma 3.19 p. 13 as inspiration. New synthesis here, compare library open-slab-residual.
found: 2026-12-26
---

## Statement

**CHECKED** conditional test derived here. Neither paper states it. Let $K\ne0$ be a positive semidefinite compact self-adjoint operator with $K^m$ trace class, integer $m\ge2$. Write $\lambda_0\ge\lambda_1\ge\cdots$ with multiplicity. Choose a unit vector $v$ with $a=\langle v,Kv\rangle>0$. On $v^\perp=U\oplus W$ use the orthogonal compression of $K/a$, or the restriction of the positive residual
$$S=K/a-(Kv)(Kv)^*/a^2.$$
Call either resulting operator $R=\begin{pmatrix}B&C\\C^*&D\end{pmatrix}$. Use $\|\cdot\|_p$ for Schatten norms and $\|\cdot\|$ for the operator norm. Put $p=\|B\|_m$, $q=\|D\|_m$, $t=\|C\|_m$. The first bound uses only norms at the desired power,
$$
\sum_{i\ge1}(\lambda_i/\lambda_0)^m
\ \le\ \operatorname{Tr}R^m
\ \le\ \operatorname{tr}\begin{pmatrix}p&t\\t&q\end{pmatrix}^m
\ \le\ (p+q)^m .
$$
All three inputs may be replaced by upper bounds in the middle expression. For the last inequality use the actual norms or cap the crossing bound by $\sqrt{pq}$ for the chosen diagonal bounds. If $U$ has dimension $r$, one may use $t\le r^{1/m}\|C\|$.

An alternative may be cheaper when only a square integral and worst-mode bounds are available for the coupling. Assume $\|B\|\le b,\ \|D\|\le d,\ \|C\|\le c$ and $C$ Hilbert–Schmidt with $\|C\|_2^2\le F$. Then, for $M=\begin{pmatrix}b&c\\c&d\end{pmatrix}$,
$$
\sum_{i\ge1}(\lambda_i/\lambda_0)^m
\ \le\ \operatorname{Tr} B^m+\operatorname{Tr}D^m+
 F\,\frac{\operatorname{tr}M^m-b^m-d^m}{c^2}.
$$
Use zero mixed term when $c=0$. When $c>0$ the quotient is a polynomial with nonnegative coefficients. In particular a bound on the right does not require knowing the true top vector.

## Why it works

**CHECKED.** Codimension-one interlacing controls every excited eigenvalue by the corresponding eigenvalue of the compression, with $a\le\lambda_0$. For the residual, Cauchy–Schwarz in the $K$-form gives $S\ge0$, $Sv=0$. Excluding the single direction $Kv$ in min–max gives the same bound. Both choices are in Schatten class $S_m$ by compression and finite-rank perturbation.

Expand $\operatorname{Tr}R^m$ over all closed words of length $m$ on the two subspaces, with a marked starting position. The two constant words are exact. Every mixed word switches an even positive number $j$ of times. For $u,w$ diagonal steps in the respective blocks, Schatten Hölder on the $m$ factors bounds the absolute trace by $p^u q^w t^j$. Sum over the words to get the scalar matrix trace. Writing $X,Y$ for the two column groups of $R^{1/2}$ gives $B=X^*X$, $D=Y^*Y$, $C=X^*Y$. Thus $t\le\|X\|_{2m}\|Y\|_{2m}=\sqrt{pq}$. At this maximal crossing the scalar matrix has rank at most one, giving the last bound. Independently, the Schatten triangle inequality on $R=XX^*+YY^*$ gives the same last bound.

For the second version take any two switching factors in Hilbert–Schmidt norm and all others in operator norm. Cyclicity and the trace ideal inequality give at most $F c^{j-2} b^u d^w$. Summing these weights gives the displayed polynomial. Individual traces need no sign assumption. If both estimates are known one may use the lesser bound separately for each word.

**CHECKED implementation.** For an upper bound avoid subtracting nearby quantities. Start $A_0=H_0=L_0=Z_0=0$. Update all four simultaneously by
$$
\begin{aligned}
A_{n+1}&=bA_n+H_n,&H_{n+1}&=b^n+c^2 A_n+dH_n,\\
L_{n+1}&=bL_n+d^n+c^2 Z_n,&Z_{n+1}&=L_n+dZ_n .
\end{aligned}
$$
Then $M^n$ has rows $(b^n+c^2 A_n,cH_n)$ and $(cL_n,d^n+c^2 Z_n)$. The mixed term is $F(A_m+Z_m)$ for $c>0$. With an integer common scale $s$ for the three norm bounds, evaluate at $sb,sc,sd$ and divide the resulting coefficient by $s^{m-2}$. The recurrence uses nonnegative terms throughout.

**CHECKED sharp example.** Let $K=1\oplus(M\otimes I_{40})$, $v$ the first vector, $b=d=1/4$, $c=1/8$. Each pair has eigenvalues $3/8,1/8$. With $F=40/64$ the new bound is exact at $m=12$ and passes $1/3000$. The single estimate $\|R\|_2^2\|R\|^{10}$ at that same slab fails the threshold, even using the true norms. The comparison concerns that estimate alone. It does not improve every projection or grouping. [TraceTest](../work/2026-12-25/b24/TraceTest.lean) checks both integer comparisons, the four-rectangle arithmetic and the absence of one-switch words. [BlockPolynomial](../work/2026-12-25/b24/BlockPolynomial.lean) checks the scalar recurrence for all natural inputs and the scaled ratio implication below. The union of reported axioms is propext, Classical.choice and Quot.sound. Min–max, trace ideals and the analytic benchmark are hand arguments.

**CHECKED growing multiplicity.** Take the same $M$ and $v$, now $K_N=1\oplus M\oplus(M/N)^{\oplus N^4}$, $N\ge1$ integral. Group all first coordinates together and all second coordinates together. At $m=12$ the matrix of Schatten norms is $(1+N^{-8})^{1/12}M$. Its trace of the twelfth power equals the exact excited sum
$$
(1+N^{-8})(3^{12}+1)/8^{12}<1/3000 .
$$
In contrast $F=(1+N^2)/64$ with the original sharp $b,c,d$. The mixed term alone in the second version is $(1+N^2)(3^{12}+1-2\cdot 2^{12})/8^{12}$ and exceeds $1/3000$ for every $N\ge7$. [WeakModes](../work/2026-12-25/b24/WeakModes.lean) checks the cleared powers and comparisons. Thus the first estimate can handle a growing count of weak modes even when the square integral diverges.

## Limits

Both scalar estimates can align large singular directions that are actually disjoint. Without an estimate on both diagonal traces even zero coupling leaves arbitrarily many slow modes. This is distinct from assuming a compressed gap and a small discarded periodic mass. I have no uniform Wilson estimates for these inputs.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Open. For each of four successive axial doublings let the positive transfer be $T$ on the current transverse torus, $K=T^{\lfloor D/12\rfloor}$ with $D\ge12$, $m=12$. Use the same coupling on all shapes. Removing the leftover steps increases ratios at most to those in the bound. A right side at most $1/3000$ gives $2\log\operatorname{Tr}T^D-\log\operatorname{Tr}T^{2D}\le2/3000$ by dividing out the top powers. The telescoping weights $8,4,2,1$ give $1/100$. Require this with one fixed physical upper side on cofinally many periods and arbitrarily fine admissible meshes for each (LANE S1a).

  First take a gauge-invariant trial boundary and split a finite span of centered loop states from its orthogonal complement. A unit omitted probe with diagonal expectation $x$ in the discarded block costs at least $x^{12}$ by convexity. One such value above budget, or the sum for an orthonormal winding family, kills this choice. Test charged and neutral loops separately. A viable proof must suppress the slow spectrum using the particular nonabelian dynamics. No such step was obtained.

- CHECKED · Free abelian benchmark (2026-12-26) — failed, as required for a gap test. Take one transverse nonzero Gaussian mode on a periodic spatial side $2D$, $\omega=2\sin(\pi/(2D))$ from the nearest-neighbor difference. Its symmetric transfer kernel is $\exp(-(x-y)^2/2-\omega^2(x^2+y^2)/4)$ on real amplitudes. Put $u=1+\omega^2/2$, $z=\sqrt{u^2-1}$. Gaussian completion gives eigenfunctions $f(x)=e^{-zx^2/2}$ and $xf(x)$ with eigenvalues in ratio $(u+z)^{-1}$. The positive $f$ is top by the weighted Schur bound. The exponent $\log(u+z)=2\operatorname{arsinh}(\omega/2)\le\pi/D$. Thus one excited weight at time $D$ is at least $e^{-\pi}>1/81$ using $\pi<4$ and $e<3$. For normalized weights with sum $S$ and square sum $V$, $V\le S$ gives $\log(S^2/V)\ge\log(1+1/81)\ge1/82>1/100$. This already excludes the required bound on that rectangle, also with trace-class spectator factors. This calculation concerns a free transverse mode. It does not derive a spectrum for compact Wilson U(1).
