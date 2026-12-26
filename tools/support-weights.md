---
name: Sharp diagonal damping on matrix support
does: Bound a two-sided diagonal weighting by the largest weight product on an allowed matrix entry, with constant one.
use_when: The two worst weights cannot meet by an exact selection rule, and absolute values destroy operator cancellation.
kind: bound
field: Harmonic analysis and quadrature
status: proved
checked: CHECKED by Codex via an independent averaging representation, including the Schatten extension.
source: https://arxiv.org/pdf/2612.40907v1 §4.4 Lemma 16 and Theorem 17, pp. 24–25, Appendix B.6 p. 59
found: 2026-12-26
---

## Statement

PROVED. For a finite rectangular complex matrix $E$, nonnegative diagonal $A=\mathrm{diag}(a_i),B=\mathrm{diag}(b_j)$ and $a_i b_j\le u$ wherever $E_{ij}\ne0$, $u\ge0$,
\[
 \|AEB\|_{2\to2}\le u\|E\|_{2\to2}.
\]
The constant is attained by a single allowed entry of maximal product.

CHECKED extension. The same holds in any unitarily invariant matrix norm, in particular every Schatten $p$ norm for $1\le p\le\infty$. Scalar diagonal weights may act on orthogonal blocks of arbitrary finite sizes.

## Why it works

PROVED. Project to rows with $a_i>t$. These see only columns with $b_j\le u/t$. Bound the resulting map by $\|E\|$ and integrate the squared norm against $2t\,dt$. Each positive column weight contributes $b_j^2\int_0^{u/b_j}2t\,dt=u^2$.

CHECKED independently. For positive weights and $u>0$ put $x_i=\log(a_i/u)$ and $y_j=-\log b_j$. On the support $x_i\le y_j$, so $a_ib_j/u=e^{-|x_i-y_j|}$. This is the characteristic function of a standard Cauchy variable $T$ at $x_i-y_j$. Hence $AEB/u$ averages $\mathrm{diag}(e^{iTx_i})E\mathrm{diag}(e^{-iTy_j})$. Convexity gives the claim without counting indices. Zero weights amount to orthogonal compression, contractive by averaging a sign flip, and $u=0$ is immediate.

## Limits

Approximate zeros require an explicit error norm. For $E=E_0+F$ with exact support only on $E_0$, pay $u\|E_0\|+\|A\|_{\rm op}\|B\|_{\rm op}\|F\|$. An arbitrary bounded entrywise multiplier need not contract. The paper combines this step with a sampling inequality and a zonal harmonic detecting the first failed quadrature degree. I did not check the entire sampling theorem.

## Tried on

- Yang–Mills (2026-12-26). CHECKED on the SU(2) central character model, open on Wilson blocks. In the orthonormal character basis indexed by twice spin, multiplying by $\chi_h/(h+1)$ connects $j,k$ only when $j+k\ge h$ by the character product rule. For $D_t(j)=e^{-t j(j+2)}$, $t>0$, the two-sided factor is at most $e^{-t h(h+4)/2}$ since twice the sum of the Casimirs is $(j+k)(j+k+4)+(j-k)^2$. Test on a blocked interface with spin multiplicities retained. A fixed $h$ at $t\downarrow0$ kills uniform gain. U(1) has an analogous shift bound, so seek additional savings from fusion amplitudes. See the finite test in the reading record.
