---
name: Rare exact correction by tabulating the implemented law
does: Convert a bounded almost-uniform bit sampler into an exact one with polynomial expected work.
use_when: The state spaces are modest on an exponential scale and precision changes only time and bit lengths.
kind: computation-to-proof
field: Exact sampling
status: proved
checked: CHECKED by Codex for domination, integer masses, finite stopping laws and the expected work exponent
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Uniform-Sampling-of-Contingency-Tables-with-Arbitrary-Margins-September-24-2026/main.pdf §6, exact tabulation of the implemented law and exact uniform sampling
found: 2026-12-22
---

## Statement

PROVED · Let $1\le M=|\Omega|\le2^D$, where $D\ge1$ is known. A bounded sampler supported on $\Omega$ has actual output law $p(z)=a_z/2^R$ within total variation $2^{-2D}$ of uniform. Suppose $D,R$ and the running time are polynomial in input length, and one can enumerate $\Omega$ and compute every $a_z$ in total time $2^D$ times a polynomial. There is an exact uniform sampler of polynomial expected bit cost.

CITED · The paper credits Göbel, Liu, Manurangsi and Pappik for the rare mixture. PROVED · Its implementation here tabulates the full bounded table sampler for precision $2^{-k}$ in $2^{500db}\operatorname{poly}(d,b,k)$ bit work. For $m\times n$ unrestricted tables of total $N$, use $d=10+(m+1)(n+1),\ b=d+\lceil\log_2(N+d^{13}+d^{20}+4)\rceil,\ D=d^6b^2,\ k=2D$. Then $D\ge500db$ for $d\ge14,\ b\ge d$. Trivial empty or unique cases may be returned directly.

## Why it works

CHECKED · Set $\delta=2^{-D}$. Pointwise $p(z)\le1/M+\delta^2$ and $M\delta\le1$, so $(1-\delta)p(z)\le1/M$. On $D$ zero bits enumerate and draw with weights
$$
 n_z=2^{R+D}-M(2^D-1)a_z,\qquad \sum n_z=M2^R.
$$
Use rejection of out-of-range bit strings for a uniform integer below the sum, then cumulative weights. Otherwise run the ordinary sampler with fresh bits. Each output gets mass exactly $1/M$. The expensive branch costs only its probability times the enumeration cost in expectation.

PROVED · Tabulate the **persistent state**, not a tree of coin histories. Count offsets from $\lfloor wz/2^r\rfloor=j$ by differencing $\lceil(j+1)2^r/w\rceil-\lceil j2^r/w\rceil$ for $0\le j<w$. Propagate integer numerators through each bounded transition with a common dyadic denominator. Cache each completion kernel conditional on its small state. For independent attempts with one-attempt successful sublaw $g$, failure $\phi$, cap $J$ and fallback $z_0$, use $g(z)\sum_{i=0}^{J-1}\phi^i+1_{z=z_0}\phi^J$. Include even very rare approximation and fallback paths.

## Limits

CHECKED · The correction requires the distribution of the implemented algorithm, including conditional draws, truncations and any repeated attempts. A mixing bound for the ideal chain alone cannot produce $n_z$. If precision itself forces enumeration of $2^{2D}$ persistent states, the expected-cost argument fails. The worst-case cost is unbounded. I did not recalculate the full bit complexity of every transition.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. Even exact uniform sampling of a finite representation would still need an error bound to the continuous Wilson law and an analytic estimate for the trace ratio.
- Exact sampling of perfect matchings in general graphs, ARGUED · Try the bounded matching sampler of family 113. Check first whether precision grows the replica space or the number of adaptive rational weight vectors beyond the correction budget.
