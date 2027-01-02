---
name: Transfer purity from weighted exchange on independent slices
does: Bound a fourth trace using only one slice law and the ratio of four kernel entries, with a dimension-free converse near purity one.
use_when: Independent slices are accessible, paired draws or the shorter-period trace are costly, and rare small crossed entries distort the raw moment.
kind: decay-and-gaps
field: Transfer operators and optimal transport
status: conditional
checked: CHECKED by Codex. Lean checked the abstract expectation inequalities, converse trial and arithmetic. The trace change of variables, finite optimization and limits are by hand.
source: https://arxiv.org/pdf/2612.36049v1 Appendix B, pp. 22–23 for the exchange idea only. Local derivation below and work/Exchange.lean. Related library entry independent-boundaries.md.
found: 2026-12-26
---

## Statement

**CHECKED local derivation.** The source proves a coupling bound by cells. The fourth-trace result below is my application. Let $M$ be a symmetric strictly entrywise positive real matrix with $\operatorname{Tr} M^2=1$, using counting measure. Also valid for a continuous strictly positive symmetric kernel with $\int M^2\,dx\,dy=1$ on a compact metric space with a finite full-support Borel measure. Positive semidefiniteness is unnecessary. Write
$$B=\operatorname{Tr} M^4,\quad m=1-B,\quad r(x)=\int M(x,y)^2dy,\quad q(dx)=r(x)dx,\quad \mu=q\otimes q.$$
Draw $p=(x,t)$ and $p'=(z,y)$ independently with law $\mu$, so $Q=\mu\otimes\mu$. Use the **amplitude** ratio
$$R(p,p')=\frac{M(x,y)M(z,t)}{M(x,t)M(z,y)}.$$
Any separate positive row and column factors cancel. Keep the sampling law fixed.

For a bounded measurable real function $g$ on a pair, take $H=2E_\mu g>0$, $w=(g(p)+g(p'))_+$ and $C=E_Q[w^5 R^2]$. Then
$$\boxed{H^5\le B C.}\qquad
J=\inf_{2E_\mu g=1} C,\qquad
\boxed{\frac1B\le J\le\frac1{(1-4m)^5}\quad(m<1/4).}$$
The lower bound holds for every $B$. Thus $J\to1$ exactly when $B\to1$, uniformly in the cardinality. The optimization uses only $q$ and $R$. Taking $g=1/2$ gives $B E_Q R^2\ge1$. To trim, take $g=1_A-1/2$, where $\mu(A)=1-\delta>1/2$. Then $w=1_{A\times A}$ and $H=1-2\delta$.

## Why it works

**CHECKED.** Put $k=M/\sqrt{r(x)r(y)}$, so every row and column has squared norm one in $L^2(q)$. Set $a=k(x,y)k(z,t)$, $u=k(x,t)$, $v=k(z,y)$, $F=E_\mu k$. Then $Ruv=a$. Under $dP=a^2dQ$ the two direct pairs are independent. Each crossed pair still has law $\mu$, though the two are generally dependent. This gives $E_Pw\ge H$ and $E_Pu=E_Pv=F$. Hölder with exponents $5,5/2,5/2$ gives
$$H\le E_P\left[\left(\frac{w^5}{u^2v^2}\right)^{1/5}u^{2/5}v^{2/5}\right]\le C^{1/5}F^{4/5}.$$
The Gram kernel $G(x,z)=E_{y\sim q}k(x,y)k(z,y)$ lies in $[0,1]$. Multiplying out the four-cycle cancels all $r$ factors, giving $B=E_\mu G^2$. With $b(y)=E_{x\sim q}k(x,y)\in[0,1]$, one has $E G=E b^2$. Jensen twice gives $F^4\le B$, and $G^2\le G$, $b^2\le b$ give $B\le F$.

**CHECKED converse.** Take $g(p)=\psi(k(p))/10$ for $\psi(t)=20t-8t^2-7$. Then $H=4F-3\ge1-4m$. The point of this quadratic is
$$\frac{(\psi(u)+\psi(v))_+}{10}\le\frac{5uv}{uv+2u+2v}\le(uv)^{2/5}.$$
The second bound compares harmonic and geometric means of $1,u,u,v,v$. For the first put $s=u+v$, $d=uv$. The difference after clearing denominators is
$$25d-(-7+10s-4s^2+8d)(d+2s).$$
It is concave in $d$ on $[0,s^2/4]$. Its endpoint values are $2s(4s^2-10s+7)$ and $s(s-2)^2(s+7)/2$, both nonnegative. Thus $w^5R^2\le a^2$ and $C\le1$. Divide $g$ by $H$ to get the stated upper bound on $J$. The witness uses the normalized kernel only to prove existence.

**CHECKED finite optimization, by hand.** This is convex in $g$. Every sublevel on the mean constraint is bounded because the diagonal terms $R(p,p)=1$ bound all positive components, then the mean bounds the negative ones. A minimum exists. To bound it from below, take any density $h\ge0$ relative to $Q$ whose two marginals are $\mu$. Hölder gives
$$1\le E_Q(hw)\le C^{1/5}\left(E_Q h^{5/4} R^{-1/2}\right)^{4/5}$$
at $H=1$. Equality is attainable. At a minimizer $E_{p'}[w^4R^2]$ is constant in $p$ by differentiation along mean-zero directions and symmetry. Multiplying by $2g(p)$ and integrating shows the constant is $J$. Thus $h=w^4R^2/J$ has both required marginals and attains equality. This supplies a way to check lower as well as upper estimates of the optimized price.

## Limits

**CHECKED sharp power for the unweighted test.** On $n$ labels with uniform law take $k_{ij}=\sqrt{\alpha+n(1-\alpha)1_{i=j}}$, $0<\alpha<1$, $M=k/n$. Each row of $M$ has squared norm $1/n$. With $e=(\sqrt{\alpha+n(1-\alpha)}-\sqrt\alpha)/n$, the eigenvalues are $\sqrt\alpha+e$ and $e$ repeated $n-1$ times, so $B\to\alpha^2$. For $0<p<2$, distinct labels give $R=1$ with probability tending to one, while $E_Q R^p\le\alpha^{-p}(E_\mu k^p)^2\to1$. For $p=2$ the same upper bound is $\alpha^{-2}$, matched in the limit by $1/B$. Clipping or reducing the unweighted exponent can hide an order-one defect. The library's clipped test pays an additional trace or uses a different slice law.

**CHECKED scope.** [Lean source](../work/2026-12-23/b08/Exchange.lean) and kernel output use Lean 4.37.1 and Std. The proof uses normalized positive linear means with explicit exchange of integration order, unit squared row and column norms, and a supplied cleared ratio identity. It constructs the two product means, derives both crossed marginals and the Gram bounds, and proves the weighted estimate and a scaled converse trial (weight multiplied by 10). It uses $5c(uv)^2\le c^5+2(u+v)(uv)^2$ in place of fractional powers. The compact-space integration, passage to traces, rescaling and infimum, optimizer, asymptotic example, logarithms and Wilson dynamics are outside Lean.

## Tried on

- **Two-state stress test (2026-12-26)** — CHECKED, worked. With $0<b<1$, normalize $K=\left(\begin{smallmatrix}1&b^3\\ b^3&b\end{smallmatrix}\right)$ by its Hilbert–Schmidt norm. The second mass $r_1=(b^2+b^6)/(1+b^2+2b^6)\le 2b^2$. The untrimmed term $x=y=0,z=t=1$ alone costs $r_0^2r_1^2 b^{-10}$, of order $b^{-6}$. Retain equal endpoints on each crossed edge. Then $\delta=2r_0r_1\le4b^2$, and $R$ is $1$ or $b^5$ there. Consequently $B\ge (1-2\delta)^5\ge1-40b^2$ when $2\delta<1$. At $b=1/256$, Lean checks the cleared budget and direct fourth trace against $1500/1501$ and that the discarded term alone exceeds $10^{14}$.
- **Yang–Mills (2026-12-26)** — ARGUED, open. For each of four successive axis doublings at fixed coupling and even $D\ge4$, assume a symmetric strictly positive transfer kernel with $Z_j=\operatorname{Tr}T^j$ on the current transverse box. Use $M=T^{D/2}/\sqrt{Z_D}$. Then $q$ is the period-$D$ slice law and $B=Z_{2D}/Z_D^2$. It suffices that $1500 C\le1501H^5$ at each shape. This gives $-\log B\le\log(1501/1500)\le1/1500$, with weights $8,4,2,1$. Try $g$ depending on coarse gauge-invariant crossed-pair observations, e.g. relative signs of the same spatial winding trace. First test a rare repeated direct edge as above. For a concrete lower bound use the finite dual, whose value above $1501/1500$ kills this equal-budget test at that shape, without excluding a different budget or a gap. Coarse sampling alone misses the numerator tail. All identities also hold for abelian kernels. A selective estimate of $C$ uniform in the cutoff is missing.

### One sign as a falsifier

**CHECKED.** Fix a balanced sign $s(x)\in\{-1,1\}$ under $q$. Restrict the normalized trial to $g(x,t)=g_{s(x)s(t)}$, so $g_++g_-=1$. Define
$$a_0=E_{\mu}[s(x)s(y)\log M(x,y)],\qquad \lambda=\tanh a_0.$$
The coefficient is unchanged by positive row and column factors at fixed $q$. Every such trial satisfies
$$C\ge1+3\lambda^2+\tfrac12\lambda^4.$$
Thus $4500\lambda^2\ge1$ disqualifies this whole two-value family for the equal budget. A small coefficient does not certify it.

Condition the log of each entry on the two signs. Its four values are a constant, two one-variable terms and $a_0$ times their product, added together. In $\log R$ only the product terms survive. Conditional on the two crossed products being $++$, the direct products are equally likely $++$ or $--$. For $--$ the same two alternatives hold. For mixed products both the direct and crossed sums are zero. Jensen on each four-sign event therefore bounds the conditional second moments below by $A=(1+e^{-8a_0})/2$, $D=(1+e^{8a_0})/2$ and $1$, respectively. Put $x=2(g_+)_+$, $y=2(g_-)_+$. Then $x+y\ge2$ and
$$4C\ge Ax^5+Dy^5+2,\qquad A(1+\lambda)^4=D(1-\lambda)^4=1+6\lambda^2+\lambda^4.$$
Use tangents to the fifth powers at $1+\lambda,1-\lambda$. The slopes agree after weighting, which proves the estimate.

**CHECKED finite examples.** On two uniform signs with $M$ proportional to $1+\lambda s(x)s(y)$, $|\lambda|<1$, equality holds at $2g_\pm=1\pm\lambda$. The raw cost is $(6+b^4+b^{-4})/8$ with $b=(1+\lambda)/(1-\lambda)$. The exact trace ratio is $(1+\lambda^4)/(1+\lambda^2)^2$. At $\lambda=1/80$ the raw test fails and the weighted one passes. At $1/60$ even the optimal sign test fails while the exact trace meets the target. [Lean source](../work/2026-12-23/b08/Sign.lean) and output check the tangent bound given the displayed inequalities, the rejection threshold and cleared arithmetic for both models. The sign conditioning, Jensen step, hyperbolic identities and diagonalization are by hand.

**ARGUED Wilson test.** Take $s$ to be the sign of the fundamental trace around one simple spatial winding loop. Multiplying the spatial links crossing one transverse cut by $-I$ at every time preserves every plaquette and Haar measure and reverses this sign. A zero trace has probability zero by absolute continuity. Apply the test at the actual period $D$ and actual coupling on each rectangle. It does not rule out general $g$, even when it rejects all two-value trials. For an upper estimate one needs the three conditional second moments themselves or bounds for them.
