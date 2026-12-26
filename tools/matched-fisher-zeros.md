---
name: A finite correction for unmatched Fisher zeros
does: Control a logarithmic difference at a target by its common low Taylor coefficients and a signed sum over interior zeros.
use_when: Two analytic partition functions share many zeros or have nearby zero sets, so deleting every zero from the domain is expensive.
kind: comparison
field: Complex analysis
status: claimed
checked: CHECKED by hand here using Blaschke factors and the finite Poisson identity. No Wilson zero data tested.
source: https://hexagonmath.org/2612.08259v1 §2 motivates the analytic continuation problem. This extension is derived here, outside the paper.
found: 2026-12-26
---

## Statement

**CHECKED here.** Let $F_1,F_2$ be holomorphic near the closed unit disc, with no zeros on the boundary or at $0,r$, $0<r<1$. Set $f_j=\alpha_j\log|F_j|$ with positive constant weights, and assume $f_1-f_2=O(|z|^m)$ near zero, integer $m\ge1$. Let $B$ be harmonic on the disc, continuous up to the boundary and majorizing both there. Give each interior zero $a$ signed weight $\nu_a=\alpha_1\mathrm{ord}_a F_1-\alpha_2\mathrm{ord}_a F_2$. Put
$$c=\frac{2r^m}{1+r^{2m}},\qquad w_k=\frac{r^k-r^{2m-k}}{1+r^{2m}}\quad (0\le k<m),$$
$$R(a)=\log\left|\frac{r-a}{1-\bar a r}\right|-w_0\log|a|
+\sum_{k=1}^{m-1}\frac{w_k}{k}\Re(a^{-k}-\bar a^k).$$
Then
$$\left|f_1(r)-f_2(r)-\sum_a\nu_a R(a)\right|
\le c\big(2B(r)-f_1(r)-f_2(r)\big).$$

## Why it works

**CHECKED.** Write $b_a(z)=\log|(z-a)/(1-\bar a z)|$. Remove each function's weighted sum of $b_a$ to get its harmonic part $H_j$, so $f_j\le H_j\le B$. On the boundary integrate $H_1-H_2$ with weight $P_r(\theta)(1-c\cos m\theta)$ against normalized angle. The Poisson coefficients $r^{|k|}$ show that this weight has modes $w_{|k|}$ for $|k|<m$ and zero otherwise. The discarded part is at most $c(2B(r)-H_1(r)-H_2(r))$ in absolute value by positivity.

Near zero $H_1-H_2$ agrees through degree $m-1$ with $-\sum\nu_a b_a$. The constant term of $b_a$ is $\log|a|$ and its degree-$k$ term is $-\Re((a^{-k}-\bar a^k)z^k)/k$. Thus the finite weighted boundary integral is determined by these local coefficients. Add the Blaschke terms back at $r$ to get the display. No continuation of the series at $a$ or beyond is used.

## Limits

A zero close to 0 can carry an exponentially large inverse power. Pair or cancel signed contributions **before** using absolute values. Common zeros with unequal normalized multiplicity leave a remainder. For an exact check take $F_1=1-(z/a)^m$, $F_2=1$, equal unit weights and $0<a<r$. The nonconstant inverse powers sum to zero by roots of unity. The error after subtracting the zero correction is $\log(1-(ar)^m)+(w_0-1)m\log a$, also obtained directly from the boundary filter.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. For a disc map $p$ taking $0,r$ to $0,\beta$ use $F_1=Z_D\circ p,F_2=Z_{2D}\circ p$, weights $16,1$ and $m=4D$ by winding-minors. The new quantity is the sum over the mismatch of multiplicities, with no need for a zero-free disc. First kill test is an isolated unmatched interior zero well inside $|z|=r$ after symmetry grouping. Its inverse powers may exhaust any bound using separate absolute values. An upper bound on the signed sum is open. This does not establish that pairing is easier than the seed.

  **CHECKED finite version.** For $\beta>0$, $D\ge4$, choose $2\beta<L<3\beta$ with no zero of either partition function on the circle of radius $L$. Put $p(z)=Lz$, $r=\beta/L$ and let $S_m$ denote the displayed sum for these functions, so a physical zero $\zeta$ contributes at $a=\zeta/L$. For **any** $1\le m\le4D$ one has
  $$|\Phi_D(\beta)-S_m|\le2688\,\beta D^4\,2^{-m}.$$
  In fact $B=16D^4\cdot12L$ suffices by the plaquette range. At the target both weighted logs are at least $-16D^4\cdot6\beta$ by Jensen. Use $c\le 2^{1-m}$. CITED Jensen's zero-counting formula at radius $6\beta$ bounds the number of physical zeros of $Z_j$ inside $L$ by $72\beta j^4/\log 2$, counting multiplicities, since $Z_j(0)=1$. One may approach the outer radius from above to avoid boundary zeros.

  **CHECKED conditioning test.** For $1\le k<m$ the combined moment
  $$\left|\sum_a\nu_a(a^{-k}-\bar a^k)/k\right|\le4B.$$
  It is the modulus of the degree-$k$ coefficient of an analytic function with real part $H_1-H_2$. Each $B-H_j$ is positive or zero with value at zero at most $B$ since $H_j(0)\ge f_j(0)=0$. Use the coefficient bound for positive real part on each. Individual inverse powers need not respect this bound. For fixed absolute error $\epsilon$, take $m=\max(1,\lceil\log_2(2688\beta D^4/\epsilon)\rceil)$ whenever $m\le4D$. This needs far fewer moments than $4D$ along logarithmic coupling. The logarithmic terms still involve the entire interior zero list. A large numerical cancellation without a certified error bound would give no evidence for the required inequality.
