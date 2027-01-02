---
name: Balanced Walsh conjugation for nonlinear matrix parity
does: Suppress a full parity coefficient of a rational trace functional without a matrix dimension factor.
use_when: Independent symmetric sign channels feed a positive operator and termwise expansion of the inverse loses cancellation.
kind: decay-and-gaps
field: Quantum information
status: proved
checked: Codex · derived a finite sufficient inequality and checked both endpoint factors by hand
source: https://hexagonmath.org/2612.09415v1 Appendix B, nonlinear parity estimate and endpoint blocks
found: 2026-12-29
---

## Statement

PROVED · Appendix B proves polynomial suppression for a Gaussian measurement channel. CHECKED · Here is a finite version of its proof. Let $z_j$ be iid, $h_j=h(z_j)$ symmetric about zero in $[-1,1]$, $\xi=1-E|h|>0$, $v=Eh^2$. On their product space let $0\preceq R(z)\preceq pI$ be measurable, finite dimensional, $p>0$ and $E\|R\|_F^2=M$. For independent fair signs $s_j$ set
$$D_s=E_z R(z)\prod_{j=1}^N(1+s_jh_j).$$
For $t>0$ put $w=(1-\xi)t/\xi$ and $b=\max_{\pm}((1-\xi)e^{\pm t}+\xi e^{\mp w})$. If $e^{2t}v\le1$, $\lambda>0$ and $p(b^N-1)\le\lambda$, then
$$\left|E_s\left(\prod_j s_j\right)\operatorname{Tr}\left[D_s^2(I+D_s/\lambda)^{-1}\right]\right|\le 2M e^{-Nt}.$$

## Why it works

CHECKED · In the Walsh basis conjugate multiplication by $D_s$ with $W_{FF}=e^{t|F|}I$, giving $D_t$. Then $I-2D_t/p$ is the expectation of $\bigotimes K(h_j)\otimes(I-2R/p)$ with $K$ having diagonal ones and off-diagonals $e^{-t}h,e^t h$. Write $L_x=\mathrm{diag}(e^{-x/2},e^{x/2})$, $a=(1,\operatorname{sgn}h)^T$. Factor $K=AB^*$ with
$$A=[\sqrt{|h|}L_t a,\sqrt{1-|h|}L_{-w}],\qquad B=A|_{t,w\mapsto -t,-w}.$$
Symmetry kills off-diagonals of both expected Grams and the choice of $w$ cancels linear drift. Both Grams are bounded by $bI$. Tensor Cauchy–Schwarz gives norm at most $b^N$. Thus $\Re(I+D_t/\lambda)\succeq I/2$ and its inverse has norm at most two.

The requested trace is the full-to-empty Walsh block trace (row full, column empty), amplified by $e^{Nt}$. Both outer factors of $D_t(I+D_t/\lambda)^{-1}D_t$ have endpoint Frobenius norms at most $\sqrt M$ by Bessel on products of $h_j/\sqrt v$, since $e^{2t}v\le1$. For $v=0$ the parity coefficient vanishes outright.

## Limits

Use rational similarity, never singular values of the conjugated matrix. Independence and the size of $M$ matter. I did not check the communication converse in full.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Open as a sector diagnostic. Condition on link cosets modulo the center and test a disjoint set of links for product signs. The first rejection test is whether the desired sector trace has this positive posterior form with $Nt$ beating $\log M$ uniformly in the cutoff. If the remaining observable depends on the sampled signs outside these factors, the proof stops. A twist estimate alone gives no untwisted pressure bound.
- CHECKED · With flat exterior and a fixed choice of trivial link coset, the two signs have weights proportional to $\exp(\pm6\beta)$. The conditional mean is $\tanh(6\beta)$, a fixed biased value. This fails the symmetric reference-law hypothesis if no further averaging is performed. A reference constructed before conditioning would still need the product law and operator bound.
