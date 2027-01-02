---
name: A logarithmic primitive for square divisibility
does: Upgrade a Frobenius discrepancy of a Laurent residue to two full powers of the dilation, including its multiplier.
use_when: A rational geometric sum has a nodal denominator and its factors become binomials after changing variables.
kind: algebraic
field: Arithmetic of Laurent series
status: proved
checked: CHECKED the Jacobian, integration by parts and multiplier extraction by hand. No independent check of the ramified or cubic calculation.
source: https://hexagonmath.org/2612.09702v1 §3, The full square normalization at every height, and §4, The cubic normalization
found: 2026-12-29
---

## Statement

PROVED. Let $R=(2x-y)(2y-1)(2-x)/(xy)$ and $s_n(i,j)=[x^iy^j]\sum_{k=0}^{n-1}R^k$. For $n\ge1$, $i,j\in\mathbb Z$ and odd prime $p$,
$$s_{pn}(pi,pj)-(p/3)s_n(i,j)\in p^2\gcd(n,i,j)^2\mathbb Z_p,$$
where $(p/3)$ is the Legendre symbol.

CHECKED reusable step for $p>3$. Work in a $p$-adically complete integral differential algebra over an unramified integer ring with a residue killing exact two-forms. For a unit $G$, a Frobenius lift $\varphi$ with $d\varphi(G)\in p\Omega^1$ and $G^p/\varphi(G)\in1+p\mathcal A$, require
$$\log(G^p/\varphi(G))\,\Omega=d\gamma,\qquad \gamma\in p\Omega^1.$$
Then $\mathrm{Res}((G^{pN}-\varphi(G)^N)\Omega)$ belongs to $p^2N^2$ times the integer ring for each positive $N$.

## Why it works

Expand the exponential. The terms of order at least two already have the required valuation since $k-v_p(k!)\ge2$ for $k\ge2$. The linear term integrates to $-N\,\mathrm{Res}(d(\varphi(G)^N)\wedge\gamma)$, supplying the missing $pN$.

Put $N=\gcd(n,i,j)$. Use $G=x^{-i/N}y^{-j/N}$ and $GR^{n/N}$ separately with $\omega=d\log x\wedge d\log y/(1-R)$. In the pencil $t=x-1,k=(y-1)/t$, write $L=k^2-k+1$, $M=k(2-k)$, $Z=(L/t+M)/((1-k)(2k-1))$. The denominator $xy(1-R)=2t^2(L+Mt)$ and $dx\wedge dy=t\,dt\wedge dk$ give $\omega=-d\log Z\wedge dk/(2L)$. For roots $\eta,\bar\eta$ of $L$, take $W=(k-\eta)/(k-\bar\eta)$ and $\Omega=d\log Z\wedge d\log W$. The scalar $-1/(2(\eta-\bar\eta))$ supplies the Frobenius sign.

PROVED. In residue order $Z-1$ first, then $W-W(1)$, Frobenius raises $Z,W$ to $p$th powers and acts on coefficients. Factors reduce to $1-H(W)/Z$ with $H$ a product of powers of $1-\lambda W$, $\lambda^6=1$. For $U,1-U$ units integrate the basic logarithmic difference against $d\log U$ by $-p\sum_{p\nmid j,j>0}U^j/j^2$, evaluated by one period modulo $p^d$ divided by $1-U^{p^d}$. Expand the remaining discrepancy of $H$ in its logarithm to build $\gamma$.

## Limits

The primitive needs its factor of $p$. A formal antiderivative with unbounded denominators is insufficient. At 3 the paper integrates twice in a different chart. Its Catalan result needs additional cancellation between residue classes modulo three.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use for real Wilson pressure. Coefficientwise congruences supply no archimedean smallness, even if the block multiplier is arbitrarily divisible.
