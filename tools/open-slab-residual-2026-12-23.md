---
name: Excitation traces from a centered open slab
does: Control all excited modes by a fourth moment of the residual operator with either fractional row estimates or a signed two-step integral.
use_when: A short positive slab has an explicit boundary law but the squared kernel norm is too large and the vacuum is unknown.
kind: decay-and-gaps
field: Positive transfer operators
status: conditional
checked: CHECKED local extension by interlacing, two integral inequalities and product examples, scalar parts in Quarter.lean and Frames.lean
source: https://arxiv.org/pdf/2612.36478 §3.3 pp. 10–16 and §5.1 pp. 23–24 for endpoint integrability and weighted estimates only. Extends LIBRARY open-slab-residual.md of 2026-12-22
found: 2026-12-27
---

## Statement

**CITED starting test, CHECKED derivation.** Let $T\ne0$ be compact positive semidefinite and self-adjoint, $K=T^k$ Hilbert–Schmidt for an integer $k\ge1$. For any boundary vector $v$ with $c=\langle v,Kv\rangle>0$ set
$$a=Kv,\qquad b=\|a\|^2,\qquad P=\langle a,Ka\rangle/b,\qquad S=K-aa^*/c,\qquad B=S/P.$$
Count eigenvalues decreasingly with multiplicity, starting at index zero. Write $h_D=\sum_{i\ge1}(\lambda_i(T)/\lambda_0(T))^D$ for integer $D\ge2k$. With $q=\|B\|_{\rm op}, h=\|B\|_{\rm HS}^2$ and $n=\lfloor D/k\rfloor$, the earlier test gives $h_D\le h q^{n-2}$, with $q^0=1$. For example $n\ge16,q\le1/2,h\le4$ gives $h_D\le1/4096$.

**CHECKED local strengthening.** For $n\ge4$ one has
$$h_D\le q^{n-4}\operatorname{Tr}B^4\le hq^{n-2},\qquad
0\le\log\frac{(\operatorname{Tr}T^D)^2}{\operatorname{Tr}T^{2D}}\le2h_D.$$
For the quarter-slab test choose $k=\lfloor D/4\rfloor$, $D\ge4$, and just use $h_D\le\operatorname{Tr}B^4$ (this follows directly even if $q>1$).

Suppose the kernel of $K$ is real symmetric strictly positive and continuous on a compact space with full support probability $\rho$, and $v\ge0$ is nonzero in $L^2(\rho)$. Use the probability $\nu(dx)=a(x)^2\rho(dx)/b$. It is the middle-slice law of an open slab with weights $v$ at both ends. Define
$$A=cP/b,\qquad F(x,y)=\frac{cK(x,y)}{a(x)a(y)}-1,\qquad B(x,y)=F(x,y)/A.$$
Here $B(x,y)$ is the kernel of the same normalized residual in the new coordinates. All subsequent arguments $x,y,z$ are integrated **independently** with law $\nu$. With
$$R(x)=\mathbb E_y|B(x,y)|^{4/3},\qquad C(x,z)=\mathbb E_y B(x,y)B(y,z),$$
one gets
$$\operatorname{Tr}B^4=\mathbb E_{x,z} C(x,z)^2\le\mathbb E_x R(x)^3.$$

For any measurable $0<\Delta\le1$ with $M=\mathbb E\Delta^{-6}<\infty$, put
$$N=\mathbb E_x\left(\mathbb E_y|\sqrt{\Delta(x)\Delta(y)}B(x,y)|^{3/2}\right)^4,\qquad
W=\mathbb E_{x,z}|\sqrt{\Delta(x)\Delta(z)}C(x,z)|^{12/5}.$$
The two estimates give independent sufficient conditions.
$$\operatorname{Tr}B^4\le\min\{(MN)^{2/3},\ M^{1/3}W^{5/6}\}.$$
For $M\le2$, either $N\le2^{-19}$ or $W\le2^{-15}$ gives $\operatorname{Tr} B^4\le1/4096$. Taking $\Delta=1$ is always allowed. No spectral gap, ground vector, integer divisibility or shorter periodic trace is needed as input.

## Why it works

**CHECKED spectral step.** Cauchy–Schwarz in the $K$ form gives $S\ge0$. Excluding $a$ and the leading $i$ modes of $S$ in the minimum-maximum principle gives $\lambda_{i+1}(K)\le\lambda_i(S)$. Also $\lambda_0(K)\ge P\ge b/c>0$. Discard the leftover steps only in ratios normalized by the true largest eigenvalue. Bound the remaining terms by the corresponding eigenvalues of $B$ to power $n$, or to power 4 after discarding all steps beyond $4k$. Replace all but four or two factors by $q$. In the log ratio use nonnegative trace weights, keep the largest squared weight in the denominator, and apply $\log(1+h_D)\le h_D$. The isometry $g\mapsto ag/\sqrt b$ from $L^2(\nu)$ onto $L^2(\rho)$ gives the displayed kernel. In particular $A\ge1$ and $\mathbb E B=1-1/A$.

**CHECKED integral step.** The signed convolution is exactly the kernel of $B^2$, giving the equality by the Hilbert–Schmidt formula. On a four-cycle put $p_{ij}=|B(x_i,x_j)|^{4/3}$. The absolute cycle integrand equals the geometric mean of the four products of three $p$'s obtained by deleting one edge. Bound by their arithmetic mean. By symmetry and integrating both leaves, each path contributes $\mathbb E p_{12}R(x_1)R(x_2)\le\mathbb E R^3$ using $2rs\le r^2+s^2$. Independently, Cauchy–Schwarz gives $|C(x,z)|^2\le(\mathbb E_y p_{xy}p_{yz})(R(x)+R(z))/2$ by splitting the integrand into powers $1/2$ and $1/4$ of $p_{xy}p_{yz}$. Integration gives the same path bound.

**CHECKED direct evaluation.** The two-step version uses only open integrals. Cancel $a(y)^2$ under the middle integral to obtain
$$A^2 C(x,z)=\frac{c^2}{b}\frac{K^2(x,z)}{a(x)a(z)}
-\frac cb\left(\frac{Ka(x)}{a(x)}+\frac{Ka(z)}{a(z)}\right)+1.$$
Here $K^2(x,z)$ is the kernel after gluing, whereas the square of a value would give a different test. For comparison the older norm is $P^2h=\operatorname{Tr}K^2-2\langle a,Ka\rangle/c+(b/c)^2$. Large uncentered terms may require joint estimation to resolve the small residual.

For the weighted row test let $U(x)$ be the inner mean defining $N$. Hölder with exponents $9/8,9$ yields $R(x)\le\Delta(x)^{-2/3}U(x)^{8/9}M^{1/9}$. Cube and apply Hölder with $3,3/2$ in $x$. For the signed test use $6/5,6$ on $C^2$ after inserting the two weights. Independence gives $(M^2)^{1/6}$. The exact arithmetic is $2^{2/3-38/3}=2^{-12}$ and $2^{1/3-75/6}<2^{-12}$.

**CHECKED early rejection.** Write $O_j=\langle v,T^j v\rangle$. Jensen or the operator norm gives $\operatorname{Tr}B^4\ge(\mathbb E B)^4$. Since $A=O_k O_{3k}/O_{2k}^2$, the $1/4096$ test requires
$$7 O_k O_{3k}\le8 O_{2k}^2.$$
If this fails, change the trial boundary or abandon this test. For $v=T^\ell1$ shift the three free-boundary lengths by $2\ell$. Even a pass can conceal many excited directions. For any orthonormal family $f_i$ in $L^2(\nu)$ one also has $\sum_i\langle f_i,Bf_i\rangle^4\le\operatorname{Tr}B^4$ by spectral Jensen and Bessel. The earlier covariance version is recovered for $v=1$ by writing $r=a/c$, $p(dx\,dy)=K(x,y)\rho(dx)\rho(dy)/c$. Then $\langle f,Bf\rangle_\nu=\operatorname{Cov}_p(r(X)f(X),r(Y)f(Y))/[A(\int r^2d\rho)^2]$.

## Limits

**CHECKED separation.** On $n$ independent uniform signs use a product of kernels $1+rxy$, $0<r<1$, $k=1,D=4,v=1,\Delta=1$. Then $A=1$, $\nu$ is uniform, and $B$ is the product kernel minus one. The excited sum is exactly $\operatorname{Tr}B^4=(1+r^4)^n-1$, whereas $h q^2=r^2((1+r^2)^n-1)$. For $r=n^{-1/3}$ the first tends to zero and the earlier bound diverges. The fractional row test also fails. Indeed $\mathbb E\sqrt{1+B}=((\sqrt{1+r}+\sqrt{1-r})/2)^n\le e^{-nr^2/8}$. Since $\min(1,1+B)\le\sqrt{1+B}$ one has $\mathbb E|B|\to2$, hence $\mathbb E R^3\ge(\mathbb E|B|)^4$. In contrast $C$ is the product with parameter $r^2$ minus one. Its fourth moment tends to zero by expanding the fourth power, since each uncentered moment of order $j\le4$ equals $(1+O(r^4))^n\to1$. Thus $W\to0$. Taking absolute values before integrating the middle slice can lose the whole estimate.

**CHECKED scope.** Quarter.lean checks the four-path arithmetic mean inequality, two-end inequality and budgets. Trace.lean checks the integrated cycle bound conditional on the marginal identities and the summation after interlacing. Frames.lean checks the obstruction after clearing denominators and the scalar comparison with the older bound. The operator and probability arguments are by hand. The cited paper proves compactness in its setting. No small trace estimate for Wilson dynamics is attributed to it.

## Tried on

- Boundary selection (2026-12-27) — CHECKED exactly in [Trial.lean](../work/Trial.lean). In orthonormal coordinates take $k=1,D=4$ and $K=\left(\begin{smallmatrix}5&9\\9&29\end{smallmatrix}\right)$. The eigenvalues are $32,2$ with eigenvectors $(1,3),(3,-1)$, so $h_4=1/65536$. At $v=(1,0)$ the three open values are $5,106,3284$. The rejection inequality fails. At $v=(5,9)$, one preparation step later, the values are $3284,104872,3355472$. The new trial passes even the full fourth-power test. The kernel computation multiplies out the matrices, checking $4096\,O_2^4\operatorname{Tr}((O_1K-aa^*)^4)<(O_1 O_3)^4$ for the second trial and the reverse strict inequality for the first. A poor boundary can be a false alarm for the spectrum.
- Yang–Mills (2026-12-27) — CHECKED reduction, open upper bound. Run the three-length rejection first on each transverse shape. If it passes, test the signed convolution first, retaining the middle-slice cancellations. The unpinned middle law admits [loop-frame](loop-frame.md) with $M<2$ even for longer boundary preparations. Alternatively use [frame-pinning](frame-pinning.md) and $\Delta=1$. The two arguments use different measures. Four tests with $h_D\le1/4096$ give $30/4096$ before pinning cost. At $\beta=0$ the unpinned kernel is constant and the residual vanishes. Uniform weak-coupling control is open.
- Positive spin transfers (2026-12-27) — CHECKED on the product model. For $r=n^{-3/4}$ even the row test succeeds, since its right side is bounded by $((1+r^2)^n-1)^2$ by monotonicity of row norms. A uniform two-time Harnack comparison still fails, as shown in coverage.
