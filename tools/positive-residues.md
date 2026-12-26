---
name: Detecting an entire family of poles with one positive vector
does: Turn a one-sided smoothed Gram estimate into simultaneous exclusion of zeros via residue signs.
use_when: The error transform has simple poles with entrywise nonnegative multiplicities after a common sign change.
kind: rigidity
field: Analytic number theory
status: conditional
checked: CHECKED by Codex for the all-ones reduction and the norm-twist exception to RS2
source: https://arxiv.org/pdf/2612.41354 · §§2.2–2.3, Theorem 3.3 and Proposition 3.5(b), pp. 8–9, 15–17
found: 2026-12-26
---

## Statement

**PROVED** in §3 for a matrix lower bound under the analytic inputs below. **CHECKED** strengthening of the sufficiency direction. One scalar lower bound per weight suffices even for nonreal zeros.

Take $m$ distinct unitary cuspidal representations $\pi_i$ of general linear groups over the rational adeles, $N$ the product of their conductors and $L_{ij}=L(s,\pi_i\times\pi_j^\vee)$. Assume the paper's Hypothesis 2.2 (archimedean shifts of nonnegative real part and reciprocal local roots of modulus at most one at primes dividing $N$). Require explicitly meromorphic continuation in $\Re s>1/2$ with **only** simple poles at $1$ for $i=j$, no others, and the usual absolutely convergent logarithmic derivatives for $\Re s>1$. At good primes set $v_{i,p,k}=\operatorname{tr}(A_p(\pi_i)^k)$ for the Satake matrix. Fix $1/2\le\Theta<1$. For each nonzero nonnegative $w\in C_c^\infty(-1,1)$ put $W(s)=\int w(u)e^{(s-1/2)u}du$. If for all sufficiently large $Y$ (depending on $w$)
$$\sum_{p\nmid N,\ k\ge1}\frac{\log p}{p^{k/2}}w(\log(p^k/Y))\left|\sum_i v_{i,p,k}\right|^2
\ge m W(1)Y^{1/2}-B_wY^{\Theta-1/2},$$
then no $L_{ij}$ vanishes in $\Re s>\Theta$. It suffices that the chosen $W$'s have no common zero there.

## Why it works

**CHECKED.** Subtract the right side, set $Y=e^x$ and integrate on a late half-line against $e^{-(s-1/2)x}$. A prime-power term yields $W(s)(p^k)^{-s}$ times its coefficient apart from entire initial-interval corrections. The main term cancels the pole of $-W(s)\sum_{ij}(L_{ij}^{(N)})'/L_{ij}^{(N)}$, omitting bad primes. The error contributes no pole in the open target half-plane. At any zero the residue is $-W(\rho)\sum_{ij}\operatorname{ord}_\rho L_{ij}$. Even for nonreal $\rho$ the orders are nonnegative integers with positive sum.

**CITED** Landau's theorem puts a finite convergence boundary of the nonnegative transform at a real singularity. Such a pole would tend to minus infinity from the right since $W$ is positive on the real line. Thus the transform is holomorphic throughout the target. Choose a weight detecting each proposed zero, for instance shrink a unit-mass bump to zero. The paper uses polarization after the real case. Positivity of the sum of orders makes that unnecessary.

## Limits

**CHECKED.** Pairwise nonisomorphism alone in Definition 2.1 is unsafe for (RS2) unless norm twists have been normalized away. For $1,|\cdot|^{it}$ with real $t\ne0$, the cross factors are $\zeta(s\pm it)$ by their Euler products, with extra poles at $1\mp it$. Check the pole divisor first. The prime estimate is a hypothesis. I did not audit the converse or the theta proposals.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), failed for generic spectral matrices.** A positive semidefinite residue $vv^*$ with $v=(1,-1)$ is invisible to the all-ones vector. One needs entrywise signs or a separating set of probes.
- **ARGUED · Generalized Riemann hypothesis for Rankin–Selberg products (2026-12-26), open application.** Seek the single squared-sum lower estimate at $\Theta=1/2$. A constant loss in its main term leaves a pole at one.
