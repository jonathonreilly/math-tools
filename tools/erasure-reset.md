---
name: Forward reset cost from correctable erasure
does: Turn decoupling of any erased qubit into an exact forward relative entropy for mixed logical states.
use_when: A reset is compared to the old state and the reference system must retain the logical information.
kind: bound
field: Quantum information
status: proved
checked: Codex checked the purification identities and the failure with a fixed ancillary qubit.
source: https://hexagonmath.org/2612.06701v1 §3 reset identities and entanglement theorem part 1
found: 2026-12-26
---

## Statement

PROVED. Let a code subspace of $N$ qubits correct erasure of each known single site. Let $\rho$ be any density operator supported on the code. With natural logs and $\bar i$ the other qubits,
$$D(\rho\|(I_i/2)\otimes\rho_{\bar i})=\log2+S(\rho_i).$$
For positive common reset rate $\gamma$ the sum of these forward terms weighted by $\gamma$ equals $2N\gamma\log2$ precisely when every one-site state is maximally mixed. For separable states that sum is at most $N\gamma\log2$.

## Why it works

CHECKED. Erasure correction means every single-site observable compresses to a scalar on the code. Purify a logical mixture by $R$. Its matrix elements give $\rho_{Ri}=\rho_R\otimes\rho_i$, so $S(\bar i)=S(R)+S(i)$ and $S(R)=S(\rho)$. Expand the relative entropy. For separable states use concavity of conditional entropy on mixtures of products.

## Limits

Adding a fixed pure qubit preserves erasure correction but that site contributes only $\log2$. The reverse divergence in the full reset entropy production can be infinite. The paper's reference-assisted thermal bound separately assumes a complete modified log Sobolev inequality. No uniform constant follows here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Local erasure correction permits multiple indistinguishable logical states, precisely what a full excited-trace bound must exclude.
