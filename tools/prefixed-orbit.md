---
name: Pulling a fixed point back along an escaping orbit
does: Exclude any analytic germ of an exponentially accurate conjugacy between distinct real translates of the exponential.
use_when: Tiny errors on a real interval propagate faster than logarithmic growth in a complex disk.
kind: rigidity
field: Complex dynamics and definability
status: proved
checked: Codex checked the logarithm-branch pullback and the period extraction.
source: https://hexagonmath.org/2612.08229v1 §§4 and 6, nowhere analyticity theorem and period subgroup lemma
found: 2026-12-26
---

## Statement

PROVED. Take distinct real $p,q$, $f(z)=e^z+p$, $g(z)=e^z+q$. Suppose $f(u)>u$ for all $u\ge R$ and $H:[R,\infty)\to\mathbb R$ satisfies $H\circ f=g\circ H$, $|H(u)-u|\le Ke^{-u}$. Then $H$ is real analytic nowhere on $(R,\infty)$.

## Why it works

PROVED. Propagate a hypothetical analytic germ forward to a large $u_0$, bound $z,H(z)$ by $M=u_0+2$ on a small disk. On a shorter diameter starting at $a$ with $f(a)>M+1$, the error $E_j=g^j\circ H-f^j$ is at most $Ke^{-f^j(a)}$. On the disk it is at most $2B^j(M)$ for $B=e^z+|p|+|q|+2$ on the reals. The one-iterate lead grows without bound, so $\log(2B^j(M))=o(f^j(a))$. CITED two-constants theorem gives $E_j\to0$ pointwise off the slit.

CHECKED. Take a complex fixed point $\zeta$ of $f$ (paper uses Hadamard factorization). For $x_n=f^n(u_0)$ choose $2\pi l$ nearest $e^{x_n}$. Then $y=\operatorname{Log}(\zeta+2\pi il-p)=x_n+i\pi/2+O(e^{-x_n})$ lands at $\zeta$ after two steps. The principal inverse $\operatorname{Log}(z-p)$ contracts by at least a factor two from $\Re z\ge x_k-1$ into $\Re z\ge x_{k-1}-1$. Pull back $n$ times and fix this nonreal point inside the disk. Its $g$ orbit after $H$ must tend to $\zeta$, forcing $g(\zeta)=\zeta$, impossible.

## Limits

ARGUED. Exponential accuracy and a common inverse itinerary matter. I did not check all tetration normalizations. CHECKED downstream use. If a definable change of variable is $t+P(t)+o(1)$ with nonconstant continuous one-periodic $P$, the positive shifts giving asymptotic increment equal to the shift are exactly its positive periods (test $t=s+n$). Divide by the least one to define the positive integers in the real field.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no use seen. Existence of an escaping scalar conjugacy and a complex pullback branch has no established analogue for the Wilson flow.
