---
name: An inverse response series for logarithmic moments
does: Turn longitudinal and transverse logarithmic moments of an arctangent response into geometrically convergent sums.
use_when: One response is monotone and the second is its logarithmic-scale derivative.
kind: algebraic
field: Many-body theory
status: proved
checked: CHECKED by Codex by substitution and a separate disk proof from the sine product, including the recursion.
source: https://doi.org/10.5281/zenodo.25650043 §§1.1, 2.3, 5.3, (1.2), (2.3), (5.3), pp. 1, 10–11, 23–24
found: 2026-12-26
---

## Statement

**PROVED** using a **CITED** inversion theorem. Put $w=1+u^2$, $R=1-u\arctan(1/u)$ and $q=-uR'=1/w-R$ on $0<u<\infty$. For integers $c\ge2$ and $b=1,2$, define
$$
B_c=\int_0^\infty R^c\log R\,\frac{du}{w},\qquad
E_{b,c}=\int_0^\infty q^c\log(-R')\,\frac{du}{w^b}.
$$
Invert $t=R(u)$ on $(0,1)$ and form $G(t)=\sqrt{3t}\,u(t)=\sum_{n\ge0}g_nt^n$, $D=G-2tG'$. **CITED** in the paper from its reference 1 are analyticity of $G$ in a disk of radius greater than one and this recursion for $n\ge1$,
$$
g_0=1,\qquad 6(2n+3)g_n=(2n-9)\!\!\sum_{\substack{i+j+k=n\\0\le i,j,k<n}}\!\!g_i g_j g_k+9(2n-5)g_{n-1}.
$$
Write $W=G^cD^{1-c}/(3t+G^2)^b$, $\beta_k=[t^k]D/(3t+G^2)$, $\rho_k=[t^k]W$, $\sigma_k=[t^k](W\log D)$, $m_k=k+b+c-1/2$. Then
$$
B_c=-\frac{\sqrt 3}{2}\sum_{k\ge0}\frac{\beta_k}{(k+c+1/2)^2},
\qquad
E_{b,c}=3^{b-1/2}2^{c-1}\sum_{k\ge0}\left[
\rho_k\left(\frac{\log(2\sqrt3)}{m_k}-\frac{3}{2m_k^2}\right)-\frac{\sigma_k}{m_k}\right].
$$
All three coefficient sequences are rational and decay geometrically for fixed $b,c$.

## Why it works

**CHECKED.** The integral $R=\int_0^1 y^2/(u^2+y^2)\,dy$ proves monotonicity. Reverse $t=h/3-h^2/5+h^3/7+\cdots$, $h=u^{-2}$, to get $G=1-9t/10-27t^2/280+\cdots$. Differentiation gives $-du/dt=D/(2\sqrt3\,t^{3/2})$, $q=2tG/D$ and $-R'=2\sqrt3\,t^{3/2}/D$. Use $w=(3t+G^2)/(3t)$ and integrate powers and powers times $\log t$.

**CHECKED here by another route.** A radius of two suffices and has a short proof. Put $z=x^2$, $x=\arctan(1/u)$, so $t=F(z)=1-x\cot x$. Logarithmically differentiating Euler's sine product (CITED classical identity) gives
$$
\frac{F(z)}{z}=2\sum_{j\ge1}\frac{1}{j^2\pi^2-z}.
$$
On $|z|\le9$ each summand has real part at least $1/(j^2\pi^2+9)$ before the factor two, by taking the real part on the circle. Hence $F$ has only its simple zero at zero, and on $|z|=9$ one has $|F(z)|\ge -F(-9)=3\coth 3-1>2$. Rouché gives a unique simple inverse $z(t)$ inside for $|t|\le2$ and even slightly beyond. The implicit function theorem and uniqueness glue the branches. Now $G=(1-t)\sqrt{3t/z(t)}$, with the root chosen to give $G(0)=1$. Away from zero, $u=\cot\sqrt{z(t)}$ locally has nonzero derivative and $1+u^2=\csc^2\sqrt{z(t)}$ never vanishes. Thus $D$ and $3t+G^2$ are nonzero, including at zero where both equal one. Take $\log D(0)=0$. Cauchy's estimate gives $O_{b,c}(2^{-k})$ for the three sequences.

**CHECKED.** Equating the two formulas for $q$ gives $(3-3t-G^2)(G-2tG')=2G(3t+G^2)$. Write $3G^2G'=(G^3)'$ and separate the three terms $g_ng_0^2$ to recover the recursion.

**CHECKED general test.** The same disk proof works for $F(z)=z\int_{[A,\infty)}(s-z)^{-1}\,d\mu(s)$ with $A>0$, $\mu$ positive and $0<\int s^{-1}d\mu<\infty$. For any $0<r<A$ the inverse at zero extends analytically over $|t|<r\int(s+r)^{-1}d\mu(s)$. The bound is the image of the negative real endpoint. Extra factors in the desired integrand still need their own zero and pole checks.

## Limits

The radius is substantive. Local reversion alone gives no control at $t=1$. I did not verify the earlier paper's larger disk or the reduction of the full pressure to this basis. Convergence of the moment sums gives no convergence in the physical coupling.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED no direct use. First identify an exact monotone scalar response and the derivative relation in the vacuum measure. Finite-density fermion screening supplies neither for the pure Wilson action.
