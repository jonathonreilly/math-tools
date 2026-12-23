---
name: Ellipsoidal moment minimizer and unit-sphere penalty
does: Separate the cost of a wrong moment tensor from variation of fitted radii.
use_when: The second moment is fixed but lengths may or may not vary.
kind: rigidity
field: Convex geometry
status: proved
checked: Scan author checked strict fourth-moment penalty by tensor contraction
source: Hexagon 2612.04487v2 [Mahmoud Fakhry, Theorem 1 and (7)–(9)](https://hexagonmath.org/pdf/2612.04487v2) [2026-12-19 L276–298](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L276-L298)
found: 2026-12-19
---

## Statement

For independent copies $X,X'$ in finite real dimension with finite $2k$ moment, $k\ge2$ integral, diagonalize $C=EXX^\top\ne0$ with eigenvalues $\lambda_i$. Choose positive finite quadrature $\sum w_s(z_s\cdot v)^{2k}=\|v\|^{2k}$. Minimize $H=\sum w_s q_s^k$, $q_s=\sum b_i^2z_{si}^2$, subject to $\lambda\cdot b=1$. Put $B=\operatorname{diag}b,L=1/H,r(v)=v^\top Bv,T[v^{\otimes 2k}]=Lr(v)^k$. Then $E\langle X,X'\rangle^{2k}-L=\|EX^{\otimes 2k}-T\|_F^2+2L E[r(X)^k-1-k(r(X)-1)]$, and zero is attainable.

## Why it works

Stationarity gives $Lb_i\sum w_sq_s^{k-1}z_{si}^2=\lambda_i$. Use $B^{1/2}z_s/\sqrt{q_s}$ with masses $Lw_sq_s^k$ omitting zeros and randomize coordinate signs. This realizes $C,T$ on $r=1$.

## Limits

For unit lengths and $k=2$ contraction with $I$ forces extra cost at least $\|C-L((\operatorname{tr}B)B+2B^2)/3\|_F^2/\operatorname{rank}C$. Equality to zero here forces $I=B$ on the range by pairing the contraction difference with $I-B$, hence scalar $C$ there.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open for normalized half-period rows. Projection loses unit lengths and renormalization changes $C$. The penalty can vanish with rank and the unknown spectrum still enters $L$.
