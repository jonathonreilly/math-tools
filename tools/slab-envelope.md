---
name: Sharp fourth-trace interval from two boundary moments
does: Bracket periodic purity using two open amplitudes and one undoubled periodic trace, optimally over all missing dimensions.
use_when: A trial boundary is available but neither its vacuum overlap nor a bound on the orthogonal complement is known.
kind: decay-and-gaps
field: Positive transfer operators
status: conditional
checked: CHECKED by Codex (two block calculations and extremizing completions). Lean checks the rational scalar implications only.
source: https://hexagonmath.org/2612.07488v1 §3, PSD moment extremizers as inspiration only. Separate derivation and ../work/Slab.lean
found: 2026-12-27
---

## Statement

CHECKED by hand, derived here. The source [Hankel screen](hankel-stop.md) concerns a different pair of moments. Let $F\ge0$ be self-adjoint Hilbert–Schmidt on a separable Hilbert space, normalized by $\operatorname{Tr}F^2=1$. For a unit vector $v$ set
$$
a=\langle v,Fv\rangle>0,\qquad b=\|Fv\|^2,\qquad
j=b-a^2,\qquad s=\sqrt{1-2b+a^2}.
$$
Then $a^2\le b\le a$, $as\ge j$, and counting all multiplicities,
$$
\boxed{\quad (b/a)^4\ \le\ R=\operatorname{Tr}F^4\ \le\ 1-2(as-j)^2 .\quad}
$$
Both endpoints are sharp given only $a,b$ and the normalization, allowing arbitrary dimension. The left endpoint is an infimum. For a stable computation of the subtraction use $as-j=(a^2-b^2)/(as+j)$ when the denominator is positive. If $a=0$ then $b=0$ and only $0\le R\le1$ follows uniformly in dimension.

## Why it works

CHECKED. Relative to $v\oplus v^\perp$ write $F=\left(\begin{smallmatrix}a&x^*\\x&S\end{smallmatrix}\right)$. Then $\|x\|^2=j$, $\operatorname{Tr} S^2=s^2$ and $S\ge xx^*/a$ by the Schur complement. Thus $s\ge j/a$. Also $F^2\le\|F\|F$ gives $b\le a\|F\|$ and $\|F\|^4\le R$. Independently the positive rank-one operator $|Fv\rangle\langle Fv|/a$ lies below $F$ and has eigenvalue $b/a$.

Expanding the squared Hilbert–Schmidt norm of $F^2$ yields
$$R=a^4+4a^2j+2j^2+4a\langle x,Sx\rangle+4\|Sx\|^2+\operatorname{Tr} S^4.$$
Bound the last three scalar inputs by $js,js^2,s^4$. They all saturate on
$F_+=\left(\begin{smallmatrix}a&\sqrt j\\\sqrt j&s\end{smallmatrix}\right)$, which is positive. Its squared eigenvalues sum to one and their product is $(as-j)^2$, giving the upper bound. To approach the lower bound, replace $s$ in this matrix by $j/a$ and append $N$ eigenvalues $\sqrt{(1-(b/a)^2)/N}$ orthogonal to the first two coordinates. The new purity is $(b/a)^4+(1-(b/a)^2)^2/N$.

For multiple probes the [finite completion argument](boundary-completion.md) gives the exact infimum and a bounded-size maximization. When the kernel is also pointwise nonnegative, the [marginal quotient](marginal-quotient.md) chooses the boundary using the shorter period and gives a quadratic error bound.

## Limits

CHECKED. Take $j=0,\ a=1/100$. Concentrating the remaining square mass in one mode gives $R=1-2(10^{-4})(1-10^{-4})$, above $1500/1501$. Spreading it across many modes drives $R$ to $10^{-8}$, with **identical** measured data. This is an operator example. Its Wilson realizability is unknown. Inferring failure just from a weak lower bound is invalid. Both estimates are scale free, but the ratio can be poorly conditioned if $a$ is tiny.

[Lean 4.37.1](../work/Slab.lean) and [kernel report](../work/lean-third.log) check the rational scalar fourth-power comparison, upper expansion inequality given the three estimates, pass and reject arithmetic and the four-term budget. The analytic inputs, real square roots, logarithms, sharpness, operator interpretation and Wilson application are hand arguments. No floating-point test enters the proof.

## Tried on

- Yang–Mills (2026-12-27). CHECKED conditional reduction, open estimate. Take even $D$ and a common coupling. In each of the four successive rectangular doublings let $T$ be the positive transfer along the next axis, $Z=\operatorname{Tr}T^D$ on that rectangle, $F=T^{D/2}/\sqrt Z$. Then $R=Z_{\rm next}/Z^2$, and $\Phi=\sum w(-\log R)$ with $w=8,4,2,1$ by telescoping. Only the open amplitudes $A=\langle v,T^{D/2}v\rangle,B=\langle v,T^Dv\rangle$ and $Z$ are needed. The sufficient inequality on each rectangle is
$$1501 B^4\ge1500 A^4 Z^2,\qquad A>0.$$
It gives $R\ge1500/1501$, hence $-\log R\le1/1500$ and $\Phi\le1/100$. Conversely, **one** rectangle with $200w(as-j)^2>1$ forces $\Phi>1/100$ since $-\log R\ge1-R$. The rejection test rules out this box, without ruling out larger physical boxes.
- ARGUED search. Try a constant boundary and then gauge-invariant smoothed loops in the same slice. Maximize $B/A$ on their span as a generalized eigenvalue, discarding the common nullspace. For rejection also try winding states, which can expose an additional populated sector. Apply the same test to the U(1) comparison. All discrimination would have to come from the measured amplitudes. There is no proof of the needed uniform bounds along either construction. This differs from the library's open-slab-residual test, which subtracts one mode and estimates powers of a residual.
- Haldane gap for the spin-one antiferromagnetic chain (2026-12-27). ARGUED, untested as a finite-cylinder filter only. Check first whether known boundary overlaps are exponentially small in transverse size. A thermodynamic spectral implication requires additional control.
