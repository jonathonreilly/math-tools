---
name: Rigidity by complementary first-passage delays
does: Force an extremal profile to be flat then linear by rescaling both sides of a stopping time.
use_when: An extremal family is closed under two different cuts with the same total deficit.
kind: rigidity
field: Kakeya theory
status: proved
checked: Codex checked the squeeze and derived an explicit stability bound at finite delay error.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kakeya-maximal-conjecture-in-three-dimensions-September-23-2026/paper.pdf) §5, canonical equality profile, inner and outer delays [TeX lines 434–590](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kakeya-maximal-conjecture-in-three-dimensions-September-23-2026/build/sections/30-stationary.tex#L434-L590)
found: 2026-12-22
---

## Statement

PROVED (scalar core). Let a nonempty uniformly closed family of nondecreasing 1-Lipschitz $F:[0,1]\to[0,1]$ have $F(0)=0,F(1)=v>0$. Write $\tau=\max\{s:F(s)=0\}$, $a=\inf_F\tau>0$. For every $0<D<a$, let $s$ be the first passage below $D$ of $g(r)=r-F(r)/v$ after $\tau$, namely the infimum of the times with $g<D$. Assume
$$
 \frac{\tau-D}{s-D}\ge a,\qquad \frac{D}{1-s+D}\ge a.
$$
It suffices that the two ratios are themselves delays of members of the family. Then the family contains $F_*(r)=v(r-a)_+/(1-a)$.

## Why it works

CHECKED. Continuity gives $g(s)=D$ with $\tau<s<1$. Write $s_*=1+D-D/a$. The two inequalities give $0\le s-s_*\le(\tau-a)/a$, and $F(s)=v(s-D)$, $F_*(s_*)=v(s_*-D)$. As $D$ runs from $a$ down to zero, $s_*$ covers $(a,1)$. Hence
$$
 \|F-F_*\|_\infty\le(1+v)(\tau-a)/a .
$$
Both functions vanish up to $a$. Close the family along any sequence approaching its infimum. This argument does not require continuity of the delay functional.

## Limits

The strictly positive infimum and the availability of **both** normalized cuts are inputs. The paper first obtains a uniform prefix contradiction to exclude delays tending to zero. I did not check its full plate estimates. Without positivity the bound is singular. The result only forces one canonical extremizer.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. A normalized crossover profile would have to survive both blocking and restriction at the same extremal deficit. Test whether either changes the effective action outside the family. No such closure is available.
- Sharp maximal estimates — ARGUED, untested beyond this source for other incidence geometries.
