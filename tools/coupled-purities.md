---
name: Staggered spatial and thermal purity iteration
does: Turn two unequal initial purity bounds into a gap for every sufficiently long even ring.
use_when: One partition function admits positive Gibbs weights and a possibly signed spatial spectrum.
kind: decay-and-gaps
field: Quantum spin chains
status: proved
checked: Codex derived the factorization and intermediate-length bound. Lean checked the six rounded pairs from the printed inputs. Those inputs were not independently certified.
source: OpenAI math, [§4, coupled update and uniform gap](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-periodic-spin-one-Haldane-gap-September-24-2026/build/bootstrap.tex), [§5, rounded iteration](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-periodic-spin-one-Haldane-gap-September-24-2026/build/initialization.tex)
found: 2026-12-22
---

## Statement

**PROVED.** For every even $L\ge4$ let $H_L$ be finite-dimensional self-adjoint and nonscalar. For a fixed real $a$, suppose at every $b>0$
$$
 Z_L(b)=\operatorname{Tr} e^{-b(H_L+aLI)}=\sum_i|\lambda_i(b)|^L,\qquad \sum_i|\lambda_i(b)|^4<\infty
$$
with the same list for all lengths. Set $S(n,b)=Z_{2n}(b)/Z_n(b)^2,\ T(n,b)=Z_n(2b)/Z_n(b)^2$.
For even $n\ge4$, from $1-S(n,b)\le p,\ 1-T(2n,b)\le q$, take any upper roundings in $[0,1)$
$$
 p'\ge f(1-(1-p)^2(1-q)),\qquad
 q'\ge f(1-(1-q)^2(1-p')),\qquad f(x)=x^2/[2(1-x)^2].
$$
These bound the same defects based at $(2n,2b)$. If at even $n_0\ge4,b_0>0$ both bounds are $\le u$, $0<u<1/6$, choose
$$
 C\ge\tfrac12\big(\textstyle\sum_{i=1}^3(1-u)^{-i}\big)^2,\quad r=Cu<1,\quad C(1-3u)>3 .
$$
Every even $L\ge n_0$ has simple lowest energy and gap $>\log(1/r)/b_0$.

## Why it works

**CHECKED.** On normalized weights $w_i$ of purity $P$, the defect after squaring is $2\sum_{i<j}(w_iw_j)^2/P^2\le f(1-P)$. Cancel common partitions to get $S(n,2b)=S(n,b)^2T(2n,b)/T(n,b)^2$, then $T(4n,b)=T(2n,b)^2S(2n,2b)/S(2n,b)^2$. Each denominator is at most one. Square in the appropriate axis after each cancellation. The shared envelope follows from $f(1-(1-x)^3)\le Cx^2$ on $0\le x\le u$, giving $u_j=r^{2^j}/C$.

For $n=2^jn_0,b=2^jb_0,n\le L\le2n$, monotonicity of the power norms at $2b$ and $b$ gives $T(L,b)\ge[T(2n,b)S(n,b)^2]^{L/(2n)}\ge1-3u_j$. A maximum weight dominates purity. Thus it is unique and the second-to-first ratio is at most $3u_j/(1-3u_j)<r^{2^j}$.

**CHECKED · Rounding.** Using the [sector inputs](sector-caps.md), [Spin.lean](../work/openai/b09/Spin.lean) clears denominators before applying each ceiling. For complementary lower bounds $x/b,y/c$ form $a=x^2 y,d=b^2c$. A candidate numerator $l>0$ is exact at precision $10^{-7}$ precisely when $2(l-1)a^2<10^7(d-a)^2\le2l a^2$. All six pairs pass, ending at $(84513,54986)/10^7$. The second update in each pair uses the rounded first result.

## Limits

**CHECKED.** An individual defect can first grow. The stagger by a factor two and the use of the updated spatial value in the second inequality matter. Odd lengths can suffer sign cancellation. An energy offset depending nonlinearly on length need not cancel.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** At fixed transverse sides this permits unequal rectangular starting errors. It is principally a propagation tool, closely related to the lane's S12. Doubling only two directions leaves two sides fixed and gives no four-dimensional seed. Reject a proposal that supplies only the first excitation or takes the bare inverse coupling for the temporal length.
- **ARGUED · Higher integer-spin Haldane problem (2026-12-22), untested.** Build the spatial list from bond histories, then try certified asymmetric bounds before requiring a common small envelope.
