---
name: Balancing a PPT contraction
does: Two positive partial transposes give a trace-norm bound for the realigned composite in arbitrary finite dimensions.
use_when: Separate Frobenius estimates lose a factor because the intermediate marginals differ.
kind: bound
field: Quantum information
status: proved
checked: Independent reduction-map proof and regularized gauge cancellation by Codex (hand check)
source: https://hexagonmath.org/2612.05797v1 §3, Theorem 3.1, pp. 4–5
found: 2026-12-22
---

## Statement

PROVED as reported. On finite complex spaces let $X$ on $A\otimes B$ and $Y$ on $B\otimes C$ be positive semidefinite and remain so under partial transpose (PPT). Define $R(X)_{aa',bb'}=X_{ab,a'b'}$ and similarly for $Y$. Set $P=\mathrm{Tr}_A X,\ Q=(\mathrm{Tr}_C Y)^t$. Then
$$\|R(X)R(Y)\|_1\le\mathrm{Tr}(PQ),$$
where the norm sums singular values. The right side is the trace after Choi composition with input first. No trace preservation is needed.

## Why it works

PROVED. The paper expands an antisymmetric square using Gram factors of $X$ and its partial transpose. CHECKED independently. The map $D(S)=\mathrm{Tr}(S)I-S^t$ is completely positive since its Choi matrix is identity minus swap. Apply it to the first factor of $X^{t_A}$ to get $I_A\otimes P-X\ge0$. Trace against $X$ to obtain $\|X\|_F\le\|P\|_F$.

Set $P_e=P+eI,Q_e=Q+eI$ for $e>0$ and $H=P_e^{-1/2}(P_e^{1/2}Q_eP_e^{1/2})^{1/2}P_e^{-1/2}$. Congruence filters $G=H^{1/2}$ on $X$ and $G^{-t}$ on $Y$ at the shared leg cancel in the contraction and preserve PPT. Both transformed marginals (second transposed) are bounded above by $M=GP_eG=G^{-1}Q_eG^{-1}$. Frobenius Cauchy gives trace norm at most $\mathrm{Tr}(M^2)=\mathrm{Tr}(P_eQ_e)$. Send $e$ down to zero.

## Limits

This rules out detection by realignment. It does not imply separability or strict contraction. Rank-one product maps can saturate it. No Lean replay here.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open for finite truncations only. Construct an actual Choi cut of two blocked transfer slabs. A negative eigenvalue after partial transposition kills this use. Reflection positivity alone is insufficient, as the identity channel has a positive Choi matrix and an indefinite swap after transpose. A successful test still needs a uniform strict deficit and tail control.
- PPT-squared problem (2026-12-22) — PROVED obstruction. A search for entanglement of such a composite needs a witness beyond the plain realignment norm.
