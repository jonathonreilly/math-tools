---
name: Neutralizing braiding with a flux charge
does: Lower-bound the size of a finite Abelian topological order from a near-quarter mutual phase.
use_when: A measured pairing can be cancelled by a flux element without losing odd quarter charge.
kind: counting
field: Topological phases
status: proved
checked: Codex checked orthogonality, the parity argument and strict precision bound under the stated spin assumptions
source: https://arxiv.org/pdf/2612.35605v1 Supplement §S5, pp. 19–20, (S44)–(S46)
found: 2026-12-26
---

## Statement

PROVED. Let $A$ be a finite Abelian anyon group modulo local electrons, with nondegenerate symmetric bilinear pairing $B:A^2\to\mathbb R/\mathbb Z$ and charge $Q=B(v,\cdot)$ where $Q(v)=1/2$. Assume odd quarter charges have order divisible by eight. If $Q(a)=Q(b)=1/4$ (possibly $a=b$) and $B(a,b)$ is within **strictly** $1/56$ of $\tfrac14\mathbb Z$ modulo one, then $|A|\ge64$.

## Why it works

CHECKED. At equality $B(a,b)=k/4$ set $c=b-kv$. Now $c\in a^\perp$ while $Q(c)=1/4-k/2$ is still an odd quarter. The pairing identifies $a$ with a character of order $\operatorname{ord}(a)$, so $|A|=\operatorname{ord}(a)|a^\perp|\ge8^2$. If $|A|<64$, $N=\operatorname{ord}(a)$ is a multiple of eight at most 56. Both the phase and every quarter are multiples of $1/N$, so near equality forces equality.

PROVED physical input under electronic spin-charge assumptions. An odd quarter charge has order $N$ divisible by four. If $N/4$ were odd, the fused local object would have odd integral charge and hence fermionic spin. But for a representative with spin $h$ satisfying $B(x,x)=2h\bmod1$ and fusion spin $h(Nx)=N^2h\bmod1$, $2Nh$ is integral, so $N^2h$ is integral. This contradicts that spin.

## Limits

Without the spin-charge rule the conclusion need not follow. The inference excludes only small Abelian orders. I did not check the claimed saturation examples or the extraction of a phase from measured levels.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use identified. The centre has no odd quarter-charge element with this order constraint.
