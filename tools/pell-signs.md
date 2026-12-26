---
name: Descent of Pell ordinates with opposite residue signs
does: Obtain a subfield square and exclude a zero divisor in the same polynomial test.
use_when: A quadratic extension complexifies at least one real place and auxiliary denominators must stay nonzero.
kind: algebraic
field: Diophantine equations
status: proved
checked: CHECKED the unit quotient, norm argument and sign congruences by hand. Did not verify the global determinant reduction.
source: https://hexagonmath.org/2612.08130v1 §2, coefficient choice and two ordinates
found: 2026-12-26
---

## Statement

PROVED. Let \(K\) be totally real and \(F/K\) quadratic with at least one complex place. Put \(A=\mathcal O_F[S^{-1}]\) for finite rational \(S\). Choose \(E\in\mathcal O_K\) nonsquare in \(K\), positive exactly at places becoming complex and nonsquare in every \(F_v\) above \(S\). For odd \(p\notin S\), \(s,y\in A\), \(s^2-Ey^2=1,\ y\in pA\) imply \(y^2\in K\). For every positive integer \(m\) there are integral \(K\)-solutions with \(s\equiv1,\ y\equiv0\bmod m,\ y\ne0\).

In particular if \(0\ne Y\in pA,\ X\in A\) and \(1+EY^2,1+E(YX)^2\) are squares in \(F\), then \(X^2\in K\).

## Why it works

CHECKED. For \(\lambda=s+y\sqrt E\), nonsplitting above \(S\) forces valuation zero there since inversion preserves each place. Elsewhere integrality of both inverses suffices. Extend conjugation \(\sigma\) of \(F/K\) fixing \(\sqrt E\). Then \(\xi=\sigma(\lambda)/\lambda\) has absolute value one everywhere at infinity, by conjugacy or by the norm equation. Since \(\lambda^2\equiv1\bmod p\), the integer \(\xi^2-1\) is divisible by \(p\) yet all conjugates have modulus at most two. Its norm forces zero. Use \(4Ey^2=\lambda^2+\lambda^{-2}-2\). CITED Dirichlet’s unit theorem supplies positive relative rank over \(K\). Take powers in the order \(\mathcal O_K[\sqrt E]\) congruent to one at the required conductor and modulus.

For a code \(k\equiv1\bmod c_1c_2\), take \(c_1=1+4D^2,\ c_2=2c_1-1\) for a nonzero integer \(D\) divisible by all primes in \(S\). Put \(X=1-4c_1+c_1c_2 X_0\). Then \(X\equiv1,-1\) respectively, excluding \(X=\pm k\) when clearing \(Y\mid X^2-k^2\). For ordinary integer \(k\), use a solution with \(Y=y\) divisible by \(pc_1c_2\), \(s\equiv1\) there. The ordinate of \(\lambda^j\) divided by \(Y\) has square \(j^2\bmod Y^2\) by binomial expansion and equals \(j\bmod c_1c_2\). Choose \(j\equiv\pm k\) prime by prime to sufficient precision, imposing the two signs.

## Limits

Weak approximation supplies the prescribed square classes and signs. The norm argument needs the odd prime and the full set of archimedean conditions. It yields squares, so a separate sign-safe decoder is necessary.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A modulus test on algebraic units does not suppress configurations with small positive action.
