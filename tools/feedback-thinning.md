---
name: Pairwise thinning with a controlled feedback inverse
does: Halves a set of weighted input and output slots while controlling both a covariance sum and the response after feedback.
use_when: A selection step changes an inverse and preserving the open operator alone is insufficient.
kind: construction
field: Operator discrepancy and vector balancing
status: proved
checked: CHECKED by Codex — derived the mixed block, inverse update and norm budget assuming the cited paired selector.
source: https://hexagonmath.org/2612.09639v1 §2.2, selection lemma, one halving and iteration
found: 2026-12-28
---

## Statement

PROVED using a CITED selector. Use real Hilbert spaces $X$ and $Y=X\oplus H$, a bounded $G:X\to Y$, $K=\pi_X G$ and a self-adjoint involution $J$ on $X$. Assume $I+JK$ invertible. Put $T=G(I+JK)^{-1}$, $R=\pi_X T$, $s=\|T\|$. Pair a finite orthonormal family $e_p\in X$ with $Je_p=e_p$. Let $E_p:\mathbb R^{d_p}\to Y$ be isometries with mutually orthogonal ranges, mapping the first unit vector to $(e_p,0)$. Take finite-rank positive operators $B_p$ on a common auxiliary space. Suppose
$$\max(\|\sum B_p\|,2s^2)\le L,\quad L>0,\qquad
\operatorname{tr}B_p+\|Te_p\|^2+\|E_p^*T\|_{\rm HS}^2\le\eta.$$
Set $e=4\sqrt{L\eta}+2\eta<1$. One choice of signs $\delta_p=\pm1$, opposite within each pair, satisfies $\|\sum\delta_p B_p\|\le e$ and the following. Multiply input and output slots by $\sqrt{1+\delta_p}$, acting as the identity on their complements. Write $D,D_o$ for these scalings, $G'=D_oGD$, $K'=DKD$. Then $I+JK'$ is invertible and
$$\|G'(I+JK')^{-1}\|\le\sqrt{s^2+3e}+\frac{2e(1+s)}{1-e}.$$

## Why it works

CITED as Bownik, Theorem 3.2 in the version used in §2.2. For paired positive operators with trace at most $\eta$ each and total norm at most $L$, choose one per pair with signed discrepancy at most $e$ as above. Apply it to
$$B_p\oplus F_pF_p^*,\qquad F_p u=(u_1Te_p,T^*E_pu)\in Y\oplus X.$$
CHECKED. The simultaneous map from the direct sum of the slots has squared norm at most $2s^2$ by orthogonality. The off-diagonal block is $Te_pe_p^*R$. With $\Delta=D^2-I$, the two diagonal blocks and this cross block bound each of
$$T\Delta T^*,\quad T^*(D_o^2-I)T,\quad T\Delta R$$
in norm by $e$. Hence $\|D_oTD\|^2\le\|TD^2T^*\|+2e\le s^2+3e$. Even if $\|\Delta R\|>1$, its square has norm at most $e$ by projecting the cross block and multiplying by $\Delta$. Thus $\|(I+\Delta R)^{-1}\|\le(1+s)/(1-e)$.

Since $DJD=J+\Delta$, we have $I+DJDK=(I+\Delta R)(I+JK)$. To solve $(I+JDKD)f=b$, solve $(I+DJDK)g=Db$, then $f=b-JDKg$ has $Df=g$. This forces uniqueness and gives the new response $D_o T(I+\Delta R)^{-1}D$. Expand the inverse once. Its correction costs at most $2e(1+s)/(1-e)$.

## Limits

The trace cap must hold for the current response at each halving. A large atom or failure of the pairing condition blocks this estimate. In the source take $L=72$, $\eta=883(2\cdot10^{-9})/m$ at $m$ representatives per column. CHECKED. Then $e\le0.05/\sqrt m$ and the sum over dyadic $m\ge2$ is below $1/8$. For $s\le6$ the increase of $\max(4,s)$ is at most $(3/8+14/0.95)e<15.2e$. Starting at $s\le4.01$ gives a bound below 6 throughout, provided the caps persist. I did not independently prove the outer selector theorem.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct estimate. A proposed thinning of boundary channels would have to exhibit the exact feedback inverse and pairs with uniformly small response traces. A single vacuum slot of order-one leverage violates the smallness condition if included. Removing it requires a separate identity for the trace.

- Komlós discrepancy problem (2026-12-28) — PROVED as the discrete step of the source. The covariance controls the next round's trace cap, while the mixed block prevents the inverse from amplifying discarded slots. See [riccati-order](riccati-order.md).
