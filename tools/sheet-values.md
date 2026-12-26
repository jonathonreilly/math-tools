---
name: Forcing values on every sheet by divided differences
does: Detect nonpolar holes even when holomorphic extensions agree only on one starting patch.
use_when: Analytic continuation through a projected chart might choose the wrong branch on another component.
kind: rigidity
field: Several complex variables
status: proved
checked: Codex by hand, the local energy integral and evaluation identity
source: https://hexagonmath.org/2612.08143v1 §3 Cauchy transform and divided differences lemmas
found: 2026-12-26
---

## Statement

PROVED. Let $\Omega\subset\mathbb C$ be bounded open, $V$ a connected Riemann surface, $p:V\to\mathbb C$ locally biholomorphic, $U\subset V$ nonempty open with $p(U)\subset\Omega$. Suppose every square-integrable holomorphic $f$ on $\Omega$ has a holomorphic extension of $f\circ p|_U$ to $V$. For any open $N\subset V$ on which $p$ is injective, every compact subset of $p(N)\setminus\Omega$ is polar (has zero logarithmic capacity).

## Why it works

CITED. A nonpolar compact $K$ supports a probability measure $\mu$ with finite logarithmic energy. Put $c(z)=\int(t-z)^{-1}d\mu(t)$ off $K$. CHECKED. On any disc of diameter $R$ containing $K$, split by which of $s,t$ is nearer to $z$. On the nearer-$s$ part, $|z-s|+|s-t|\le3|z-t|$, so polar integration on both parts bounds the integral of $1/(|z-s||z-t|)$ by $12\pi\log(1+R/|s-t|)$. Thus $c$ is locally square integrable.

For each $a\notin K$, extend both $c$ and $(c(z)-c(a))/(z-a)$ with removable value at $a$. Calling the extensions $g,g_a$, the identity $g=(p-a)g_a+c(a)$ propagates throughout $V$. Take $a=p(x)$ to fix the value on every sheet above the complement. The inverse chart on $N$ now glues to $c$ to make an entire function, impossible since $zc(z)\to-1$.

## Limits

One needs the whole test family, including divided differences. The energy characterization is imported. I did not check all later envelope arguments.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The pressure logarithm near partition-function zeros lacks the required continuation of every divided difference.
