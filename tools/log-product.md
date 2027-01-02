---
name: Tracial log bound for singular products
does: Turn multiplication into a one-sided Hilbert increment bound without inverses.
use_when: Products have kernels and the desired drift involves logarithms of singular values.
kind: comparison
field: Finite von Neumann algebras
status: proved
checked: CHECKED by hand the path compression, endpoint order and scalar regularization.
source: https://hexagonmath.org/2612.09703v1 Lemmas 2–4, Proposition 5 and proof of Theorem 1
found: 2026-12-29
---

## Statement

PROVED. In a von Neumann algebra with faithful normal tracial state $\tau$ let $\|X\|_2^2=\tau(X^*X)$, $F(A)=\log(1+A^*A)$. For arbitrary $A,B$ there, put $C=F(BA)$. Then
$$\tau(C(C-F(A)))\le\|C\|_2\|F(B)\|_2.$$
Thus $F(T^n)/n$ converges in $L^2$ and strongly. In any finite von Neumann algebra $|T^n|^{1/n}$ converges strongly.

## Why it works

For $X=1+B^*B$ take $W=1+A^*X^tA$, $0\le t\le1$. CHECKED. $W^{-1/2}W'W^{-1/2}=V^*(\log X)V$, where $V=X^{t/2}AW^{-1/2}$ and $V^*V=1-W^{-1}$. Its 2-norm is at most $\|F(B)\|_2$. For $H=\log W$ the same derivative equals $\int_{-1/2}^{1/2}\exp(s\,\mathrm{ad}_H)H'\,ds$. The commutator operator is self-adjoint on tracial $L^2$, so the averaged multiplier is at least one by symmetry. Integrate the resulting bound for $H'$. Operator monotonicity gives $H(1)\ge C$, and $\tau(C^{1/2}(H(1)-C)C^{1/2})\ge0$. Pair with $C$ and apply Cauchy–Schwarz.

Use [record slope](record-slope.md) with $A=T^k,B=T^{n-k}$. Uniform operator bounds after division by $n$ allow the strong limit. Apply this to $T/\delta$ for every $\delta>0$ and exponentiate to recover $(\delta^{2n}+|T^n|^2)^{1/(2n)}$ within operator norm $\delta$ of the desired root. The general case splits centrally into tracial summands.

## Limits

The added identity hides rates below one without the $\delta$ step. There is no operator norm rate from the argument.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Failed as a direct gap input. For a positive transfer matrix the root sequence is constant. A normalized trace can also hide a single slow mode of weight $1/N$ in dimension $N$. The method may help with nonnormal products but gives no bound on the unnormalized excited trace.
- Invariant subspace problem (2026-12-29) · PROVED in the paper's last proposition that a nonscalar strong limit gives a proper hyperinvariant subspace by a growth filtration. General bounded operators can lack the limit, so this is a restricted test.
