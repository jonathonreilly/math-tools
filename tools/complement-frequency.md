---
name: Preserving residue density in a determinant sum
does: Pass a periodic restriction on two columns through a Fourier expansion and a second moment with its full density factor.
use_when: A determinant is fixed, a complementary column runs on a progression and taking one global square root loses the period.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED the complement parametrization, Fourier selection, local square root and harmonic sum by hand. The estimate after eight differences and the prime theorem were not independently verified.
source: https://hexagonmath.org/2612.09689v1 §8 proposition on the determinant sum, §9 progression and bounds, §10 square for each input class, §11 constant mode
found: 2026-12-29
---

## Statement

PROVED. Let $Y\to\infty$, $L=Y^{1/24000}$, $M=YS$, $1\ll S\ll L^{1/2}$, $p_0\asymp M$ prime and $1\le |D|\ll L^2$, $1\le m\le L^{18}$ integers. On a region $\Omega\subset\mathbb R^4$ cut by a bounded number of open or closed half-spaces with integer normals of sup norm at most $L^4$, require $|v|\asymp LM$, $|w|\ll M$ for its columns. Let $W$ have period $m$ in each coordinate with normalized Fourier $\ell^1$ norm $Y^{o(1)}$ or less. Take four nonzero rational linear forms $\lambda_i$ in two variables, each with numerators and a common denominator bounded in modulus by $L^4$. The first two directions must be distinct from one another and from the last two. Use $|F_i|\le1$ supported on the integers in $(-p_0/2,p_0/2)$, zero at nonintegers. Regard these values as functions on $\mathbb F_{p_0}$, with $\|F_1\|_{U^3},\|F_2\|_{U^3}\le Y^{-1/2200}$. Here $\|F\|_{U^3}^8$ averages the product on $x+\omega\cdot h$ over uniform $x,h_1,h_2,h_3$, conjugating at odd vertices of $\{0,1\}^3$. Then
$$\left|\sum_{(v,w)\in\Omega\cap\mathbb Z^4,\ \det(v,w)=D} W(v,w)\prod_{i=1}^4 F_i(\lambda_i(v))\right|
\le Y^{2+o(1)}L^{-35/2}.$$

## Why it works

CHECKED. Take one Fourier character $e_m(A\cdot v+B\cdot w)$ with $e_m(t)=\exp(2\pi it/m)$. Write $v=cx$ with positive content $c\mid D$ and primitive $x$, $D_0=D/c$. At $a=x\bmod m$ choose $b(a)$ with $\det(a,b(a))=D_0\bmod m$. A complement $w_0$ of determinant $D_0$ with $x$ can always be moved to class $b(a)$ by adding an integer multiple of $x$. All complements have the form $w_0+jx$. Set $\theta=x\cdot w_0/|x|^2$. For a smooth compactly supported weight $f$ on the parallel coordinate, Poisson summation gives the exact identity
$$\sum_j e_m(B\cdot x\,j) f(\theta+j)=\sum_{h\equiv-B\cdot a\bmod m}\widehat f(h/m)e_m(h\theta),\qquad
\widehat f(t)=\int f(s)e^{-2\pi its}\,ds.$$
The prefactor from the original character is $e_m(cA\cdot a+B\cdot b(a))$. No $1/m$ remains.

PROVED mechanism. With $R=LM/c$, a prime $P\asymp Y^{0.48}$, changes of basis of denominator $P$ average over $\asymp P$ maps $g$ per input line modulo $P$. Each permutes the residues modulo $m$. For distinct intermediate lattices the phase difference reduces to $e_P(C/(XX'))$ on two independent nonzero linear coordinates with $C\ne0$. Eight differences bound the off-diagonal pair sums by $Y^{o(1)}N_*P^{-1/256}$, $N_*=R^2/(Pm^2)$. CITED antecedents for the changes of basis are given at the start of §10.

CHECKED. At a fixed input line **and** residue $a$, the sum of absolute coefficients is $\ll P^{-1}\sum_g|A_h(ga)|$ with $|A_h(a)|=1_{h+B\cdot a=0\bmod m}$ on unimodular classes, zero elsewhere. Thus the off-diagonal bound times the square of this quantity survives Cauchy with a linear factor after taking the root. Summing residues now restores $m^{-2}\sum_a|A_h(a)|$ in the main estimate. For each $a$, the sum of $\min(M/R,m/|h|)$ over allowed nonzero $|h|\le mL^{32}$ is $O(M/R+\log Y)$ by one progression and the harmonic series. This removes the period loss.

## Limits

A global square root may retain only the square root of the density. Equal intermediate lattices, the error from replacing the parallel coordinate and the zero Fourier mode need separate estimates. The two uniformity hypotheses enter the zero mode. The identity for $f$ alone gives no power saving.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use. The elementary center sectors are finite but there is no corresponding primitive determinant fiber and family of residue permutations for the Wilson integrand.
- Elliott–Halberstam conjecture (2026-12-29) · ARGUED. In a dispersion sum retaining a growing period, check that different changes of basis permute the congruence classes and cost uniformly little on coincident lattices. The powers in the statement cover a much smaller range. Open.
