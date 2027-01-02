---
name: A two-slice criterion for trace purity
does: Bound the doubling cost by the relative variance of one midpoint test and the spectral tail after restricting the endpoints.
use_when: A rare class of allowed configurations simplifies a transfer kernel and pinning one configuration destroys relative control.
kind: decay-and-gaps
field: Markov bridges and positive operators
status: conditional
checked: CHECKED by hand the operator, bridge and symmetry identities. Lean checks the ordered ring inequalities, clipped square identity, odd correlation threshold and example arithmetic.
source: https://arxiv.org/pdf/2612.36796v1 §3 pp. 10–11 and Appendix C.4 for bridge conditioning only. This comparison is derived here.
found: 2026-12-29
---

## Statement

CHECKED by hand. Let $K$ be a nonzero positive semidefinite self-adjoint Hilbert–Schmidt operator with a symmetric real nonnegative kernel on a probability space. Write $Z=\operatorname{tr} K^2$. Let $W$ multiply by any measurable $0\le w\le1$. Set
$$p=\operatorname{tr}(WK^2)/Z>0,\quad S=W^{1/2}KW^{1/2},\quad F=\operatorname{tr} S^2,\quad q=F/Z.$$
For a pair $(X,Y)$ with density $K(x,y)^2/Z$ against product measure, $p=Ew(X)$ and $q=E[w(X)w(Y)]$. Define
$$e=1-p^2/q,\qquad d=1-\|S\|_{\rm op}^2/F,\qquad t=e+(1-e)d.$$
Then $0\le e,d<1$. For $t<1/2$,
$$0\le \Delta=\log\frac{Z^2}{\operatorname{tr} K^4}\le -2\log(1-2t).$$
In particular $6002t\le1$ suffices for $\Delta\le1/1500$. One may upper bound $d$ by $\|S-B\|_{\rm HS}^2/F$ for any rank-one $B$, or by $1-\operatorname{tr}(S^4)/F^2$.

This is a local conditional deduction inspired by [bridge conditioning](bridge-avoidance.md). The paper does not claim the trace inequality. The one-state test corresponds to the library's `pin-return.md` in the finite case. The extra term $d$ permits many states and nonconstant weights.

## Why it works

CHECKED. Put $H=K^{1/2}WK^{1/2}$. The two products $A^*A,AA^*$ for $A=W^{1/2}K^{1/2}$ are $H,S$. Thus they have the same nonzero eigenvalues, including multiplicities. Cyclicity gives $\langle K,H\rangle_{\rm HS}=pZ$ and $\|H\|_{\rm HS}^2=qZ$. In particular $q\ge p^2$. Orthogonally project $K$ onto the line through $H$, obtaining $Y=(p/q)H$. The squared error is $eZ$ and $\|Y\|_{\rm HS}^2=(1-e)Z$.

Take a top unit eigenvector $v$ of $H$ and let $P$ be the Hilbert–Schmidt projection onto the line through $vv^*$. Then $\|(1-P)Y\|_{\rm HS}^2=(1-e)dZ$. Squaring the triangle inequality gives
$$Z-\langle v,Kv\rangle^2=\|(1-P)K\|_{\rm HS}^2\le 2eZ+2(1-e)dZ.$$
Use $\operatorname{tr} K^4\ge\|K\|_{\rm op}^4$ and $2\log(3001/3000)\le 1/1500$. For the alternative estimates on $d$, the best rank-one squared error is the squared mass beyond the largest singular value, and $\operatorname{tr} S^4\le\|S\|_{\rm op}^2 F$.

CHECKED another derivation. Write $x=\langle v,Kv\rangle$, $y=\langle v,Yv\rangle$. Reflection gives $\|K-2Y\|_{\rm HS}^2=Z$, hence $(x-2y)^2\le Z$. Since $y^2=(1-t)Z$, the identity $Z+x^2-2y^2=Z-(x-2y)^2+2(x-y)^2$ suffices. At $d=0$ use $Y=PY$ directly for the stronger bound $x^2\ge(1-e)Z$, recovering the single pin constant.

If $K=J^2$ with $J=K^{1/2}$ also admitting a nonnegative symmetric kernel realizing this convolution, the conditional mean of $w$ at the midpoint of a bridge from $x$ to $y$ is $r(x,y)=(JWJ)(x,y)/K(x,y)$ wherever $K(x,y)>0$. The numerator vanishes where the denominator does. Under the above pair law $Er=p$, $Er^2=q$ and $e=\operatorname{Var}(r)/Er^2$. Only this one conditional mean matters. Rescaling $w$ by a positive constant within range leaves the criterion unchanged.

CHECKED how to bound the second cost using two short boxes. Draw pairs $(x,y),(z,u)$ independently, each now with density $S^2(x,y)/F$ where the square is pointwise. Write $a=S(x,y)S(z,u)$ and $b=S(x,u)S(z,y)$. The ratio $b/a$ cancels all four weight factors almost surely. Then
$$d\le 1-\operatorname{tr}(S^4)/F^2=E[(1-b/a)_+^2].$$
Indeed the integral of $ab$ is $\operatorname{tr}(S^4)$, the integrals of $a^2,b^2$ are $F^2$ and exchanging $y,u$ interchanges the two positive parts of the difference. On $a=0$ the direct positive part is zero. This applies the library's endpoint exchange to the restricted law. It needs a bound on the kernel ratio, even though the loss is capped at one. [Lean source](../work/2026-12-23/b13/Comparison.lean) and log check the reflected scalar argument given the projection and fourth moment bounds, the pointwise swap identity and the four-axis budget over ordered commutative rings.

## Limits

CHECKED example. Use counting coordinates in the orthonormal basis for the uniform law on $N=L^4$ sites. Take $K=\Pi+\epsilon(I-\Pi)$ with $\Pi$ the constant projection, $\epsilon=L^{-3}$. Keep $m=L^3$ sites by an indicator. By symmetry $p=s=m/N$. The retained eigenvalues are $\ell=s+(1-s)\epsilon$ and $m-1$ copies of $\epsilon$ apart from zeros. Thus
$$Z=1+(N-1)\epsilon^2,\quad F=\ell^2+(m-1)\epsilon^2,\quad 1-t=s^2Z\ell^2/F^2.$$
At $L=16384$ this passes $6002t\le1$. For any one site $q/p^2=(1+(N-1)\epsilon)^2/Z>2$, so every singleton fails. [Lean source](../work/2026-12-23/b13/Retention.lean) and successful log check the two numerical inequalities, the finite sum-of-squares implication for integer coordinates after common scaling, and integer axis arithmetic. The operator analysis, logarithm and application are hand arguments.

ARGUED. A weight that is nearly constant gives little simplification of $S$. A tiny support can make $q/p^2$ enormous. In particular the criterion does not deduce a gap from a small probability.

CHECKED center obstruction. Suppose $C$ is a measure-preserving involution acting by pullback and commuting with $K,W$. The pointwise nonnegative kernel of $S$ admits an even top eigenfunction by taking absolute value and symmetrizing. Write $S_\pm=(I\pm C)S/2$. The odd fraction
$$o=\|S_-\|_{\rm HS}^2/F=\tfrac12(1-\operatorname{tr}(CS^2)/F)\le d\le t$$
can rule out the test. There is also a diagnostic requiring only the original pair samples. For any real $|f|,|g|\le1$ with $f(Cx)=-f(x)$, form
$$c=E[w(X)w(Y)f(X)g(Y)]/q.$$
In the integral of $fg(S_++S_-)^2/F$ the squares vanish by flipping the first argument. Cauchy–Schwarz gives $c^2\le4o(1-o)$. Thus **reject if $6002^2c^2>4\cdot6001$**. Here the square inside the integral is pointwise. Neither estimating the top eigenvector nor computing a twisted partition function is required for this rejection.

CHECKED failure example. Take independent Haar $U,V$ in SU(2) and a fair sign $\sigma$ on each slice. Let $K(x,y)=1+\sigma(x)\sigma(y)/8$ and let $C$ flip the sign. The two eigenvalues are $1,1/8$. Every nonzero weight depending only on $U,V$ has $q=p^2$ and $d=o=1/65$. With $f=g=\sigma$ the correlation is $(9^2-7^2)/(9^2+7^2)=16/65$, which rejects. In particular the loop weight below has positive mass by continuity near an anticommuting pair. The sign models an unseen mode, as in the library's endpoint-minor example. This is a product model. [Lean source](../work/2026-12-23/b13/Thresholds.lean) and log check the ordered-ring threshold given Cauchy–Schwarz and the sign arithmetic.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED open, first test. For each rectangle take $K=T^{D/2}$ for a positive transfer operator $T$ in the axis being doubled, with the asserted trace representation and kernel hypotheses. A multiple of four for $D$ suffices for the midpoint interpretation with $J=T^{D/4}$. Use two contractible spatial loops of fixed physical shape with common base and holonomies $U,V$. Try $w=\mathbf1\{1-\tfrac12\operatorname{tr}(UVU^{-1}V^{-1})\ge1/2\}$. The event is gauge invariant and empty for commuting holonomies. Its behavior under ultraviolet fluctuations is unknown. First reject if $q/p^2>6002/6001$ or $p=0$.
- ARGUED center diagnostic. Multiply the spatial links through a noncontractible dual cut by $-I$ and check the commutations for the chosen transfer construction. A fundamental loop winding once through the cut changes sign in trace. Take $f=g$ equal to half that trace and apply the correlation rejection above. If twisted traces are available, reject also when $\operatorname{tr}(CS^2)/F<1-1/3001$. Passing leaves the even excited modes and other odd observables to bound. Neither uniform estimate has been obtained for Wilson theory.
