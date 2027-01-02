---
name: Weighted coercivity from a pair of shifted sign tests
does: Extract a strict weighted energy bound on one orthogonal complement from Sobolev control and a cheap reference vector.
use_when: Second variation is unavailable or imposes extra moment constraints.
kind: decay-and-gaps
field: Critical elliptic equations
status: proved
checked: Codex checked the two by two inequality, the tangent minorant and the abstract quadratic-form extension.
source: https://arxiv.org/pdf/2612.36127v1 pp. 4–6, Lemmas 2.1 and 2.3
found: 2026-12-28
---

## Statement

PROVED on the normalized unit sphere with $n\ge7$, $p=2n/(n-2)$, $\alpha=2^{-2/n}$, and $E(f)=\alpha(\|f\|_2^2+4\|\nabla f\|_2^2/[n(n-2)])$ for real $H^1$ functions. CHECKED general form of the proof. On a measure space take a quadratic form on a real linear subspace of $L^p$ satisfying
$$E(f)\ge\alpha(\|f_+\|_p^2+\|f_-\|_p^2),\qquad f_\pm=\max(\pm f,0).$$
For $u>0$ a.e. in that domain with $\int u^p=1$, and $v$ in the domain with $\int u^{p-1}v=0$,
$$E(v)\ge [1+t^2(1-E(u))]\int u^{p-2}v^2,\quad 0<t\le1,\quad t^2[n(1-\alpha^2)-1]\le1.$$
For $n\ge3$ the unshifted bound on any $v$ is $E(v)\ge\int u^{p-2}v^2-(1-\alpha)(\int u^{p-1}v)^2$.

## Why it works

CHECKED · For the shifted result scale $\int u^{p-2}v^2=1$ unless $v=0$. Put $x=v/u$, $k=4/n$, $d\nu=u^p d\mu$. Both $\int(1\pm x)^2d\nu=2$. Apply Hölder with the weights $u^{p-2}|1\pm x|^k$ to matching signs of $v\pm tu$ for each shift. Their $L^{n/2}$ norms are $\alpha^{-1}$. Averaging the two shifts bounds $\int F(x^2)d\nu$ by $E(v)+t^2 E(u)$, where for $z\ge0$
$$2^k F(z^2)=\begin{cases}
((t+z)^2(1+z)^k+(t-z)^2(1-z)^k)/2&z<t,\\
(z^2+t^2)(1+z)^k&z\ge t.
\end{cases}$$
The tangent at one has value $1+t^2$ and slope $1+(1+t^2)/n$. Above $t^2$ the sign of $F''$ is that of $(k+2)z^3+3z^2-[(2-k)z+1]t^2>0$. Below it, the even coefficients from order four of $(1+z)^{k+2}-2(1-t)(1+z)^{k+1}+(1-t)^2(1+z)^k$ are nonpositive. Concavity there reduces the tangent test to the endpoints. At zero the slack is $(1-t^2[n(1-\alpha^2)-1])/n$. Integrate using $\int x^2d\nu=1$.

For the unshifted version write $a_\pm^2=\int u^{p-2}v_\pm^2$, $s_\pm=\int u^{p-1}v_\pm/a_\pm$. Cauchy gives $\sum s_\pm^2\le1$. Hölder gives $\|v_\pm\|_p^2\ge a_\pm^2 s_\pm^{-4/n}$. For $z=(s_+,-s_-)$, $D=\operatorname{diag}(s_\pm^{-2})\ge2I-zz^T$ by the two diagonal and determinant tests. Apply operator monotonicity of power $2/n$, then the scalar chord on $[1,2]$ to the smaller matrix. Evaluate on $(a_+,a_-)$. A missing sign follows by the scalar chord bound or a limit.

## Limits

CITED · Sharp spherical Sobolev applied to the two parts gives the hypothesis. Strict improvement requires $E(u)<1$. This is not a general second variation bound with coefficient $p-1$. I did not verify the dimension-specific final polynomial comparisons.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — Direct use on a nonatomic slice with bounded transfer energy fails on tiny indicators because their squared $L^p/L^2$ ratio diverges. Testing both signs after a physical time step gives a [conditional transfer estimate](slice-persistence.md). Its Wilson input is open.
