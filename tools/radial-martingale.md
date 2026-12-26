---
name: Radial sampling of a product martingale with bounded Green potential
does: Realize finitely many successive conditional averages and nonnegative weights on one disk with a depth-independent potential error.
use_when: A sharp martingale example needs analytic realization and a pointwise budget at every scale.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex for Fourier separation, the geometric budget and the order of limits
source: https://arxiv.org/pdf/2612.41378 · §§3.4–6, (4)–(14), pp. 7–16
found: 2026-12-26
---

## Statement

**PROVED.** On $n\ge1$ independent uniform circles take trigonometric polynomials $A,P$ of degree at most $N\ge1$, $0\le A\le1$, $\mathbb EA=p\in(0,1)$, $\mathbb EP=1$. Take $P$ real or with only nonnegative frequencies. Set $h=1-p$, $w_j=h$ for $0\le j<n$, $w_n=1$. Using subscripts for independent coordinates put
$$U_j=1+\sum_{k=1}^j(P_k-1)\prod_{i<k}A_iP_i,\qquad d_j=w_j\prod_{i\le j} A_i.$$
For integer $L>5N$ substitute $\theta_i=L^i\theta$ (operator $D_L$). Let $g$ be the Poisson extension of $D_LU_n$, $s_j=L^{-j-1/2}$, $r_j=e^{-s_j}$. Give the circle $r_j$ mass density $(D_Ld_j)/s_j$ against $d\theta/(2\pi)$, and call their sum $\alpha$. Then $g$ is harmonic or analytic respectively and
$$\|g^*\|_2^2=\mathbb E|U_n|^2,\quad
\left|\int |g(z)|^2\log(1/|z|)\,d\alpha-\sum_j\mathbb E d_j|U_j|^2\right|
\le2C^2(4N/\sqrt L+e^{-\sqrt L/2}),$$
where $C$ is one plus the total absolute Fourier coefficient mass of the increments. For $G(z,w)=\log|(1-\bar w z)/(z-w)|$,
$$G\alpha(0)=1,\quad \sup G\alpha\le1+h/(L-1)+2p/(\exp((1-1/L)\sqrt L)-1).$$

## Why it works

**CHECKED.** No nonzero frequency vector with individual degrees at most $5N$ collapses to zero by successive reduction modulo $L$. The last active frequency determines sign and gives magnitude between $L^k/2$ and $4NL^k$ on increment $k$. Radial evaluation damps by $e^{-s_j|\ell|}$, selecting increments through $j$.

A source at log radius $s$ acts at $t$ by integrating the Poisson semigroup from $|t-s|$ to $t+s$ divided by $2s$. At $t=s_j$ inner sources cost at most $h/(L-1)$, the current one at most $w_j$. For $i>j$, discard the first $j$ factors of $D_Ld_i$ to majorize it by a fast periodic function of mean $w_i p^{i-j}$. Its kernel averages are bounded by the mean times $1+2/(e^{(1-1/L)\sqrt L}-1)$. These means sum to $p$ if $j<n$, zero otherwise. Use the maximum principle between circles.

## Limits

Only the potential error is uniform in depth. $C$ may be enormous. The paper smooths a continuation indicator $Y$ of mean $p$ and the harmonic multiplier $(1+Y)/(1+p)$ or the analytic outer multiplier with squared modulus $e^{Y-p}$ and center one. Exit paths keep their last multiplier. Let $L$ grow first, then approximation degree, then depth, then $h\downarrow0$. At fixed depth the sharpness quotient tends to one as $h$ shrinks. I did not audit the final smooth-density regularization.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), stress test.** Try the stopped product against a claim that bounded conditional scale budgets control a weighted square with constant one. The harmonic construction approaches four, the analytic one $e$. This defeats a universal constant-one argument of that form. There is no identification with the Wilson scale process.
