---
name: Commute two steps and measure the midpoint variance gain
does: does: Obtain a variance gain for any central SU(2) step law with noncentral mass, even on a single conjugacy class.
use_when: use_when: A commutator law may be singular relative to the step law but moving in two color directions has positive probability.
kind: decay-and-gaps
field: Compact-group probability
status: conditional
checked: CHECKED by Codex by hand, with swap, scalar bounds, tensor and quaternion arithmetic in Lean
source: Original deduction in this batch, inspired by https://arxiv.org/pdf/2612.41357 · Appendix G (separating positive spin contributions), extending LIBRARY/tools/commutator-law.md of 2026-12-22 and its bridge-swaps.md argument
found: 2026-12-26
---

## Statement

**CHECKED** by hand. This is a new application of character estimates to the library's bridge comparison. No such random walk theorem is asserted in the scattering paper.

Start at Haar measure on $SU(2)$. Let $P$ be right convolution by any conjugation-invariant probability $\kappa$, $K=(I+P)/2$, and $m=\int\sin^2 r\,d\kappa$ with eigenvalues $e^{\pm ir}$, $0\le r\le\pi$. For consecutive states $X,Y,Z$ of the stationary $K$ walk and $f\in L^2$ put
$$A=\mathbb E\operatorname{Var}(f(Y)\mid X,Z),\quad B=\tfrac12\mathbb E|f(X)-f(Z)|^2.$$
Then with $\delta=m^2/120$,
$$A\ge B/2+\delta\operatorname{Var}(f),\qquad
\|K\|_{1^\perp}^2\le 1+\delta-\sqrt{\delta^2+4\delta}.$$
The same comparison holds on finite independent products using the minimum $\delta$ of the factors.

**CITED** original general-group option, retained here. On a compact metrizable group with inversion-symmetric central $\kappa$, if the law of $b^{-1}aba^{-1}$ for independent $a,b\sim\kappa$ dominates $\beta\kappa$, $0<\beta\le1$, then $\|K\|^2\le(16-\beta)/(16+\beta)$ off its fixed space.

## Why it works

**CHECKED · Swap.** Use independent lazy increments $a,b$ so that $Y=Xa$, $Z=Xab$. Conditional on $X,Z$, all of $Y_0=Xa,Y_+=Xb,Y_-=Xaba^{-1}$ have the correct midpoint law. The inverse maps $(a,b)\mapsto(b,b^{-1}ab)$ and $(a,b)\mapsto(aba^{-1},a)$ preserve the product and joint distribution by centrality. For $u,v,w$ the three $f$ values minus the conditional mean,
$$2|u-v|^2+2|u-w|^2+|v-w|^2=8|u|^2+4|v|^2+4|w|^2-|2u+v+w|^2.$$
Both differences from $Y_0$ have expected square $2B$ since their relative increments have the two-step law and are independent of $Y_0$. Hence $A\ge B/2+J/16$, where
$$J=\mathbb E|f(Y_+)-f(Y_-)|^2
=\tfrac14 \mathbb E_{a,b\sim\kappa}\|f(\cdot\, b^{-1}aba^{-1})-f\|_2^2.$$
Only both nonlazy choices contribute. Under measure domination $J\ge\beta\langle f,(I-P)f\rangle/2\ge\beta B/2$, since $I-P-(I-K^2)=(I-P)^2/4$. The ratio $A\ge(1/2+\beta/32)B$ gives the original bound by the prediction inequality below.

**CHECKED · Angular replacement for domination.** In unit quaternions with independent uniform axes, let $t$ be their dot product, uniform on $[-1,1]$. For step angles $r,s$, put $v=\sin^2r\sin^2s$. Conjugating the second axis by the first rotates it through $2r$, so the commutator angle $z$ satisfies $\cos z=1-2v(1-t^2)$. Thus
$$\mathbb E(\sin^2 z\mid r,s)=4(2v/3-8v^2/15)\ge 8v/15.$$
The commutator distribution is central. **CITED** [Peter–Weyl and the SU(2) character formula, Debray notes §§7, 9, (9.2)](https://adebray.github.io/lecture_notes/m392c_RT_notes.pdf#page=18) diagonalize its convolution with scalar $\mathbb E\chi_d(z)/d$ in each dimension $d$ by Schur's lemma. The $d$ summands have arguments $(d-1-2j)z$, $0\le j<d$. For $d\ge2$ group them into consecutive pairs and, if necessary, one triple. A pair has modulus $2|\cos z|\le2-\sin^2z$. A triple has modulus $|3-4\sin^2z|\le3-2\sin^2z$. Hence
$$1-\chi_d(z)/d\ge\tfrac12\sin^2z,\qquad
J\ge\tfrac{2}{15}m^2\operatorname{Var}(f).$$

**CHECKED · Spectrum and products.** Predicting the middle from both ends by $g(X)+g(Z)$ with $g=K(I+K^2)^{-1}f$ gives $A\le\langle f,(I-K^2)(I+K^2)^{-1}f\rangle$ by expansion. At squared spectral value $x$ off constants this forces $(1-x)^2\ge2\delta(1+x)$, giving the displayed root. In the domination version cancel $1-x$ only away from $x=1$.

Let $M$ be conditional expectation from the middle to both endpoints followed by its adjoint, so $A=\langle f,(I-M)f\rangle$. Both $M$ and $K$ tensor. On centered functions $0\le M\le p(K^2)$ with $p(x)=1/2-\delta+x/2$, and $M1=1$. Decompose a product into factors constant or centered. On centered factors tensor the positive inequalities and use $p(x)p(y)\le p(xy)$ on $[0,1]^2$ by checking all four corners of the bilinear difference. No commutation of $M$ and $K$ is needed.

## Limits

**CHECKED** comparison with the older test. For a fixed angle in $(0,\pi)$ the commutator angle has no atom at that angle, so measure domination fails. The old example with angle uniform on $[\pi/3,\pi/2]$ still permits $\beta=1/10$. Differentiating the distribution of $|t|$ gives density $\sin z/(4v\sqrt{1-\sin^2(z/2)/v})$ inside the support. On this interval $v\ge9/16$ and the density exceeds $1/5$, while the interval length exceeds $1/2$. For that law $m\ge3/4$ also gives $\delta\ge3/640$.

This argument targets the bridge inequality. For the independent walk alone the same character bound applied directly to $\kappa$ gives the simpler $\|K\|_{1^\perp}\le1-m/4$. Central increments on a single tiny angle have $m^2=\sin^4 r$, so the bridge gain degenerates. On an Abelian group $J=0$.

**CHECKED · Correlated steps.** On two Haar factors take a common lazy increment with probability $1-\epsilon$ and two independent lazy increments otherwise. Use moving class angle $\pi/2$ throughout. Each single factor has $m=1$. The relative character $f(p,q)=\operatorname{Tr}(pq^{-1})$ has eigenvalue $1-3\epsilon/4$, since the common step cancels and the mean lazy matrix is $I/2$. The prediction bound forces $(A-B/2)/\operatorname{Var}(f)\le9\epsilon^2/16$. Thus broad one-factor motion alone is insufficient, even for this function invariant under simultaneous conjugation. See [the two-link calculation](../transfer-test.md) and the [finite algebra](../work/Relative.lean).

## Tried on

- **CHECKED · Singular SU(2) walks (2026-12-26), worked.** A single angle $\pi/2$ gives $\delta=1/120$ in any finite independent product. Pure center steps give zero by this test.
- **ARGUED · Yang–Mills (2026-12-26), open.** Attempt the [lagged comparison](lagged-midpoint.md) on physical-scale, gauge-invariant slice observables. Reject a move that is pure gauge or whose common conditional mass goes to zero. The [transfer test](../transfer-test.md) specifies the permissible defect. The Wilson bridge has no established independent central factorization.
