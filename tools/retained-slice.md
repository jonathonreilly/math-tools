---
name: Loss invisible to short periodic resampling
does: Bounds the trace variance that a resampling can see when it preserves a nearby time slice.
use_when: A positive transfer has a bounded shorter-period trace ratio and a candidate comparison redraws a thin region.
kind: decay-and-gaps
field: Transfer operators and lattice gauge theory
status: proved
checked: CHECKED by Codex by hand for the trace and conditional arguments. Retained.lean checks the finite weighted inequality in an ordered ring.
source: https://doi.org/10.5281/zenodo.25652388 §3.2 for the signed Gram correction idea only. The periodic transfer estimate and counterexample are derived here.
found: 2026-12-26
---

## Statement

**CHECKED, separate derivation.** Let $T$ be a positive semidefinite self-adjoint integral operator on a compact metric space with a full-support probability measure. Assume its real continuous kernel is strictly positive. Normalize $\|T\|=1$, use $K_m$ for its power kernels and $Z_m=\operatorname{Tr} T^m$. Take integers $D\ge 2$, $1\le s<D$. On the periodic $D$-step path let $X,Y$ be states $s$ steps apart, so their density is $K_s(x,y)K_{D-s}(x,y)/Z_D$. Let
$$h(x)=\sqrt{K_D(x,x)},\qquad r(x,y)=K_D(x,y)/(h(x)h(y)).$$
Write $r(x,y)=\langle\psi_x,\psi_y\rangle$ for unit Gram vectors and $F(x)=|\psi_x\rangle\langle\psi_x|$ with Hilbert–Schmidt norm. For any information $\mathcal E$ revealing $Y$, set
$$V=\mathbb E\|F(X)-\mathbb E[F(X)\mid\mathcal E]\|^2,\quad B=\operatorname{Var}(\mathbb E[F(X)\mid\mathcal E]),\quad t=Z_{D+s}/Z_D.$$
Then
$$
\mathbb E r(X,Y)^2\ge t^3,\qquad
1-Z_{2D}/Z_D^2=B+V,\qquad 0\le V\le2(1-t^3).
$$
If $D$ is even and $\log(Z_{D/2}^2/Z_D)\le S$, then $V\le6 S s/D$. Any $X'$ with the same conditional law as $X$ given $\mathcal E$ satisfies $\mathbb E[1-r(X,X')^2]\le 2V$. Conditional independence is unnecessary.

## Why it works

**CHECKED.** The marginal has density $h^2/Z_D$. Two independent draws give mean squared overlap $Z_{2D}/Z_D^2$, proving the variance identity. The operator $R=T^{D-s}-T^D$ is positive semidefinite. Its kernel can change sign. Yet
$$\iint K_s(x,y)R(x,y)r(x,y)^2\,dx\,dy\ge0$$
because the integrand is a Gram kernel, a product of three such kernels. Here $dx,dy$ denote the base measures. This is the crucial sign. Dropping this term from the periodic overlap gives a lower bound $\int r^3\,dw$, where
$$dw=K_s(x,y)h(x)h(y)\,dx\,dy/Z_D,\qquad
\int dw=\langle h,T^sh\rangle/Z_D\le1,\qquad\int r\,dw=t.$$
Since $r,t\ge0$, integrate $(r-t)^2(r+2t)\ge0$. This gives $\int r^3\,dw\ge t^3$. The same proof works with finite Gram matrices and counting measure. In the continuous case Gram positivity follows by approximating point masses using normalized small balls or by the spectral expansion of a continuous positive kernel.

Predict $F(X)$ by $F(Y)$. Its mean squared error is $2(1-\mathbb E r^2)$, so conditioning can only improve the bound. For the coupling compare both draws to their common conditional mean and use the squared triangle bound. Log convexity of the trace powers gives
$$-\log t\le(2s/D)\log(Z_{D/2}/Z_D)\le s S/D,$$
since $2\log(Z_{D/2}/Z_D)=\log(Z_{D/2}^2/Z_D)-\log Z_D$ and $Z_D\ge1$ under the chosen normalization. Apply $1-e^{-u}\le u$. The half-period ratio and normalized cosines do not depend on the normalization of $T$.

## Limits

**CHECKED.** For even $D$, on two states with counting measure use the symmetric stochastic matrix with diagonal $(1+\lambda)/2$ and off-diagonal $(1-\lambda)/2$, $\lambda=2^{-1/D}$. A probability base measure just doubles its kernel. Then $Z_D=3/2$, $Z_{D/2}=1+1/\sqrt2$ and the loss is $4/9$. For $s=o(D)$, $V$ tends to zero and $B$ tends to $4/9$. A vanishing cost for every such operation can coexist with a large global loss. This is a counterexample for transfer assumptions only.

The Lean lemma Retained.retained verifies the tangent inequality, finite summation, sum of squares sign and combination with the prediction inequality. The operator factorization, measure arguments, convexity and model identification were checked on paper.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED, conditional on a shorter-box bound. For sides $D=2d$ with $16\log Z(d)-\log Z(2d)\le S$ for the cubes, the four rectangles have shorter-period budgets at most $3^j S$ for $j=0,1,2,3$, as derived in coverage.md. Thus retaining any slice $o(D)$ steps away leaves all but $o(1)$ of the loss in $B$ for fixed $S$. This rules out using cheap thin updates alone. A useful comparison must also control $B$ or change the conditioning. The calculation treats U(1) identically.
