---
name: Spectral threshold defect without nested layers
does: Converts a square of integrated matrix errors to a single spectral defect minus a pairwise overlap even for noncommuting layers.
use_when: A family of positive contractions is close to spectral cuts only in average and off-diagonal errors must also be paid for.
kind: comparison
field: Matrix analysis
status: proved
checked: Codex verified the ordered-pair expansion, row bound, sign restriction, triangular mixture and both failure tests by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mahler-Conjecture-for-General-Convex-Bodies-September-22-2026/paper.pdf §5.3, equation (15), §6.2, positive blocks and weighted diagonal bounds
found: 2026-12-26
---

## Statement

**PROVED** steps, stated for finite layers. Take real symmetric $B$ of finite size, measurable real symmetric $0\preceq P_z\preceq I$ on a finite interval $J$, $Q_z=1_{(-\infty,z]}(B)$ and $E_z=P_z-Q_z$. Let $f$ be continuously differentiable on $\mathbb R$ with $f'$ supported in $J$, $M=-\int_J E_z f'(z)\,dz$ and $\Lambda$ any fixed symmetric weight. With $\circ$ the symmetrized product,
\[
\begin{split}
 \operatorname{tr}(\Lambda M^2)
 &=2\int_J f'(z)\operatorname{tr}\big(\Lambda(E_z\circ(f(B)-f(z)I))\big)\,dz\\
 &\quad-2\int_{x<z\text{ in }J} f'(x)f'(z)
  \operatorname{tr}\big(\Lambda(P_x\circ(I-P_z))\big)\,dx\,dz .
\end{split}
\]
In an eigenbasis of $B$, $B_{ii}=x_i$, any $w_i\ge0$ and $z$ off the spectrum, put $a_i=|x_i-z|$. Then
\[
 \sum_{ij}(a_iw_i+a_jw_j)|(E_z)_{ij}|^2/2
 \le\sum_i w_i(x_i-z)(E_z)_{ii}.
\]

## Why it works

For $x<z$, $Q_xQ_z=Q_x$. Expand
$E_x\circ E_z+P_x\circ(I-P_z)=P_x\circ(I-Q_z)+(I-P_z)\circ Q_x$.
Integrating either half against the derivative and using scalar spectral calculus gives the first identity. Equivalently substitute $f(B)-f(z)I=\int(1_{z\le l}I-Q_l)f'(l)\,dl$ and pair the two orders. Since $P_z^2\preceq P_z$, $(E_z^2)_{ii}\le\operatorname{sgn}(x_i-z)(E_z)_{ii}$. Multiply by $a_iw_i$ and symmetrize.

## Limits

For identity weight and monotone $f$ the subtracted integral is nonnegative before subtraction. This sign may fail with a general positive weight. For projections onto $(1,0)$ and $(1,1)/\sqrt2$ the Jordan product has negative determinant, so testing on its negative eigenspace reverses the sign (**CHECKED**). Infinite layers require integrability. The card does not assert the paper's scalar profile estimates.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** Compare soft cutoffs of successive blocked transfer operators in a common Hilbert space with spectral cuts of a fixed reference. Use an unweighted trace first and check the sum over all modes, including multiplicities. No common reference or uniform defect estimate established.

**CHECKED** finite sufficient test. Let the two lowest eigenvalues of an auxiliary $B$ be $l<h$, with the lowest simple. Write $Q$ for its ground projection, $d=h-l$, $m(z)=\min(z-l,h-z)$ and $w(z)=4m(z)/d^2$ on $(l,h)$. Suppose a scaled positive half power $K=(T^D)^{1/2}/s$, $s>0$, is a mixture $\int w(z)P_z\,dz$ of positive contractions. Put $D_z=\operatorname{tr}((B-zI)(P_z-Q))$. The row inequality gives $m(z)\|P_z-Q\|_{\rm HS}^2\le D_z$. Since $\int w=1$, Cauchy–Schwarz gives
\[
 \|K-Q\|_{\rm HS}^2\le
 \left(\int w/m\right)\left(\int wD_z\right)
 =\frac4d\int wD_z .
\]
Thus $\int wD_z\le d\|K\|_{\rm HS}^2/16000$ suffices for relative squared error $1/4000$. This requires an auxiliary comparison and the actual mixture. Postulating a gap for the target operator would be circular.

**CHECKED** failure tests. With $B=\operatorname{diag}(-\delta,\delta)$ at $z=0$, a rank-one projection rotated by $\theta$ from $Q$ has $D_0=2\delta\sin^2\theta$ but squared error $2\sin^2\theta$. Even a pure state can defeat a poorly aligned reference. Separately, for $K=\operatorname{diag}(1,N^{-1/2},\dots,N^{-1/2})$ with $N$ small entries, the operator norm error against $Q$ tends to zero while the squared Hilbert–Schmidt error stays one. The purity of $K^2/\operatorname{tr}K^2$ is $(1+1/N)/4$.

