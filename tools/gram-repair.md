---
name: Repairing a rectangular factor with a relative residual
does: Lift a small positive residual into a correction whose squared norm gains a second relative factor.
use_when: A positive square is truncated and may have a kernel, and only relative order plus additive slack is available.
kind: comparison
field: Matrix analysis
status: proved
checked: Codex checked the range restriction, noncommuting square inequality and constants
source: https://arxiv.org/pdf/2612.35578v1 §7.4, pp. 29–30, equation (7.7)
found: 2026-12-26
---

## Statement

PROVED. Write $[A]=AA^t$ for a real rectangular matrix. If $S=[A]+R$ with $0\preceq R\preceq\delta S+\gamma I$, $0<\delta\le1/2$, $\gamma\ge0$, there is $V$ with one extra column per row of $A$ such that
\[
 [V]=S,\qquad [V-(A\mid0)]\preceq8\delta R+6(\gamma/\delta)I.
\]

## Why it works

CHECKED. Put $Z=(A\mid\sqrt{\gamma/\delta}I)$, $C=[Z]$. Then $R\preceq2\delta C$. On the range of $C$ define $F=C^{-1/2}RC^{-1/2}$, $J=(\gamma/\delta)C^{-1}$. Thus $0\preceq F\preceq2\delta I$, $0\preceq J\preceq I$. Take $V=C^{1/2}(I+F-J)^{1/2}C^{-1/2}Z$ with zero extension. The middle square equals the normalization of $S$, so $[V]=S$. Functional calculus for the single matrix $F-J$ gives
$(\sqrt{I+F-J}-I)^2\preceq(F-J)^2\preceq2F^2+2J^2\preceq4\delta F+2J$.
Conjugate back and bound the square of the sum of the two changes by twice the sum of squares.

## Limits

For $\gamma=0$ the kernel of $C$ causes no error because $S$ vanishes there. If $\gamma$ is comparable to $\delta$, the additive term need not be small. No bound on the number of repeated repairs follows.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open for a finite projected transfer kernel $S$. Test the relative inequality on a vector killed by the retained columns. It forces $\gamma\ge(1-\delta)\langle v,Sv\rangle$ for unit $v$ there. Even a small scalar floor must be summable in trace as the representation cutoff grows.

  CHECKED by hand. Replace $\gamma I$ by any $\Gamma\succeq0$ in finite dimension. Use $(\Gamma/\delta)^{1/2}$ as the new block and $J=C^{-1/2}(\Gamma/\delta)C^{-1/2}$ on the support. The argument still works without simultaneous diagonalization. In particular the squared Frobenius error is at most $8\delta\operatorname{Tr}R+6\operatorname{Tr}\Gamma/\delta$. An identity floor would make the second term proportional to dimension.

  **CHECKED · A cheaper test when only the pressure matters.** Take even $s\ge100$ and $S=T^{s/2}$ for the transfer matrix on $(2s)^3$. Let $P$ be any rank-one orthogonal projection, $Q=I-P$. For the order hypothesis with general $\Gamma$, test
\[
 \|Q[A]Q\|_{\rm HS}+\|Q\Gamma Q\|_{\rm HS}
       \le (1-\delta)\|S\|_{\rm HS}/\sqrt{66}.
\]
  Indeed $(1-\delta)QSQ\preceq Q([A]+\Gamma)Q$. By Hilbert–Schmidt norm monotonicity for positives and codimension-one eigenvalue interlacing, $\sum_{i>0}\lambda_i(S)^2\le\|QSQ\|_{\rm HS}^2\le\|S\|_{\rm HS}^2/66$. Write $\eta$ for the leftmost sum divided by $\|S\|_{\rm HS}^2$. The normalized top weight at time $s$ is $1-\eta$, so
\[
 D(s)\le-2\log(1-\eta)\le2\log(66/65)<\log(4225/4097).
\]
  Conversely [rectangle-tail](rectangle-tail.md) gives $\eta\le1/65$ from that directional hypothesis. The two tolerances differ little. Compression alone proves this pressure test, so lifting a factor is useful only if it must enter a further construction. For compact positive transfer the compression argument passes directly by the min–max principle with Hilbert–Schmidt bounds on the full operator. A finite truncation without a bound on discarded modes gives no such conclusion. Compare the library's open-slab-residual for a subtraction using a trial vector. ARGUED. Reject this approach at a given scale if even the best projection leaves $\eta>1/66$ or if the slack grows with the cutoff.
