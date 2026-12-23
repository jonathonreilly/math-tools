---
name: Telescoping directional loss across a Markov guard
does: Remove rapidly changing singular directions from a signed prediction at summable cost.
use_when: Two particular forecasts propagate in opposite directions across overlapping blocks.
kind: multiscale
field: Probability
status: proved
checked: Scan author checked continuous-spectrum and sign-chain cases
source: [2026-12-22 L66–130](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L66-L130)
found: 2026-12-22
---

## Statement

For a Markov chain $L-X_0-\cdots-X_k-R$, include all conditioning data in every state. For $k\ge1$, $\delta>0$ and endpoint Hilbert readings $u(L),v(R)$ of squared $L^2$ norms at most $V$ let $a_i=E[u|X_i],b_i=E[v|X_i]$, $T_i f=E[f(X_i)|X_{i+1}]$, $A_i=I-T_i^*T_i$. Then $C=E(u\cdot v)=\langle T_i a_i,b_{i+1}\rangle$ on every edge. Replacing each $a_i$ by $1_{[0,\delta)}(A_i)a_i$ in $k^{-1}\sum_{i=0}^{k-1}\langle T_i a_i,b_{i+1}\rangle$ costs at most $V/(k\delta)$. Replacing by $(I-A_i)^p a_i$ for integer $p\ge0$ or $(I+pA_i)^{-1}a_i$ costs at most $pV/k$.

## Why it works

The summed losses $\sum\|A_i^{1/2}a_i\|^2$ telescope to $\|a_0\|^2-\|a_k\|^2$ and likewise backwards with $I-T_iT_i^*$. Factor the two loss roots across each omitted singular direction and use Cauchy–Schwarz. For round trips use $1-x^p\le p(1-x)$.

## Limits

Use the joint marginal of consecutive separators. A path around another seam breaks the chain. For signs at correlation $\rho=e^{-c/k}$ the normalized endpoint-sum prediction retains $\rho^k(1+\rho^k)/2$ before filtering and the extra factor $\rho^{2p}$ approaches one for $p=o(k)$.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Keep both arcs on the circle and average with the exterior and origin before taking the positive part. With $k\asymp\sqrt n$, $\delta=(1+\log k)^2/k$ charges a summable relative error over geometric levels. The remaining signed agreement and the short-level margin still need estimates.
