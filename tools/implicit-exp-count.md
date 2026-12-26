---
name: Counting independent equations in exponential implicit systems
does: Caps transcendence degree by the independent exponential arguments plus one free variable.
use_when: A regular implicit parametrization competes with a functional transcendence lower bound.
kind: logic
field: Definability and Hodge loci
status: proved
checked: Codex checked the differential rank count and the one-unit deficit
source: https://hexagonmath.org/2612.08094v1 §3, proof of local nondefinability, with the slice in §1
found: 2026-12-26
---

## Statement

**PROVED.** Work with complex analytic germs in one variable $x$. Let $Y$ consist of $m$ germs including $r$ distinct coordinate slots $u_i$, and $Z_i=e^{u_i}$. Suppose $m$ polynomial equations $F(x,Y,Z)=0$ over $\mathbb C$ have invertible $Y$-Jacobian after substituting the exponentials. If $k=\dim_{\mathbb Q}\langle u_i\bmod\mathbb C\rangle$, then $\operatorname{trdeg}_{\mathbb C}\mathbb C(x,Y,Z)\le1+k$.

## Why it works

**CHECKED.** Work with formal coordinate differentials over this field. On $dx=0,\ dZ_i=Z_i\,du_i$ the $m$ rows $dF$ remain independent. For each of $r-k$ independent integer relations $a\cdot u=c$, both $a\cdot u=c$ and $Z^a=e^c$ are algebraic identities. Thus $\sum a_i(dZ_i/Z_i-du_i)$ vanishes in field differentials. These extra rows are independent by their $dZ$ entries and vanish on the test subspace. Subtract $m+r-k$ from $1+m+r$ in characteristic zero. One must not impose the analytic chain rule directly in field differentials.

## Limits

**CITED** in the application are Jones–Wilkie implicit presentation and mixed Ax–Schanuel. For $\lambda(\tau)=x,\lambda(-\tau^3)=f(x)$ the two modular values of $j$ are rational in $x,f(x)$. Adjoining $\tau$ and four modular derivatives costs at most five, giving $k+6$ against the cited $k+7$. I checked that count, not the external theorems. Singular systems require another argument.

## Tried on

- **Yang–Mills (2026-12-26), no use seen.** Nondefinability would obstruct a particular parametrization, without bounding any transfer eigenvalue.
