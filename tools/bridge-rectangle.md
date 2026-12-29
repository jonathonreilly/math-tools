---
name: Thermal purity from a bounded four-bridge contrast
does: Expresses a trace defect as a bounded loss of an integrated four-term difference of pinned seam means on two ordinary samples.
use_when: One-end free energies are large but terms depending on both ends could be small.
kind: decay-and-gaps
field: Statistical mechanics and probability
status: conditional
checked: Hand derivation of the identity, constants, additive projection and rare-label check. No cutoff bound or Lean replay.
source: 27 December 2026 scan §14, combining the cut in https://doi.org/10.5281/zenodo.25687462 §5.1 with the library swap affinity and stopped pairing identities.
found: 2026-12-27
---

## Statement

CHECKED by hand. On a compact space with probability reference take a smooth-in-parameter, strictly positive continuous kernel family $K_k$, $0\le k\le1$, with continuous first derivative, $K_0(x,y)=u(x)v(y)$, $K_1=K$ symmetric. Put $F_k=\partial_k\log K_k$, $J=K^2/\|K\|_{\rm HS}^2$ pointwise, $\mu$ its marginal, $R=\mu\otimes\mu$, $M=(J+R)/2$. Draw $(x,y),(x',y')$ independently from $J$. Let $W=\int_0^1(F_k(x,y)+F_k(x',y')-F_k(x,y')-F_k(x',y))\,dk$. Then $B=\operatorname{Tr}(K^4)/\|K\|_{\rm HS}^4$ satisfies
$$
 \tfrac13 E\min(1,W^2)\le 1-B=E(1-\operatorname{sech}W)\le E\min(1,W^2/2).
$$
For measurable square-integrable one-end subtractions with finite integrated norm, $d=\int_0^1\|F_k-f_k(x)-g_k(y)\|_{L^2(M)}dk$ gives $B\ge(1-d^2)_+^4$.

There is also a bounded one-pair test. With $\ell(t)=1-\operatorname{sech}t$, $U=\int_0^1 F_k\,dk$ and $\mathcal E=\inf_{f,g}E_M\ell(U-f(x)-g(y))$ over measurable real one-end functions, one has $\mathcal E\le1-B\le16\mathcal E$.

## Why it works

The starting log cancels, so $W=\tfrac12\log(P/Q)$ for $P=J\otimes J$ and its endpoint swap $Q$. Now $\sqrt{PQ}=(P+Q)\operatorname{sech}W/2$ and either law gives the same even expectations. Integrating yields the four-cycle. Use $\cosh z\ge1+z^2/2$ and $|\tanh z|\le|z|$. For the second estimate $z=(J-R)/(J+R)$ is orthogonal in $M$ to every one-end term and $\operatorname{arctanh}z=\log K$ modulo such terms. Then $\|z\|_2^2\le E_M[z\operatorname{arctanh}z]\le d\|z\|_2$. The affinity to $R$ is at least $1-\|z\|_2^2$. Apply the slice-product inequality.

For the one-pair bound the residual $\frac12\log(J/R)$ is admissible and costs $1-\int\sqrt{JR}\le1-B$. Conversely $\sqrt\ell$ is even, increasing and concave on the positive half-line, since its derivative there is $\cosh(t/2)/(\sqrt2\cosh^{3/2}t)$. Subadditivity on absolute values and Cauchy–Schwarz bound the loss of the rectangle by four times the sum of its four individual losses after subtraction. Two pairs have each law.

## Limits

A law with a rare almost conserved label can have arbitrarily large log costs on mismatched pairs. The bounded identity remains valid. The exterior sampling law is fixed throughout. Estimates under that law need not hold under a pinned bridge. Fit the same functions on both parts of $M$. This is a population infimum. An unrestricted function can memorize distinct first coordinates in a finite sample. Use complete rectangles or evaluate fixed functions on fresh pairs. For a nearly perfectly shared uniform label on $N$ states, one constant can fit the diagonal at negligible loss under $J$, another fits the complement with loss at most $1/N$ under $R$, yet $B$ approaches $1/N$.

## Tried on

- Yang–Mills (2026-12-27), ARGUED. For $K_k=T^aT_kT^b$, $a+b=D/2-1$, nonnegative integers $a,b$, weaken one electric step to $k\beta$. Then $F_k=-\beta$ times its conditional mean action defect. Open. An exceptional probability $\le1/250$ and remaining unnormalized squared cost $\le1/100$ suffice. Reject if $\Pr(|W|\ge w)(1-\operatorname{sech}w)>1-e^{-1/100}$ at a tested size.
- Yang–Mills negative control (2026-12-27), CHECKED conditional on [Ursachi, paper 35, (1) and (40)](https://zenodo.org/records/25678277/files/35_The_Wilson_Score_on_Growing_Tori.pdf). For even $D\to\infty$ with $D^2\log(2D)=o(\beta)$, the reported SU(2) estimate implies $\Pr(W\le(3/2-\epsilon)\log\beta)=O(\beta^{-\epsilon}/\log\beta)$ for every $\epsilon>0$ by $E e^{-W}=B$. A uniform small-contrast claim extending into this window fails under that input.
