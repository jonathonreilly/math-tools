---
name: A Schatten bound by flattening and tensor powers
does: Price a partial tensor contraction by the support width of the projected factor, then remove the weak-norm loss.
use_when: A fidelity estimate is known for a complete target but some registers remain open.
kind: bound
field: Quantum information and tensor geometry
status: conditional
checked: CHECKED the averaging, singular-value flattening and tensor-power argument by hand. The geometric correlation and existence theorems are CITED inputs.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-crossing/bell-crossing.pdf §3.1–3.2, Theorem 3.1 pp. 4–6
found: 2026-12-28
---

## Statement

PROVED under the following CITED inputs. Use finite-dimensional complex tensors at planar sites. Width $\Delta$ is half the convex hull perimeter, equal to distance on two sites. A shared label is $d^{-1/2}\sum_{i=1}^d|i\rangle^{\otimes |I|}$ on sites $I$ with $|I|,d\ge2$. A product $V$ of independent labels has weight $w(V)=\sum\Delta(I)\log_2 d$ and support width $b>0$. Suppose a cost $P$ is nonincreasing under local linear maps, invariant under nonzero scaling, homogeneous on tensor powers, and adding a shared label costs at most its weight. Assume for all such products $Y$ of width $D$ and nonzero squared cosine $F$ that $w(Y)\le P(X)+D\log_2(1/F(X,Y))$ on matching tensors. These assumptions include grouped copies.

Let $X\ne0$ have $V$ registers and two additional registers at distance $a>0$. For the matrix $T=(I\otimes\langle V|)X$ and $q=2/(1+a/b)$,
\[
(\sum_j\sigma_j(T)^q)^{2/q}\le\|X\|_F^2\,2^{(P(X)-w(V))/b}.
\]

## Why it works

CHECKED. Normalize $X$. Flatten the first $j$ singular values to $\sigma_j>0$ and discard the rest by local contractions. The component on $V$ is now a normalized rank-$j$ Bell pair times $\sqrt f$, $f=j\sigma_j^2$. On $L$ copies use random common permutations of each grouped label alphabet and diagonal signs on all but the last leg with their product on the last. The mean projects onto the grouped label. Averaging $J=\lceil f^{-L}\rceil$ samples preserves that component of squared mass $f^L$, with mean residual square at most $1/J$. Some realization has squared cosine at least half. One extra label controlling the sum costs $b\log_2 J$. Divide the correlation bound by $L$ and pass to infinity to obtain $j^{2/q}\sigma_j^2\le C=2^{(P(X)-w(V))/b}$. Repeat on $N$ tensor copies. Summing the sorted weak bound costs only $1+N\log(\operatorname{rank}T)$ on the $q$-powers. Take $N$th roots.

## Limits

ARGUED. The coherent sum need not be an efficient physical protocol. A bound valid only for a single copy gives a harmonic loss. With q below one no triangle inequality was used.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Worth testing only the final tensor-power step. Apply a rank-tail estimate to the centered transfer block on independent replicas, checking the same exponential cost under regrouping. The tensor power of the centered block differs from the complement of one joint vacuum. Reject any cost exponential beyond the product bound.
- Tensor asymptotic restriction problems (2026-12-28) · ARGUED. Use when a geometric correlation bound is already available.
