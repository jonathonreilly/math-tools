# Which character cancellations survive the Wilson measure?

**ARGUED · 2026-12-26 · hand derivation by the scan author, unreviewed.** The prompt for this experiment was the exact matching of shifted series in [Kim and collaborators, Appendix D](https://arxiv.org/pdf/2612.40498v1#page=46). That article contains no lattice estimate. I do not claim priority. Section 2 gives a joint exponential moment bound. Section 4 uses it to remove a class of high-energy sets from the pressure comparison, with a vanishing error. None of the bounds controls the remaining pressure.

## 1. Choose the neighboring spins before taking absolute values

Use SU(2) Haar probability and $x=\frac12\operatorname{Re}\operatorname{tr}U=\cos t$. The dimension-$n$ normalized character is $f_n(x)=\sin(nt)/(n\sin t)$, continuously extended to the endpoints. The eigenvalues on the symmetric power give this finite geometric sum. The class density is $(2/\pi)\sin^2t\,dt$ on $[0,\pi]$ by slicing the unit three-sphere. Set
\[
 (\mathcal D f)_n=(f_{n-1}-f_{n+1})/n,\qquad
 (Mf)_n=((n-1)f_{n-1}+(n+1)f_{n+1})/(2n).
\]
Take $n\ge2$ for either operation here. On the character sequence $Mf=xf$. On arbitrary sequences $[\mathcal D,M]=-\mathcal D^2/2$ for $n\ge3$ by expansion.

For $b>0$ let $a(b)=\int e^{-b(1-x)}\,dU$. Let $q_n(b)$ be the average of $f_n$ under this weight normalized by $a(b)$. Define $I_n(b)=\sum_{k\ge0}(b/2)^{2k+n}/(k!(n+k)!)$ for $n\ge0$. Expanding the two exponentials with exponents $be^{\pm it}/2$ gives the cosine coefficients. Subtraction of the two neighboring series gives $I_{n-1}-I_{n+1}=2nI_n/b$. Consequently
\[
 a(b)q_n(b)= e^{-b}(I_{n-1}-I_{n+1})/n=2e^{-b} I_n(b)/b,\qquad
 (\mathcal D^r q)_n=(2/b)^r q_n\quad(n\ge r+1).
\]
The exact factor persists with polynomial insertions in a controlled form. Write $\langle\cdot\rangle_b$ for that one-face law. Differentiate the unnormalized equality with $e^{bx}$ instead of $e^{-b(1-x)}$ exactly $m$ times, for integers $m,r\ge0$ and $n\ge r+1$. The domain is compact. With $(r)_j=r(r+1)\cdots(r+j-1)$ and $(r)_0=1$,
\[
 \langle x^m(\mathcal D^r f)_n\rangle_b=
 (2/b)^r\sum_{j=0}^m {m\choose j}(-1/b)^j(r)_j
                 \langle x^{m-j}f_n\rangle_b .
\]
For example one fundamental multiplication at $r=1$ gives $(2/b)(\langle x f_n\rangle_b-q_n/b)$. The lower powers would be missed by treating the operations as commuting. The one-face law alone cannot describe a Wilson lattice.

## 2. Joint exponential moments on the periodic lattice

Take a four-dimensional periodic cubic lattice of integer side $D\ge3$, Haar probability on each directed positive link, reverse links interpreted by inversion, one weight $e^{-\beta d_p}$ per geometric plaquette, $\beta>0$, $x_p=\frac12\operatorname{Re}\operatorname{tr}U_p$, $d_p=1-x_p$. Write $E$ for the resulting normalized expectation. For an arbitrary set $S$ of distinct plaquettes and $0\le\theta_p<1/2$ I get
\[
 E\exp\left(\beta\sum_{p\in S}\theta_p d_p\right)
 \le\prod_{p\in S}(1-2\theta_p)^{-3/4}.                         \tag{1}
\]
If all faces contain a common coordinate direction, the right side can be replaced by $\prod(1-\theta_p)^{-3/2}$ for $0\le\theta_p<1$.

**Single-link order.** The integral operator $C_b$ with kernel $e^{-b(1-x(UV^{-1}))}$ has eigenvalues $a(b)q_n(b)$ on the degree $n-1$ matrix coefficients, by central convolution. CITED here are the Peter–Weyl decomposition and Schur orthogonality. Since $q_n=I_n/I_1$, it is nonnegative, at most one, and increasing in the weak sense. To see monotonicity, factor into $I_{j+1}/I_j$, $1\le j<n$. Each ratio is $(\log(b^{-j} I_j))'$ by the series. Up to a positive constant, $b^{-j}I_j$ is
\[
 \int_{-1}^1 e^{bx}(1-x^2)^{j-1/2}dx .
\]
Indeed odd powers integrate to zero and successive even moments have ratio $(2k+1)/(2k+2j+2)$ by integration by parts, giving exactly the series ratios. The derivative of the log derivative is a variance. Hence $0\le C_c\le [a(c)/a(b)] C_b$ in quadratic-form order when $0<c\le b$. Also
\[
 b^{3/2}a(b)=(2/\pi)\int_0^{2b}e^{-u}\sqrt{u(2-u/b)}\,du
\]
is increasing, so $a(c)/a(b)\le (b/c)^{3/2}$. The scalar ratio is essential since the partition functions here are unnormalized.

**A whole time slice.** Choose the common direction as time. On the space of spatial link configurations $U$ of one slice let $P$ average over vertex gauge transformations, and $B$ multiply by the square root of the product of the spatial plaquette weights on that slice. Both are the same at every time. At step $t$ set $c_{t,e}=\beta(1-\theta_p)$ for the temporal face above spatial link $e$ if marked and $\beta$ otherwise. Write
\[
 T_t=B\left(\bigotimes_e C_{c_{t,e}}\right)P B,\qquad
 T=B\left(\bigotimes_e C_\beta\right)P B .
\]
To see the projection, for spatial configurations $U,V$ on consecutive slices and vertical links $h_v$, the face above $e=(v,w)$ contributes the kernel at $(U_e,h_v V_e h_w^{-1})$ up to cyclic order and inversion. Integrating all $h_v$ gives $P$. Integration over the last-to-first links is included, so the perturbed partition function is $\operatorname{Tr}\prod_{t=0}^{D-1} T_t$. The unperturbed value is $\operatorname{Tr}T^D$. This uses neither an open boundary nor a pinned time slice.

Each convolution tensor commutes with $P$ by invariance under simultaneous left and right changes on each link. The spatial factor is gauge invariant. Tensor order follows by replacing one positive factor at a time, compression by $P$ preserves it, as does sandwiching by $B$. Thus
\[
 0\le T_t\le A_t T,\qquad A_t=\prod_e a(c_{t,e})/a(\beta).
\]
These are compact positive operators with bounded square-integrable kernels on a finite product of compact groups. Products of two are trace class. The trace formula follows by kernel composition and the Hilbert–Schmidt pairing. The $T_t$ need not commute. CITED Schatten Hölder with all exponents $D$, followed by eigenvalue monotonicity from the min–max principle, gives
\[
 \left|\operatorname{Tr}\prod_t T_t\right|
 \le\prod_t(\operatorname{Tr}T_t^D)^{1/D}
 \le\left(\prod_t A_t\right)\operatorname{Tr}T^D .
\]
Divide to obtain the common-direction estimate, even for odd $D$.

**Mixed orientations.** For each direction $i$ let $Y_i=\exp(2\beta\sum_{p\in S:\,i\subset p}\theta_p d_p)$, where $i\subset p$ means that $i$ is one of the two directions of $p$. The left integrand in (1) equals $\prod_{i=1}^4 Y_i^{1/4}$. Hölder on the original probability space and the common-direction estimate give (1). Each face is counted twice. There is no independence assumption.

## 3. Character differences under arbitrary bounded insertions

For every $p\in S$ choose integers $r_p\ge1$, $n_p\ge r_p+1$. For any measurable $|H|\le1$, even depending on the marked faces,
\[
 \left|E\left[H\prod_{p\in S}(\mathcal D^{r_p} f)_{n_p}(x_p)\right]\right|
 \le E\prod_{p\in S}|(\mathcal D^{r_p} f)_{n_p}(x_p)|
 \le (8/\beta)^{\sum_p r_p}.                                      \tag{2}
\]
Here $\mathcal D$ acts only on the dimension label. In particular one can include any product of further normalized characters in $H$.

**Pointwise cancellation.** Let $s=\sqrt{1-x^2}$, $p(t)=x+ist$, $W_\lambda(t)=(1-t^2)^{\lambda-1}$ on $[-1,1]$, and $G_m^\lambda=\int p^m W_\lambda/\int W_\lambda$, for integers $\lambda\ge1,m\ge0$. Integrating the power gives $G_{n-1}^1=f_n$, including endpoints by continuity. All $|G|\le1$. For $m\ge1$ use
\[
 1-p^2=s^2(1-t^2)-2istp .
\]
Multiplication by $p^{m-1}W_\lambda$ and integration by parts in the second term, using $W_{\lambda+1}'=-2\lambda t W_\lambda$, gives the factor $s^2(1+m/\lambda)$ times $\int p^{m-1}W_{\lambda+1}$. The integral ratio $\int W_{\lambda+1}/\int W_\lambda=2\lambda/(2\lambda+1)$ follows by integrating $(tW_{\lambda+1})'$. Thus
\[
 (G_{m-1}^\lambda-G_{m+1}^\lambda)/(m+\lambda)
   ={2s^2\over 2\lambda+1}G_{m-1}^{\lambda+1},\qquad
 (\mathcal D^r f)_n={2^r(1-x^2)^r\over(2r+1)!!}G_{n-1-r}^{r+1}.
\]
At each iteration $m+\lambda=n$. Now $1-x^2\le 2d$, where $d=1-x$. Use $d^r\le(4r/(e\beta))^r e^{\beta d/4}$ and (1) at $\theta=1/4$. Per face the factor is at most
\[
 {4^r\over(2r+1)!!}\left({4r\over e\beta}\right)^r 2^{3/4}
 \le (8/\beta)^r .
\]
The last inequality uses $(2r+1)!!\ge2^r r!$ and $\log(r!)\ge\int_1^r\log u\,du$. Repeated factors on one face require combining powers before using (1), which can cost multinomial factors.

## 4. One explicit reduction for the pressure

Call plaquettes adjacent when they share a link. Put $m_D=\lceil8\log D/\log4\rceil$. Define $Z^{\rm cut}(D)$ by restricting the original Haar integral to configurations satisfying
\[
 \beta\sum_{p\in A} d_p < 32 |A|
 \quad\text{for every connected set of plaquettes } A,\quad |A|\ge m_D .
\]
The period determines the cutoff separately on each torus. I obtain
\[
 1-8D^{-4}\le Z^{\rm cut}(D)/Z(D)\le 1 .
\]
Indeed for any fixed $A$ of size $m$, (1) and exponential Markov give violation probability $\le(2^{3/4}e^{-8})^m$. Each face has at most $4(6-1)=20$ neighbors. From each root there are at most $20^{2(m-1)}$ sets of size $m$, by a traversal of a spanning tree returning to the root, whose visited vertices recover the set. There are $6D^4$ roots. Since $400\cdot 2^{3/4}e^{-8}<1/4$, summing the geometric tail costs at most $8D^4\,4^{-m_D}\le8D^{-4}$.

With $\Phi=16\log Z(D)-\log Z(2D)$ at the same coupling and $\Phi^{\rm cut}$ defined likewise, this gives
\[
 \Phi^{\rm cut}+\log(1-8(2D)^{-4})\ \le\ \Phi\
 \le\ \Phi^{\rm cut}+{128\over D^4-8} .                           \tag{3}
\]
For the upper bound discard the nonpositive $\log(Z^{\rm cut}(2D)/Z(2D))$ and use $-\log(1-u)\le u/(1-u)$ on the small torus. This would suffice with any fixed positive slack below $1/100$ for the restricted defect along an admissible sequence with $D\to\infty$. The restriction is global and may destroy transfer positivity. Use (3) to return to the original measure before applying any spectral implication.

## 5. What fails and what to test next

**ARGUED.** Inequality (2) can pay for many shifted differences even in the presence of other bounded observables. It gives nothing for a term with no differences. In particular the identity in §3 kills both centers, so this estimate alone cannot see center holonomy. The cutoff in §4 still permits arbitrarily extended small-curvature configurations. No estimate on their relative total weight between the tori has been supplied.

**CHECKED by a separate abelian calculation.** For U(1) with $x=\cos t$ and uniform angle, the normalized convolution modes are $I_{|j|}/I_0$. The same ratio argument starts at $j=0$ since the weight $(1-x^2)^{-1/2}$ is integrable. Here $a(b)=e^{-b}I_0(b)$. Write $R=I_1/I_0$. The series yields $R'=1-R^2-R/b$. For $b\le1$ we have $R>1-1/b$. At any first contact from above for $b>1$ the derivative of the difference would be $1/b-1/b^2>0$, impossible. Thus $b a(b)$ increases. The common-direction exponent in §2 becomes 1 and the mixed exponent becomes $1/2$. In particular the very same restriction and error in (3) work for U(1). A discriminatory step must still be supplied.

**CHECKED by counting a comparison model.** Restrict links to independent uniform signs, with a hard weight requiring $+1$ around each face. Every difference in (2) vanishes and every configuration of positive weight passes the cutoff. Yet there are $2^{D^4-1+4}$ flat assignments. Choose the four cycle signs by placing one constant seam per direction. After dividing these out, products along paths from a fixed vertex are path independent by elementary square moves and removal of full periods. They determine vertex signs up to a common flip, and conversely every such choice works. Dividing by $2^{4D^4}$ gives $\Phi=45\log2$. This tests what information the local bounds carry. The SU(2) pressure question remains open.

**ARGUED next test.** In a proposed expansion for the normalized defect, first extract the coefficient of the term with no marked differences, retaining all holonomies. A noncancelling order-one term there defeats a proof based solely on (2). For the other terms count distinct faces, total difference order, coefficient norm and multiplicity *after* summing the two volumes with signs. For example, if order $R$ has absolute coefficient sum at most $C^R$ uniformly in the volume, (2) gives a summable geometric tail for $\beta>8C$. No such representation or coefficient bound is established here.

**CHECKED in Lean 4.37.1.** [Source](../../../work/2026-12-25/b08/Fusion.lean) and receipt cover the commutator with denominators cleared, the phase identity with $w=is$, and the rational checks $e>2.7$ via the degree-five partial sum, $2^{3/4}<1.7$ via fourth powers, and $4\cdot400\cdot1.7<2.7^8$ after clearing denominators. The links between these integer comparisons and real functions are by hand. Lean has not checked the analysis, transfer argument, counting, or (1)–(3).
