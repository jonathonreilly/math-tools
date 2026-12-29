---
name: Repairing a signed Stieltjes density at its sign change
does: Factor a signed transform into two positive Stieltjes factors and track its continuous phase for fractional powers.
use_when: A cut density is integrable, changes sign once and the transform is little-oh of the reciprocal at infinity.
kind: bound
field: Complex analysis
status: proved
checked: CHECKED (Codex) by multiplication under the integral, the uniqueness test and the direction of the power obstruction. The full phase calculation was not audited.
source: https://github.com/yuk1yaX/stieltjes-shifts/blob/d2b13aa45cb424a60dc991f2bfab585fc155c016/paper.pdf pp. 2–3, 5–6, eqs. (2), (4), (13)–(18)
found: 2026-12-28
---

## Statement

PROVED mechanism. Let $w\in L^1(0,\infty)$ be real with integral zero, positive almost everywhere on $(0,c)$ and negative almost everywhere on $(c,\infty)$ for some $c>0$. Put $W(x)=\int w(t)/(x+t)\,dt$, $x>0$. Then $c$ is the unique real $b$ for which $(x+b)W$ is Stieltjes, meaning a nonnegative constant plus a transform with positive measure integrable against $(1+t)^{-1}$. In particular $W$ is strictly logarithmically completely monotone.

PROVED example. For $0\le p<1$, $a>0$, let $H=x(x^p-1)/(p(x-1))$ with continuous values at $p=0,x=1$. Set $W=H'(x)H(x+a)-H(x)H'(x+a)$. For $p<1/2$ the rule applies with $c>a$. Otherwise $W$ is Stieltjes itself. For $q>0$ the exact Stieltjes range for $W^q$ is $q\le1/[2(1-p)]$.

## Why it works

CHECKED. Multiplication gives $\int(c-t)w(t)/(x+t)\,dt$, as the constant is zero. The new measure need only have finite weighted mass. Any other crossing produces a negative density on an interval, excluded by uniqueness of Stieltjes inversion (CITED). Multiply by $(x+c)^{-1}$ to recover $W$. CITED logarithmic complete monotonicity of each nonconstant Stieltjes factor.

PROVED in the example. Recover $w$ from $-\operatorname{Im}W(-t+i0)/\pi$. Beyond $a$ the sign for $p>0$ is that of a decreasing weighted mean minus $2\cos(\pi p)$, giving the split at $1/2$. Use the logarithm of the repaired factor minus $\log(z+c)$, keeping the argument below $-\pi$ after the crossing. The paper bounds it below by $-2\pi(1-p)$, so admissible powers have nonpositive upper-bank imaginary part. CHECKED necessity since $W$ decays like $x^{-2(1-p)}$ up to a logarithm at $p=0$ and $xW^q$ cannot tend to zero for a nonzero Stieltjes function.

## Limits

CHECKED. With nonzero total mass a constant term survives. A principal argument reset across the negative real axis can give a false power range. Several sign changes require further information.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED open diagnostic. For a proposed signed difference of transfer resolvents normalized to equal mass, inspect the ordered spectral weights. Two sign reversals kill this linear repair. Even then the size and the nonabelian input needed for a gap remain open.
