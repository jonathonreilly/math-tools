---
name: Uniform divergence gap for nested approval events
does: Remove a family of competing binomial tails by bounding their rate difference independently of the bias.
use_when: Relaxing an event multiplies its chance by inverse powers of one failure probability while the required fraction increases.
kind: comparison
field: Probabilistic social choice
status: proved
checked: CHECKED the reduction to a two-term weighted arithmetic-geometric mean inequality, including the endpoint.
source: https://arxiv.org/pdf/2612.40360v1 §6.1, proof of Theorem 6.1, (38), p. 19 and §§5.2–5.3
found: 2026-12-26
---

## Statement

**PROVED.** Let $k\ge2$, $2\le l\le k$ be integers and $0<p<1$. Put $u=1-p$, $q_j=pu^{k-j+1}$ and $D(x\|y)=x\log(x/y)+(1-x)\log((1-x)/(1-y))$, with the continuous convention for zero terms. Then
\[
 k[D(l/k\|q_l)-D(1/k\|q_1)]
 \ge l\log l-(l-1)\log(l-1)\ge 2\log 2.
\]
For fixed parameters this discards finitely many level-$l$ binomial events relative to one level-one tail as the number of trials grows. No independence between different events is necessary.

## Why it works

**CHECKED.** Write $d=l-1$, $b=k-l$, $P=1-u^d\ge p$ and $Z=u^d(1-q_l)$. Then $1-q_1=P+Z$. Direct expansion gives the left side as
\[
l\log l+b\log b-(k-1)\log(k-1)+
\log\frac{(P+Z)^{d+b}}{p^d Z^b}.
\]
Replace $p$ by $P$ in the denominator and maximize the product at proportions $d:b$. If $b=0$ the final log is already nonnegative. The first difference of $x\log x$ increases. For tail use, $pu^m\le1/(m+1)$ and $l(k-l+2)>k$ put both thresholds above their means. Standard binomial large deviations and the union bound finish.

## Limits

A growing number of mechanisms may consume the gap. Equal exponents require comparing polynomial prefactors and the actual union, as in Proposition 5.9. I did not audit the full classification or election data.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No use established. Plaquette events sharing a link lack the independent trials and the specific geometric progression of probabilities needed here.
