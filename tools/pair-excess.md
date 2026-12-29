---
name: A weighted exception bound for two-copy transfer
does: Bounds the second eigenvalue and the entire excited trace from an averaged excess of a trial weight on pairs.
use_when: A useful positive comparison fails on some boundary pairs and a uniform ground state estimate is unavailable.
kind: decay-and-gaps
field: Spectral theory and lattice models
status: conditional
checked: CHECKED by Codex by hand. Lean 4.37.1 checks the finite example, rational cutoff and budget in work/Defect.lean. No Wilson bounds assumed as facts.
source: https://doi.org/10.5281/zenodo.25643977 §3.1 pp. 15–16 and https://doi.org/10.5281/zenodo.25644145 §15.3 pp. 62–63, for the potential and determinant ideas only. New deduction here.
found: 2026-12-28
---

## Statement

**CHECKED, conditional deduction.** Let $K\ne0$ be a real continuous symmetric kernel on a compact metric probability space with positive semidefinite integral operator. List its eigenvalues $\lambda_0\ge\lambda_1\ge\cdots$, padding by zeros. Choose $0<r\le\lambda_0$, $X\ge\operatorname{Tr}(K^2)/r^2$. Use ordered pairs $s=(x,x')$, $t=(y,y')$ with product measure. Define
$$
 D(s,t)=\frac{K(x,y)K(x',y')-K(x,y')K(x',y)}{2r^2},\qquad
 \sigma(s)=\int D(s,t)^2\,dt
 =\frac{K^2(x,x)K^2(x',x')-K^2(x,x')^2}{2r^4}.
$$
Here $K^2$ means operator composition. For **any** measurable weight $W$ bounded above and bounded away from zero, put
$$
 H(s)=\frac{\int |D(s,t)|W(t)\,dt}{W(s)},\qquad
 B_q=\int \sigma(s)[H(s)-q]_+\,ds .
$$
For $0\le q<\rho<1$, if $B_q\le\rho^2(\rho-q)$, then
$$
 \lambda_1/\lambda_0\le\rho,\qquad
 2\log\operatorname{Tr}K^m-\log\operatorname{Tr}K^{2m}
 \le 2(X-1)\rho^{m-2}\qquad(m\ge2\text{ integral}).
$$
A computable lower bound is $r^2=\operatorname{Tr}K^4/\operatorname{Tr}K^2$. A good Rayleigh bound may be stronger. No eigenvector is required as input.

## Why it works

**CHECKED.** If $\lambda_1>0$, take the normalized antisymmetric product $F=(f_0\otimes f_1-f_1\otimes f_0)/\sqrt2$ of real orthonormal eigenvectors. Then $DF=\theta F$ with $\theta=\lambda_0\lambda_1/r^2$. The factor $1/2$ in $D$ is essential. Two estimates on this same vector suffice.

1. Row Cauchy–Schwarz gives $\theta^2|F(s)|^2\le\sigma(s)$ almost everywhere.
2. In $\langle F,DF\rangle$ bound $2|F(s)F(t)|$ by $F(s)^2 W(t)/W(s)+F(t)^2 W(s)/W(t)$. Symmetry gives $\theta\le\int H|F|^2$.

Hence $\theta\le q+B_q/\theta^2$. For $\theta>\rho$ this contradicts the hypothesis. Since $\lambda_1/\lambda_0\le\theta$, sum $\sum_{i\ge1}(\lambda_i/\lambda_0)^m\le(X-1)\rho^{m-2}$ and use $\log(1+x)\le x$, retaining the largest eigenvalue alone in the denominator. The zero case is immediate.

**CHECKED.** For any trial $W$, a deterministic upper bound $H\le q$ outside $A$ and $H\le q+b$ on $A$ costs at most
$$\frac{b}{2}\left(\frac{\mathrm{Tr}\,K^2}{r^2}\right)^2(\nu\otimes\nu)(A),
\quad d\nu(x)=K^2(x,x)\,dx/\mathrm{Tr}\,K^2.$$
Retaining the subtracted square in $\sigma$ improves this for nearly proportional rows. One possible weight from [delayed exchanges](exchange-potential.md) is $v(x)v(x')(3-g(s))$. The present estimate also allows a nonfactorized weight and occasional failure of its pointwise bound.

## Limits

**CHECKED.** Even optimizing $W$ cannot evade a second eigenvalue with $\theta>\rho$. Absolute values can lose cancellation. The total weight is $((\mathrm{Tr}\,K^2)^2-\mathrm{Tr}\,K^4)/(2r^4)$, which can grow enormously for a short slab. For $p_j=\operatorname{Tr}K^j$, even the best possible $X$ is at least $p_2/\sqrt{p_4}$. The trial $r^2=p_4/p_2$ costs $X=p_2^2/p_4$. Distinguish a poor trial from a proof that every trial fails.

**CHECKED abelian control.** The circle heat operator at time $t>0$ has multipliers $e^{-tn^2}$ on the integer Fourier modes. As $t\downarrow0$, $\theta\ge e^{-t}\to1$ and $X\ge\sum_n e^{-2tn^2}\to\infty$. Thus every fixed $\rho<1$ fails for sufficiently short steps, even with the best normalization. This tests the criterion on a simple abelian kernel. It makes no claim about the four-dimensional U(1) theory.

## Tried on

- Four-state walk (2026-12-28). **CHECKED, worked.** Use the matrix with successive rows $(3,1,0,0),(1,2,1,0),(0,1,2,1),(0,0,1,3)$ divided by four. It is positive semidefinite by diagonal dominance. For uniform measure use four times the transition entries as density. Take $r=1,X=2$ and $W(i,j)=\max(1,|i-j|)$ on sites $0,1,2,3$. At $q=7/8$ only $(1,2),(2,1)$ exceed $q$, both with $H=1$. Each has integrated row mass $40/1024$ including the pair probability. Thus $B_q=5/512<8/729=\rho^2(\rho-q)$ for $\rho=8/9$. Period $m=70$ suffices for $1/1500$. [Lean](../work/Defect.lean) checks the integer rows, cost, rational implication and $3000\cdot8^{68}\le9^{68}$, with [log](../work/defect-2.log). The operator step is by hand.
- Yang–Mills (2026-12-28). **ARGUED, open.** At $D=mu$, $K=T^u$ on each of the four spatial rectangles in [exchange-potential](exchange-potential.md), try a weight from a distance between smeared gauge-invariant boundary signals plus a positive floor. With $q=7/8$ and $B_q\le8/729$, either $m=70,\ X\le2$ or $m=138,\ X\le3001$ suffices on every rectangle. The latter uses the 68th power bound twice. Test the short trace first. Then look for separated flux sectors with a large **integrated** excess, even if their unweighted probability is small. A trial whose certified lower excess exceeds the budget fails. No control uniform in cutoff or selective for SU(2) has been obtained.
