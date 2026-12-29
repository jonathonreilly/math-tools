---
name: Transfer purity from a marginal Rayleigh quotient
does: Approximate a full fourth-trace defect to quadratic error using a canonical trial state computed on the shorter torus.
use_when: A nonnegative positive semidefinite transfer kernel gives the joint law of two opposite slices but its vacuum eigenvector is unknown.
kind: decay-and-gaps
field: Positive transfer operators
status: conditional
checked: CHECKED by Codex using the spectral overlap and extremizers below. Lean verifies the rational scalar comparison and budgets. The kernel and Wilson arguments are by hand.
source: https://hexagonmath.org/2612.07488v1 §3, extremal moments, and https://hexagonmath.org/2612.07492v1 §4, supported moments, as inspiration only. New derivation below and ../work/Affinity.lean
found: 2026-12-27
---

## Statement

CHECKED by hand, derived here. Assume a real symmetric, pointwise nonnegative, positive semidefinite Hilbert–Schmidt kernel $F$ on a separable $L^2$ space with reference probability $dx$ and $\operatorname{Tr}F^2=1$. Use the **pointwise** square $\pi(x,y)=F(x,y)^2$ and its marginal $m(x)=\int\pi(x,y)\,dy$. Put $v=\sqrt m$. For integer $k\ge1$ define
$$
q_k=\frac{\langle v,F^{k+1}v\rangle}{\langle v,F^kv\rangle},\quad
U_k=1-q_k^4,\quad R=\operatorname{Tr}F^4,\quad L=1-R.
$$
Powers under the trace or between vectors are operator powers. The denominators are positive. Then
$$
\boxed{L\le U_2\le L+5L^2.}
$$
In fact the optimal interval from $q_k$ alone near purity is explicit. If $q_k^4\ge9/10$, solve for $d\in[0,1/10]$ in
$$
q_k=f_k(d),\qquad
f_k(d)=\frac{(1-d)^{(k+3)/2}+d^{(k+3)/2}}
{(1-d)^{(k+2)/2}+d^{(k+2)/2}} .
$$
The solution is unique and
$$
\boxed{2d(1-d)\le L\le 1-q_k^4.}
$$
The left endpoint is attained. The right is a supremum over dimensions. For $k=2$ the maximum excess $U_2-L$ at the extremal two-point example is $5d^2+o(d^2)$, so the leading relative correction $(U_2-L)/L^2$ there tends to $5/4$.

**CHECKED computation on one period.** With $d\mu=m\,dx$, put $C(x,y)=\sqrt{\pi(x,y)/(m(x)m(y))}$ on the support and $h(x)=\int C(x,y)\,d\mu(y)$. This is the Hellinger affinity of the conditional law at $x$ with the marginal, hence $0\le h\le1$. For $k=2$,
$$
b=\int h^2d\mu,\qquad
1-q_2=\frac{\displaystyle\int h^2(1-h)d\mu+
 \tfrac12\int C(x,y)(h(x)-h(y))^2d\mu(x)d\mu(y)}{b}.
$$
Both costs are nonnegative. Indeed conjugation by multiplication by $v$ gives kernel $C$ in $L^2(\mu)$ and $C1=h$. Expand $b-\langle h,Ch\rangle$. This uses only $\pi$ and its marginal and never the longer periodic partition function. It differs from averaging affinities between two independent conditional rows, as in the library's slice-affinity entry.

## Why it works

CHECKED. Write $\lambda=\|F\|>0$, $p=\lambda^2$, $\delta=1-p$. There is a unit nonnegative top eigenvector $u$ by compactness and replacing a maximizing vector by its absolute value. For almost every $x$,
$$
v(x)=\|F(x,\cdot)\|_2\ge \lambda u(x)
$$
by Cauchy–Schwarz. Thus the spectral weight $w=|\langle v,u\rangle|^2$ is at least $p$. An arbitrary boundary in the [two-moment test](slab-envelope.md) has no such guarantee. All remaining eigenvalues $t$ are in $[0,\sqrt\delta]$, with total squared mass $\delta$ and total trial weight $1-w\le\delta$. Hence $q_k\le\lambda$, $p^2\le R\le\min(p,p^2+\delta^2)$ and $\delta\le L\le U_k$.

For $q=q_2$ one has $b\ge wp\ge\lambda^4$ and $b(\lambda-q)\le\lambda\delta^2$ by summing $t^2(\lambda-t)$ against the remaining trial weights. Consequently
$$
R-q^4\le\delta^2+4\lambda^3(\lambda-q)\le5\delta^2\le5L^2 .
$$

For sharpness assume $q_k^4\ge9/10$, so $\delta\le1/10$. Write $s=\sqrt\delta$, $z=s/\lambda\le1/3$ and $f=f_k(\delta)=\lambda(1+z^{k+3})/(1+z^{k+2})$. Then $s\le kf/(k+1)$ since $f\ge27\lambda/28$. Thus $t^k(f-t)$ is increasing on $[0,s]$. In the difference of the numerator and $f$ times the denominator of $q_k$, the leading term is $w\lambda^k(\lambda-f)$ and the others total at least $-(1-w)s^k(f-s)$. Replacing $w$ by $p$ gives exactly zero. Therefore $q_k\ge f_k(\delta)$. The ratio $(1+z^{k+3})/(1+z^{k+2})$ decreases there, since its derivative has the sign of $(k+3)z-(k+2)+z^{k+3}$ for $z>0$. Also $\lambda$ decreases, $f_k(0)=1$ and $f_k(1/10)\le\sqrt{9/10}$. Thus $d\le\delta$ and $L\ge2\delta(1-\delta)\ge2d(1-d)$.

Use counting coordinates in an orthonormal atom basis. A diagonal two-point kernel with eigenvalues $\sqrt{1-d},\sqrt d$ gives equality on the left. On $N$ points with flat unit vector $e$, take $F=q_k ee^*+\sqrt{(1-q_k^2)/(N-1)}(I-ee^*)$. For large $N$ it is pointwise nonnegative, $v=e$, the quotient is exactly $q_k$ and $R=q_k^4+(1-q_k^2)^2/(N-1)$. Uniform probability coordinates simply rescale the kernel by $N$. These are operator examples, with no Wilson realization asserted.

## Limits

CHECKED. The proof uses positivity in both senses. Replacing $F$ by the absolute values of a signed kernel can change the spectrum. Estimates of $h$ by a high-dimensional density ratio can be ill-conditioned. The formula is an analytic target and gives no uniform sampling complexity. The [Lean file](../work/Affinity.lean) and [kernel log](../work/affinity-spectrum.log) check both sides of the quadratic bound for arbitrary finite rational spectral lists, given normalized square mass, nonnegative eigenvalues and trial weights, and $w\ge\lambda^2$. They also check the scalar $k=2$ sharp tail inequality and weighted comparison, and the rational four-axis implications. Spectral theory, square roots, logarithms, differentiation, limits and the Wilson identification are outside that check.

## Tried on

- Yang–Mills (2026-12-27). CHECKED conditional reduction, open estimate. Use the four rectangles in [slab-envelope](slab-envelope.md) at a common coupling. Assume the positive kernel $F=T^{D/2}/\sqrt{\operatorname{Tr}T^D}$ for even $D$ with two-slice law $\pi$, and weights $w_i=8,4,2,1$. Let $W(D)=\sum_i w_i U_{2,i}$. Then $W(D)\le9/1000$ suffices since $\Phi(D)=\sum_i w_i[-\log(1-L_i)]\le W/(1-W)\le9/991<1/100$.
- CITED propagation in the supplied record, cmtev-skeleton-r1.md S12. Under its SU(2) hypotheses, a pass $\Phi(D)\le1/100$ for any $D\ge3$ yields $\Phi(2D)\le7/1000$. CHECKED. At $2D$ each $L_i\le7/1000$ and $W(2D)\le(207/200)\Phi(2D)<9/1000$. Thus the two existential box tests imply one another allowing a fixed doubling on the same sequence. This does not give a pass at any particular size or change the continuum construction.
- ARGUED first test. On a fixed physical block scale bound the two numerator costs separately, starting with the term $\int h^2(1-h)d\mu$. If that term alone makes the weighted sufficient test fail, stop pursuing that certificate for the box. For a rigorous rejection of the original box use $w_i\,2d_i(1-d_i)>1/100$ on any axis in the sharp regime. Compare weak U(1) with the same statistic. Every group-specific input must enter the slice law estimates. No cutoff-uniform Wilson bound is proved.
- Haldane gap (2026-12-27). ARGUED, untested for a positive symmetric Euclidean transfer representation. Check positivity after any sublattice transformation and whether the boundary comparison is uniform in the transverse size before attempting a spectral conclusion.
