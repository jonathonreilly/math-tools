---
name: Filtering the open-slab residual
does: Bound the doubling error from a connected slab kernel and reject poor boundary vectors by three open moments.
use_when: The vacuum is unknown and a large number of weak modes can overwhelm a Hilbert–Schmidt estimate.
kind: decay-and-gaps
field: Positive transfer operators
status: conditional
checked: Codex derived filtering, rejection and the fourth-moment comparison by hand. Lean 4.33.1 checked the scalar tests and numerical separation. Wilson estimates remain open.
source: https://hexagonmath.org/2612.07573v1 §2 inspired the companion fourth-tree bound only. Extends the library open-slab-residual entry, whose inspiration was https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cap-selected-amplitudes-and-triangle-chords-for-honeycomb-walks-September-26-2026/build/sections/physical-amplitude.tex#L155-L204
found: 2026-12-28
---

## Statement

CITED — The library's earlier test uses an open slab with a rank-one term removed. CHECKED — Here is a version with filtering and a fourth-trace option. Neither source paper asserts this transfer theorem.

Let $T\ne0$ be compact, positive semidefinite and self-adjoint on a separable Hilbert space. For integers $D\ge2l$, $l\ge1$, put $Y=T^l$, $n=\lfloor D/l\rfloor$. Assume $\operatorname{Tr}T^D<\infty$. Take a unit vector $f$ with $\langle f,Yf\rangle>0$. For integers $j\ge0$ define
$$f_j=Y^j f/\|Y^j f\|,\quad c_j=\langle f_j,Yf_j\rangle,\quad
S_j=Y-\frac{(Yf_j)(Yf_j)^*}{c_j},\quad R_j=S_j/c_{j+1}.$$
Use the next Rayleigh quotient for the denominator. Let $q_j=\|R_j\|_{\rm op}$, $h_j=\|R_j\|_2^2$, where subscripts on norms denote Schatten classes. With $r_i=\lambda_i(T)/\lambda_1(T)$ in decreasing order and with multiplicity, define $\tau_D=\sum_{i\ge2} r_i^D$.

- If $Y\in S^2$, then $\tau_D\le h_j q_j^{n-2}$ with $0^0=1$.
- If $Y\in S^4$ and $n\ge4$, then $\tau_D\le\operatorname{Tr}R_j^4\,q_j^{n-4}$. One can replace this trace by the upper bound $U_j$ of the [binary tree](fourth-tree.md). This estimate also works with $l=D/4$ by spectral calculus, without divisibility, taking $n=4$.
- Every ordered eigenvalue of $R_j$ is nonnegative and nonincreasing in $j$. Both exact upper bounds improve weakly with filtering. The chosen tree's upper bound need not share this property.
- The periodic defect satisfies $0\le 2\log\operatorname{Tr}T^D-\log\operatorname{Tr}T^{2D}\le2\log(1+\tau_D)\le2\tau_D$.

CHECKED — For $m_k=\langle f,Y^k f\rangle$ write $(s,a,b,d)=(m_{2j},m_{2j+1},m_{2j+2},m_{2j+3})$. If $sb>a^2$, then
$$q_j\ \ge\ \frac{sb(ad-b^2)}{ad(sb-a^2)}\ \ge\ 1-\frac{b^2}{ad}.$$
In particular $2ad\ge3b^2$ forces $\operatorname{Tr}R_j^4\ge1/81$. Detection requires only three open moments. The full fraction gives a tighter test when $s$ is known.

## Why it works

CHECKED — Let $g_j=Y^{1/2} f_j/\sqrt{c_j}$ and $P_j$ project onto $g_j^\perp$. The positive spectra of $S_j$ and $P_j Y P_j$ coincide by comparing $A^*A$ and $AA^*$ for $A=P_jY^{1/2}$. Interlacing gives $\lambda_{i+1}(Y)\le\lambda_i(S_j)$, and $c_{j+1}\le\|Y\|$. Thus $r_{i+1}^D\le r_{i+1}^{ln}\le\lambda_i(R_j)^n$. Sum using two or four factors in trace and the others in norm. Factor out the largest eigenvalue in both periodic traces for the logarithmic bound.

CHECKED — Multiplication by $Y$ weakly increases the Rayleigh quotient of any $v$ with $Yv\ne0$. If the old quotient is $z$, integrate $(t-z)^2(t+z)\ge0$ against its spectral measure. Hence $c_{j+1}\ge c_j$. Also $g_{j+1}$ is proportional to $Yg_j$. Any subspace of $g_{j+1}^\perp$ on which all Rayleigh quotients are at least $t>0$ maps injectively under $Y$ into $g_j^\perp$ with the same lower bound. Apply min–max and divide by the nondecreasing denominator.

CHECKED — Since $R_j f_j=0$, use $(Y-a/s) f_j$ in its Rayleigh quotient. The squared norm is $(sb-a^2)/s^2$. The $S_j$ quadratic form is $(ad-b^2)/(as)$, and $c_{j+1}=d/b$. Cauchy–Schwarz gives $ad\ge b^2$. In the exceptional case $sb=a^2$, $f_j$ is an eigenvector and $ad=b^2>0$, so the three-moment rejection hypothesis cannot hold. If one instead divides $S_j$ by $c_j$, the lower bound is $s^2(ad-b^2)/(a^2(sb-a^2))$. Then $4ad\ge5b^2$ forces norm at least one by completing the square $(sb-2a^2)^2$.

CHECKED — Quantitative overlap check when $D=4l$. Rescale $Y$ to norm one. Let its eigenvalues be $1=t_1\ge t_2\ge\cdots$, with $w_i=|\langle e_i,f\rangle|^2$ in an eigenbasis including the kernel. If $w_1>0$ set $E_j=\sum_{i>1}w_i t_i^{2j}/w_1$, taking $0^0=1$. Then
$$\tau_D\le\operatorname{Tr}R_j^4\le(1+E_j)^8\tau_D.$$
Indeed $1/c_{j+1}\le1/c_j\le1+E_j$, and $\|P_j e_1\|^2\le\sum_{i>1}w_i t_i^{2j+1}/w_1\le t_2 E_j$. The compression of $e_1 e_1^*$ costs exactly $\|P_j e_1\|^2$ in $S^4$ and the rest costs at most $\tau_D^{1/4}$. Use $t_2\le\tau_D^{1/4}$ and the triangle inequality. In dimension one take $t_2=0$. For a simple top eigenvalue and positive overlap the trace tends to $\tau_D$.

CITED, CHECKED — The original endpoint implementation remains available. At $j=0$, $c_1^2 h_0=\operatorname{Tr}Y^2-2m_3/m_1+(m_2/m_1)^2$. To avoid subtraction for a real nonnegative symmetric Hilbert–Schmidt kernel on a probability space $(X,\mu)$, take $f=1$, $r=Y1/m_1>0$ a.e., $B=\int r^2d\mu$, $d\pi=r^2d\mu/B$ and
$$E(x,y)=Y(x,y)/(m_1 r(x)r(y))-1,\quad A=1+\int E\,d\pi\,d\pi.$$
Conjugate by the unitary $v\mapsto rv/\sqrt B$ from $L^2(\pi)$ to $L^2(\mu)$. The transformed kernels of $Y/(m_1 B)$ and $S_0/(m_1 B)$ are $1+E$ and $E$. Thus $E$ is positive semidefinite as an operator, $A=c_1/(m_1B)\ge1$, $q_0=\|E\|_{\rm op}/A$ and $h_0=\int E^2\,d\pi\,d\pi/A^2$. For real unit $v$ with $rv\in L^2(r\,d\mu)$ and $p=Y\,d\mu\,d\mu/m_1$,
$$0\le \frac{\operatorname{Cov}_p(r(X)v(X),r(Y')v(Y'))}{B^2 A}=\langle v,Ev\rangle_\pi/A\le q_0,$$
where $(X,Y')$ has law $p$. The sum of the squares of these quotients on an orthonormal family is at most $h_0$ by Bessel.

## Limits

CHECKED — A trial orthogonal to the top space misses it forever and costs at least one in norm. For $Y=I_2$ every trial leaves another eigenvalue one even though the three-moment test is silent. A rejection rules out the chosen bound at this depth. It gives no lower bound on the true tail. Filtering increases the length required for the open moments.

CHECKED — [Pivot.lean](../work/Pivot.lean) and [Slab.lean](../work/Slab.lean) check scalar identities for tilt and projection, the two rejection comparisons and numerical margins. See [first receipt](../work/pivot03.log) and [second receipt](../work/slab01.log). The spectral and integral arguments, tensor expansions and physical identification are by hand.

## Tried on

- Independent two-state sites (2026-12-28) — CHECKED, worked. For $N=2^m$, $m\ge5$, take $T=\operatorname{diag}(1,1/2)^{\otimes N}$, $D=4m$, $Y=T^m$, $f=((1,1)/\sqrt2)^{\otimes N}$. Put $u=1/N$. Then $m_k=((1+u^k)/2)^N$. At $j=0$,
$$\frac{ad}{b^2}=\left(1+\frac{u(1-u)^2}{(1+u^2)^2}\right)^N\ge 1+\frac{(1-u)^2}{(1+u^2)^2}>\frac32.$$
  The flat trial fails even with the next Rayleigh quotient, despite $\tau_D=(1+N^{-4})^N-1\le2/N^3$. One filter gives $E_1=(1+N^{-2})^N-1\le1/(N-1)$. Dominate the binomial series by geometric series for both bounds. Hence even the tree cost $U_1\le3(N/(N-1))^8/N^3<1/3000$.
- Many weak modes (2026-12-28) — CHECKED. Take $D=4$, $l=1$, $Y$ diagonal with top one, one mode $1/10$ and $10^{12}$ modes $10^{-4}$, and $f=e_1$. Then $h_0q_0^2>100$, yet $\operatorname{Tr}R_0^4=1/5000$ and every tree gives $U_0\le3/10000<1/3000$. In contrast, $M$ identical residual modes of size $t$ cost exactly $Mt^n$ in either exact test when $D=nl$.
- Yang–Mills (2026-12-28) — ARGUED, open. For $4\mid D$ take $l=D/4$ on each shape and start with the Haar constant. First test $2m_1m_3\ge3m_2^2$, then $2m_3m_5\ge3m_4^2$ for one filter, using all boundary factors of the same transfer. A rejection excludes even spending the entire four-axis budget on this trial at that depth. Alternatively at $D\ge16$, $l=\lfloor D/16\rfloor$, the earlier $q_j\le1/2,\ h_j\le4$ suffice since $4/2^{14}<1/3000$. Try unit winding loops and centered neutral plaquettes in the covariance test. At $\beta=0$ the constant kernel gives zero residual. No positive-coupling Wilson estimate follows from this check.
