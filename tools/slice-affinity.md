---
name: Purity from conditional Hellinger losses
does: Decomposes the normalized fourth trace of a positive symmetric kernel into nonnegative conditional costs in any reveal order.
use_when: A squared trace ratio must be nearly one, while whole-boundary density comparisons lose a factor per site.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: Codex derived this application, kernel-checked the finite algebra in Purity.lean and Contrast.lean, and tested two finite groups by periodic sums. No physical uniformity proved.
source: Local derivation in ../work/transfer.md §§1–4. Square-root comparison inspired by https://raw.githubusercontent.com/nitromannitol/Vertex-Reinforced-Walk-Homogenization/main/paper/vrjp.pdf §3.2. The source does not make this transfer.
found: 2026-12-22
---

## Statement

CHECKED finite algebra, ARGUED integral application. Let $K(u,v)>0$ be a real symmetric Hilbert–Schmidt kernel on a probability space with finite product coordinates, each a standard Borel space with a reference probability. Assume product reference $\lambda$ and finite positive row norms almost everywhere. Put $Z=\int K^2\,d\lambda^2$, $p=K^2/Z$ pointwise, $m(u)=\int p(u,v)d\lambda(v)$ and $P^u(dv)=p(u,v)d\lambda(v)/m(u)$. Sample $u,u'$ independently from $m\,d\lambda$. Write $P_i,Q_i$ for the densities of the first $i$ revealed coordinates of $v$ under $P^u,P^{u'}$, respectively, and $A_i=\int\sqrt{P_iQ_i}$ with $A_0=1$. For each prefix $s$ of length $i-1$ let $p_i^s,q_i^s$ be the next conditional densities. Define
\[
 C_i=\int\sqrt{P_{i-1}(s)Q_{i-1}(s)}
       \left(1-\int\sqrt{p_i^s q_i^s}\right)ds .
\]
All integrations use the corresponding reference coordinates. With $n$ total reveals and $B=\sum_i\mathbb E C_i$,
\[
 R=\frac{\mathrm{Tr}\,K^4}{(\mathrm{Tr}\,K^2)^2}=\mathbb E A_n^2,\qquad
 B\le 1-R=\sum_i\mathbb E[(A_{i-1}+A_i) C_i]\le2B .
\]
The powers inside the trace are operator powers.

## Why it works

CHECKED. The two row norms in $A_n$ cancel against the sampling density when it is squared. The numerator is the integral of a four-cycle. Conditional factorization gives $C_i=A_{i-1}-A_i$. The conditional loss is half the squared distance of the square roots. Sum the differences and use $0\le A_n\le1$. Equivalently $1-R$ is the integral of the squared two-by-two kernel minor divided by $2Z^2$.

For smooth positive conditional densities $p,q$ on a compact group set $\mu=(p+q)/2$, $h=(p-q)/(p+q)$. Then $\int h\,d\mu=0$ and
\[
 \tfrac12\int h^2d\mu\le 1-\int\sqrt{pq}\le\int h^2d\mu.
\]
If $\int h^2d\mu\le C\int|\nabla h|^2d\mu$, the last bound is at most
$\frac C4\int(1-h^2)^2|\nabla\log p-\nabla\log q|^2d\mu$.
Only the actual contrast needs this inequality. A common factor in $p,q$ cancels from the score difference.

## Limits

A signed kernel loses phase under the pointwise square. A conditional Poincaré constant can be enormous for nearly separated laws. Keeping the geometric prefix weights is essential. Counting one cost per link without a summable estimate can lose the continuum limit. [Proof, independent examples and failure tests](../work/anthropic/b01/transfer.md).

## Tried on

- Yang–Mills (2026-12-22) — ARGUED four rectangles with B at most 1/3200 each suffice at even side. Test the difference of conditional plaquette forces after the tree links have been revealed. CHECKED conjugation alone fails on a finite noncommutative cylinder. Uniform Wilson control is open.
- Finite-volume mixing of reversible chains (2026-12-22) — ARGUED apply with a positive time kernel. A conserved label obstructs near-purity and should be tested first.
