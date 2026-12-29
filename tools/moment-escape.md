---
name: Moment determinants for imaginary-time escape
does: Certify and bound escape from a Krylov subspace at every nonzero real time using finitely many moments.
use_when: A sparse shortest-path minor of powers is easier to control than a minor of the exponential.
kind: bound
field: Quantum spin chains
status: proved
checked: CHECKED by Codex (expanding the evaluation determinant at the upper spectral edge and deriving the bound for arbitrary order). The sector application was checked only at the stated rows.
source: https://hexagonmath.org/2612.07492v1 §§4.1–4.4 and Appendix F, normalized Krylov conditioning
found: 2026-12-27
---

## Statement

PROVED for $m=2$ in the source, with $e^{-4|\tau|B}$ in its quantitative estimate. CHECKED stronger version by hand. Let $H$ be a finite Hermitian matrix with spectrum in $[-B,B]$, $B>0$, $u$ unit, and $G_j$ the Gram matrix of $u,Hu,\ldots,H^{j-1}u$. Suppose $\det G_{2m}>0$ for an integer $m\ge1$. Let $P$ project onto $K_m=\operatorname{span}\{H^iu:0\le i<m\}$. For real $\tau\ne0$, $t=|\tau|$,
$$
\sigma_{\min}\left((I-P)e^{-\tau H}|_{K_m}\right)\ \ge\
\frac{t^{m^2}e^{-mtB}}{\sinh(tB)^{m-1}}
\left(\prod_{i=0}^{m-1}\frac{i!}{(m+i)!}\right)
\frac{\sqrt{\det G_{2m}}}{\det G_m}.
$$
In particular the numerator prefactor at $m=2$ is $t^4e^{-2tB}/12$. Any nonzero vector in the subspace has nonzero escape. No assumption of distinct eigenvalues off the spectral support of $u$ is needed.

## Why it works

PROVED idea. On the spectral support a returning vector would give $p(x)=e^{\tau x}q(x)$ for polynomials of degree below $m$ on at least $2m$ points. Take real and imaginary parts separately. Rolle applied $m$ times forces $(\partial_x+\tau)^m q$ to have at least $m$ zeros. This operator is triangular with nonzero diagonal, so $q=p=0$.

CHECKED quantitative derivation. Replace $H$ by $-H$ if needed. In the spectral measure of $u$ write $X=[1,x,\ldots,x^{m-1}]$, $Y=e^{-tx}X$, and $G=\operatorname{Gram}(X,Y)$. Schur complementation and the **input** metric $G_m$ give $\prod_{j=1}^m\sigma_j=\sqrt{\det G}/\det G_m$. Also every singular value is at most $\sinh(tB)$ by subtracting $\cosh(tB)I$ from the exponential before projecting.

For each choice of $2m$ nodes put $z=B-x\ge0$, sort by $z$ and use absolute determinants. Changing polynomial columns to powers of $z$ costs a factor of modulus one in each block. The exponential columns now carry the common factor $e^{-tB}$ each. Expand $z^je^{tz}$ by powers. The first $m$ degrees are occupied by $X$. For remaining degrees $m\le k_1<\cdots<k_m$ the coefficient of the corresponding alternant is
$$
t^{\sum_i k_i-m(m-1)/2}
\det[1/(k_i-j)!]_{1\le i\le m,\ 0\le j<m}
=t^{\sum_i k_i-m(m-1)/2}
\frac{\prod_{i<l}(k_l-k_i)}{\prod_i k_i!}.
$$
This follows by taking falling factorials as monic polynomials. All ordered monomial alternants are nonnegative here. For positive distinct nodes a nonzero sum of $k$ distinct powers has at most $k-1$ positive zeros by dividing by the lowest power and differentiating inductively. The sign is positive by sending the largest node to infinity and inducting on the size. Continuity includes zero and repetitions. Truncate the series and pass to the limit. Keeping $m,\ldots,2m-1$ gives the displayed prefactor times the ordinary Vandermonde. Squaring and summing with the spectral weights by Cauchy–Binet gives the bound on $\det G$ and hence the result.

PROVED application. On an even periodic spin chain $N\ge48$ in occupation three, take nearest-neighbour hard-core hopping $-t_0$ with $t_0>0$ and energy $V\in\mathbb R$ per adjacent occupied pair. Drop a scalar chemical potential. Write $A,B',C$ for translates of shapes $012,013,023$, and use normalized orbit sums with phases $e^{ikx}$. At $k=0,\pi$ put $s=e^{ik}$. The shapes fitting in four sites split by reflection into the plane spanned by $A_k,B'_k+sC_k$ and the line $B'_k-sC_k$. The plane is $K_2(A_k)$ since $HA_k=2VA_k-t_0(B'_k+sC_k)$. Rows $012,013,014,015$ on the four moment columns give diagonal $1,-t_0,t_0^2,-t_0^3$ in an upper triangular matrix by minimal span growth. Hence $\det G_4\ge t_0^{12}$. The odd line leaks to the difference of shapes $014,034$, so cannot be an eigenline. The two momenta together see squared norm $2\|v\|^2/N$ for a vector supported on a **single** four-site interval, by the sum and difference of its two consecutive-triple coefficients. This proves escape outside the span of *all* four-site intervals.

## Limits

CHECKED. The moment criterion fails with fewer than $2m$ supported points by dimension when $\dim K_m=m$. The bound deteriorates for small spectral weights and large $tB$, and the two-momentum argument costs $\sqrt{2/N}$. Imaginary $\tau$ permits recurrence. The stronger factor and higher orders above are independent hand extensions, with no Lean certification.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, open as a diagnostic. Try a gauge-invariant loop vector and Krylov basis for a bounded transfer-derived operator. Check the normalized moment determinant as the mesh shrinks and the cost of projecting to the chosen symmetry sectors. Collapse kills this numerical lower bound. Even positive escape says nothing by itself about all unseen low modes.
- Spin-one Haldane gap (2026-12-27). ARGUED, untested as a witness of leakage from a proposed low-energy subspace. A uniform statement needs control of the complement and of the energy window.
