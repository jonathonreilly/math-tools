---
name: Transfer purity from coarse observations or centered Gram tests
does: Bound the full fourth trace by observable dependence plus the square-root energy left out of the observation space.
use_when: The slab endpoints have measurable low modes but the unobserved microscopic multiplicity cannot simply be discarded.
kind: decay-and-gaps
field: Transfer operators and conditional probability
status: conditional
checked: CHECKED by Codex. Derived the sharper coarse constant, the centered alternative and a binary obstruction. Lean checked algebra only in work/Affinity.lean.
source: https://hexagonmath.org/2612.09654v1 §3, second moment (inspiration only). Earlier entry cites https://mathpreprints.org/BKLBZ.GBSDP/ §4.3 and https://mathpreprints.org/JWDXX.CGRMH/ §4 for inspiration. Transfer comparison derived locally.
found: 2026-12-28
---

## Statement

CHECKED, conditional application. Let $K$ be a nonzero real nonnegative Hilbert–Schmidt kernel between standard probability spaces. Write $Z=\|K\|_{HS}^2$, $P$ for the pair law with density $K(x,y)^2/Z$ relative to the original product measures, $Q=\mu\otimes\nu$ for the product of its marginals, $g=\sqrt{dP/dQ}$. Drop null marginal sets. Let
\[
 R=\operatorname{Tr}((K^*K)^2)/Z^2,\qquad h=1-E_Qg.
\]
Observe a feature of each endpoint and condition on their joint sigma field $\mathcal C$ under $Q$. Independent endpoint randomness can be appended. Put
$a=E_Q[g\mid\mathcal C]$, $b=\sqrt{E_Q[g^2\mid\mathcal C]}$, $h_c=1-E_Q b$, $t=E_Q(b^2-a^2)$. Then
\[
\max(h_c,t/2)\le 1-R\le 4h\le (4+2\sqrt2)(h_c+t).
\]
For $-\log R\le 1/1500$, it suffices that $h_c+t\le1/10252$.

CHECKED alternative for a closed linear space containing constants, even when not closed under products. Let $t$ instead be the squared projection residual for $g$ in $L^2(Q)$. If every $Q$-centered unit vector of that space has second moment under $P$ at most $3/2$ and mean of absolute value at most $\eta$ under $P$, then $2h\le5t+16\eta^2$. It suffices that $5t+16\eta^2\le2/6001$.

CHECKED positive projection. If the projection is nonnegative and $P$-integrable, drop the second moment hypothesis and use $3t+\eta^2\le2/6001$. For a feature sigma field $\eta^2$ is the chi-square divergence of the observed joint law from its product, by the variational formula on centered functions. With either mean test the bound on the mean is $|E_Pw|\le\eta$.

CHECKED one-end calculation for symmetric $K$ on identical spaces. Let $m$ be the marginal density relative to the original measure, and $\{f_i\}_{0\le i\le q}$ orthonormal in the marginal law, $f_0=1$, all bounded. Take $V$ spanned by the products $f_i(x)f_j(y)$. Write
\[
d=1-\frac{\sum_i\|K(f_i\sqrt m)\|_2^2}{Z},
\quad C_{ij}=E_P[f_i(x)f_j(y)]\quad(i,j>0).
\]
Then $t\le2d$ and $\eta^2=\sum_{i,j>0}C_{ij}^2$ for the best mean bound. In particular $6d+\sum C_{ij}^2\le 2/6001$ suffices when the fitted amplitude is nonnegative. Normalized cell indicators rotated to include the constant have this property.

## Why it works

CHECKED. Change endpoint measures by unitary multiplication by the square roots of their densities to represent the normalized kernel by $g$. The row and column $L^2$ norms are one almost everywhere. Testing on constants gives $R\ge(1-h)^4$. In the four-cycle integral the other three factors pair a unit row and column through a norm-at-most-one operator, so $R\le E_Qg$. Also $0\le a\le b$, $h_c\le h$, $t\le1-(E_Qg)^2\le2h$.

Write $u=1-b$, $d=b-a$. For $C=1+1/\sqrt2$,
\[
2C(u^2/2+b^2-a^2)-2(u^2/2+d)
=(C-1)(u-\sqrt2d)^2+(4C-2)ad.
\]
Here $u+d+a=1$. Integrate using $E_Q u^2=2h_c$. This improves the previous factor 7. The rational relaxation $C=41/24$ has a denominator-cleared square certificate in Lean. For either test $h\le1/6001$ implies $-\log R\le4h/(1-h)\le1/1500$. For linear observation spaces use [the amplitude calculation](amplitude-gram.md).

CHECKED. Orthogonal projection in the first coordinate loses exactly $d$ by unitary change of measure and Parseval. The second projection commutes with the first and loses at most another $d$ by symmetry and contraction. The pure single-end means are zero. The remaining coordinates of the mean functional in the orthonormal product basis are precisely $C_{ij}$. For a partition, $d$ also equals the average of
\[
1-\frac{K^2(x,x')}{\sqrt{K^2(x,x)K^2(x',x')}}
\]
with $x$ drawn from the marginal and $x'$ independently redrawn within its cell. Here $K^2$ means the kernel of the **operator square**, defined by the row inner product. The identity is the conditional variance formula for the unit rows of $g$. This exposes the needed within-cell estimate without a likelihood ratio for the two observed features.

ARGUED way to bound $t$ for a feature sigma field. If both conditional marginals admit Poincaré constants $C_x,C_y$ depending on the features, tensorize on each independent product fiber. For positive differentiable densities in the form domains,
\[
t\le\tfrac14 E_P[C_x|\nabla_x\log(dP/dQ)|^2+C_y|\nabla_y\log(dP/dQ)|^2]
\]
using only derivatives along the unobserved directions.

## Limits

CHECKED. On two uniform signs with $g=\sqrt{1+\rho xy}$, $0<\rho<1$, trivial observations give $h_c=0$, $t=(1-\sqrt{1-\rho^2})/2$ and $1-R=\rho^2/2$. Dropping $t$ fails even in dimension two. Retaining $xy$ makes $t=0$ but then $\eta=\rho$. No cutoff-uniform estimate is claimed. The earlier proof's external sources and computations were not replayed.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED sufficient finite-rectangle budgets, open dynamically. On an even side take $K=T^{D/2}$ at each of the four doublings. A centered retained unit observable with absolute mean exceeding $1/\sqrt{8\cdot6001}$ rules out the signed Gram budget even for zero residual. For the positive fit budget the corresponding threshold is $\sqrt{2/6001}$. See [the finite-volume test](../coverage.md#finite-volume-test).
- Mixing of discretized fields (2026-12-28) — ARGUED, untested. Retain physical low frequencies and check whether the conditional gradient cost grows with the cutoff.
