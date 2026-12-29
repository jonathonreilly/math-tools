---
name: Finite positive squares for signed additive windows
does: Certify an energy lower bound on finite atomic data by truncating before the window limit and testing the dual on the entire frequency line.
use_when: A positive kernel has a divergent atomic diagonal but a finite collection of its squares might already separate the target.
kind: computation-to-proof
field: Additive number theory
status: conditional
checked: CHECKED the analytic reduction by hand. Lean 4.37.1 checked the integer inequalities for 277 intervals and the constants in work/FiniteDual.lean. No kernel proof of the analytic reduction or replay of the source certificate.
source: https://github.com/pxawtyy/math/blob/8cfa7f518609080d224b51427bc765d32bd3c69a/Erdos28/papers/paper11/paper11.pdf Theorem 1.3, §4 pp. 5–6, Lemma 1.2 pp. 2–4. The finite truncation, window estimates and certificate below are this audit's replacement for step 3 and the infinite test in step 4.
found: 2026-12-28
---

## Statement

CHECKED replacement lemma. Let $U\subseteq\mathbb N_0$ have a bounded number of ordered decompositions of each integer into two elements of $U$. Let $u_n$ be real, $|u_n|\le1_U(n)$. Take $Y=e^{\sqrt X}, Z=e^X$, $W=\log(Z/Y)$ and write $I=[Y,Z]$. Define
\[
 J_d(t)=\sum_{a-b=d}u_a u_b e^{-t(a+b)},\quad
 F(s)=\sum_{a\in I}u_a a^{-1/2-is},\quad S=|F|^2/W .
\]
Write $\int_* f=\int_{\mathbb R} f(s)\,ds/(2\pi)$. For $h_k=k+1/2$, $b_k(s)=2h_k/(h_k^2+s^2)$ and every **fixed** positive integer $N$,
\[
 \frac4W\int_{1/Z}^{1/Y}\sum_{d\ge1}J_d(t)^2\,dt
 \ \ge\ \frac12\sum_{k<N}\left(\int_* b_k S\right)^2-o(1)
 \qquad (X\to\infty).
\]
Here and below $k$ starts at zero. The order of limits matters.

CHECKED application under the stated analytic steps. Let $A=2A_0\cup(2A_1+1)$ with $A_i\subseteq\mathbb N_0$. Suppose every sufficiently large $m$ has exactly one representation $a+b=m$ with $a\in A_0,b\in A_1$, and the ordered representation count $r_A(2m)$ is eventually at most nine. For $E=\{m:r_A(2m)=0\}$ the argument below gives
\[
 \limsup_{\tau\downarrow0}\tau\sum_{m\in E}e^{-\tau m}
 \ >\ \frac{21}{1600}\ >\ \frac1{77}.
\]
This is a proposed hand proof with a kernel-checked numerical part. The paper's displayed infinite-window identification at fixed $X$ is not used.

## Why it works

**CHECKED · Window estimate.** Write $J_d^I$ for the restriction of both indices to $I$. Bounded representations imply $|U\cap[0,L]|\ll\sqrt{1+L}$ by counting pairs, hence $\sum_{a\in U}e^{-ta}\ll t^{-1/2}$ for $0<t\le1$. Parseval for the product of two generating functions on the circle gives the same squared norm for convolution and correlation. In particular, for positive weights on $U$ restricted to a pair of subsets $V,V'$ and damped by $e^{-tn}$, the squared correlation norm is at most
\[
 \sup_m r_U(m)\sum_{a\in V,b\in V'} e^{-2t(a+b)} .
\]
Indeed the convolution coefficients are $e^{-tm}$ times counts bounded by $\sup r_U$. Dominate absolute values first. For $J-J^I$ charge either index outside $I$. The squared norm over $d$ is $O(\sqrt{Y/t}+e^{-tZ}/t)$ throughout $[1/Z,1/Y]$, with integral $O(1)$. The full squared norm has integral $O(W)$, so replacing $J$ by $J^I$ costs $O(W^{-1/2})$ after normalization. Extend the inner integral to $0<t<\infty$. The two omitted integrals are $O(1)$ before normalization, using $O(Z)$ below $1/Z$ and $O(e^{-tY}/t)$ above $1/Y$. For the latter use $\sum_{a\in I\cap U}e^{-2ta}\le e^{-tY}\sum_{a\ge1,a\in U}e^{-ta}\ll e^{-tY}t^{-1/2}$, also for $t>1$.

For $d>0$ put $\nu_d=\sum_{a,b\in I,\,a-b=d}u_a u_b\delta_{(a+b)/d}$ and $\nu=W^{-1}\sum_{1\le d\le Z}\nu_d/d$. The extended expression is $W^{-1}\sum_{d\le Z} \|\nu_d\|_K^2/d$ for $K(p,q)=4/(p+q)$ by integrating the exponentials. This is a positive semidefinite kernel by its Laplace representation. Cauchy–Schwarz lower bounds the expression by $\|\nu\|_K^2/(\sum_{d\le Z}1/(Wd))$, with denominator $1+o(1)$. For $\Delta=\log(a/b)>0$, $d=2\sqrt{ab}\sinh(\Delta/2)$ and $(a+b)/d=\coth(\Delta/2)$. The kernel on two pairs after removing the square-root weights becomes $1/\sinh((\Delta+\Delta')/2)=2\sum_k e^{-h_k(\Delta+\Delta')}$. Thus
\[
 \|\nu\|_K^2=\tfrac12\sum_{k\ge0}\left(\int_*b_k S-\delta_X\right)^2,\qquad
 \delta_X=\frac1W\sum_{a\in I}u_a^2/a .
\]
The inverse transform of $b_k$ is $e^{-h_k|\Delta|}$. The two pair orientations give the factor $1/2$ after squaring. Drop all but the first $N$ squares. The full squared norm is bounded by the preceding estimates, and $\delta_X\ll Y^{-1/2}/W$ by dyadic summation. Removing $\delta_X$ now costs $o(1)$.

**CHECKED · Additive input.** Take $U=A_0\cup A_1$, $u=1_{A_0}-1_{A_1}$. The two same-set counts are bounded by the even counts at $2m,2m+2$, and the cross count is eventually one, so $r_U$ is bounded. The intersection is finite by swapping two large common elements. Put $f_j(z)=\sum_{a\in A_j} z^a$, $\mu(t)=2t\sum_j f_j(e^{-2t})^2$ and $H(t)=2t\sum_{m\in E}e^{-2tm}$. An overbar averages with $dt/(Wt)$ on $[1/Z,1/Y]$. For the signed convolution $r_u=u*u$,
\[
 2t J_0(t)^2=\mu(t)+2+o(1),\qquad
 2t\sum_m r_u(m)^2 e^{-2tm}\le 6\mu(t)-12+16 H(t)+o(1).
\]
For the first equality use $f_0f_1=(1-z)^{-1}+$ a polynomial, and the finite intersection. For the second let $s_m=[z^m](f_0^2+f_1^2)$, so $r_u(m)=s_m-2$ eventually. Replacing $s_m$ by $r_A(2m)$ in the first moment costs $O(t)$ since one term shifts by one. In the second moment compare $f_0^2+f_1^2$ and $f_0^2+zf_1^2$ at $z=e^{-t+i\theta}$ using Parseval. The absolute difference of squared moduli is bounded by $(1-e^{-2t})|f_1|^4+2|1-z||f_0f_1|^2$. Its circle average times $2t$ is $O(t+t\log(1/t))$ by bounded counts and the product identity. Away from $m\in A$ and finitely many exceptions, $r=r_A(2m)$ is even and at most eight, so $(r-2)(r-8)\le16\,1_E(m)$. The exceptions cost $O(\sqrt t)$ by sparsity. Expand the square to obtain the second bound.

Let $F_j$ denote the window transform with coefficients $1_{A_j}$, $R=\Re(F_0\overline{F_1})/W$, $\kappa(s)=\pi/\cosh(\pi s)$, and $K_{12}=\sum_{k<12} b_k$. Then
\[
 S\ge 4R_-,\qquad \int_*\kappa R=1+o(1),\qquad
 \bar\mu=2+\int_*\kappa S+o(1),\qquad \int_* K_{12} R\le2+o(1)
\]
where $R_-=\max(-R,0)$. The first is a scalar square. The inverse transform of $\kappa$ is $1/(2\cosh(\Delta/2))$ (CITED Fourier identity), so its pair weight is $1/(a+b)$. This equals integrating $2e^{-2t(a+b)}$ over $t>0$. Cutting both indices to $I$ and extending the time interval costs $O(1/W)$ in these averages by the same positive pair bounds used above. The product identity gives the cross average. For the last bound sum $e^{-h_k|\Delta|}$ over $k$, obtaining an upper pair weight $1/|a-b|$ after square-root normalization. All pairs here are off the diagonal for large $Y$. Each signed difference occurs at most once, since two occurrences would give a common large cross sum by exchange. Sum the two harmonic series through $Z$ and divide by $W$.

Parseval gives $\sum_m r_u(m)^2e^{-2tm}=J_0(t)^2+2\sum_{d>0}J_d(t)^2$. Combining now gives
\[
 16\bar H\ge4-5\int_*\kappa S+\tfrac12\sum_{k<N}(\int_*b_k S)^2-o(1).
\]

**CHECKED · Finite dual.** Take $N=4096$, $a=343/500$, $b=279/200$, $\lambda=15/4$, $\gamma_k=a+b h_k^2/(h_k^2+16)$. Define
\[
 G(s)=2\sum_{k<N}\frac{\gamma_k}{h_k^2+s^2},\qquad
 V=2\sum_{k<N}\gamma_k^2/h_k^2,\qquad
 P(s)=\lambda(K_{12}(s)-K_{12}(0)/\cosh(\pi s)).
\]
Linearize each half-square at $2\gamma_k/h_k$. The result is at least $2\int_*GS-V$. We have $P\ge0$ since $\cosh(\pi s)\ge1+4s^2$ and $K_{12}(s)\ge K_{12}(0)/(1+4s^2)$. The certificate below gives $4(2G-5\kappa)\ge P$. Thus $(2G-5\kappa)S+PR\ge0$. The two cross integrals yield
\[
 16\limsup_{\tau\downarrow0}\tau\sum_{m\in E}e^{-\tau m}
 \ge 4-V+\lambda K_{12}(0)/\pi-2\lambda>21/100 .
\]
The limsup dominates the moving averages because their largest time tends to zero.

**CHECKED · How to read the integer proof.** By evenness take $s\ge0$. Put $T(z)=\sum_{i=0}^5 z^{2i}/(2i)!$. On $[0,20]$ compare the decreasing functions
\[
 L(s)=16\sum_{k<64}\frac{\gamma_k}{h_k^2+s^2}
   +16(a+b)\frac{63}{4096}\left(1-\frac{65/4+s^2}{4096}\right),\qquad
 U(s)=\lambda K_{12}(s)+\frac{29.47}{T(3.14s)}.
\]
Here $8G\ge L$. For $k\ge64$ use $h_k^2=k(k+1)+1/4$, bound the two relative losses by $16/4096$ and $(1/4+s^2)/4096$, and telescope $\sum_{64\le k<4096}1/(k(k+1))=63/4096$. Likewise
$V\le 2\sum_{k<64}\gamma_k^2/h_k^2+2(a+b)^2(63/4096)$.
Using $3.14<\pi<355/113$ (CITED classical bounds), the checked constant $20\pi-\lambda K_{12}(0)<29.47$ makes $U$ an upper bound on $\lambda K_{12}+(20\pi-\lambda K_{12}(0))/\cosh(\pi s)$. The file work/FiniteDual.lean uses coordinates in units $10^{-4}$, rounds each summand down for $L$ and up for $U$ at scale $10^8$, and proves $L(\mathrm{right})>U(\mathrm{left})$ on 277 contiguous intervals. Its constants also bound $V$ and give $400 L(20)>541$. For $s\ge20$, $s^2G(s)$ is increasing, $s^2\lambda K_{12}\le540$, and $29.47s^2/\cosh(\pi s)<1$ using $\cosh(\pi s)\ge(3.14s)^4/24$. This proves the required global inequality.

## Limits

CHECKED. The full periodogram has infinite mass even for one atom. Dropping the diagonal before an infinite sum and dropping it after a fixed truncation have different consequences. The window estimate needs bounded representations of the dominating set. The certificate is specific to the stated coefficient 5. It does not address the paper's next regime. Lean verifies the rounded arithmetic only. The analytic proof and its translation into the checker remain subject to mathematical review.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Worth trying when a replica estimate is a sum of positive squares. Keep finitely many at fixed physical scales before taking a cutoff limit, and check the sign of the dual on the full remaining spectrum. A cutoff-dependent diagonal surviving even one retained coefficient kills this simplification. No positive Wilson decomposition with the required sign is established. Open.
- Erdős–Turán on additive bases (2026-12-28). CHECKED proposed repair for the eventual unique cross-sum subcase above. The first failure for general bases is the harmonic bound for cross differences.
