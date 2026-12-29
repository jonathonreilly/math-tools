---
name: Minimax multiplicity modulo quantized losses
does: Distinguish nonzero critical limits even when the number of lost concentration profiles is unknown.
use_when: Losses have a common energy unit and minimax levels approach its multiples strictly from above.
kind: local-to-global
field: Critical elliptic equations
status: proved
checked: CHECKED by the reader, the nested-level argument and residue selection.
source: https://arxiv.org/pdf/2612.40187 §§1.1–1.2, Lemma 5.1 and §6, pp. 3–4, 28, 33–35
found: 2026-12-26
---

## Statement

**PROVED** (abstract form). Let $J$ be $C^1$ on a real Hilbert space, $J(0)=0$. For infinitely many indices $k$ take a nonempty compact set $A_k$ and a continuous forward flow $\phi_t^k$ decreasing $J$. Fix $e>0$. For integers $n_k$ assume
\[
n_ke<c_k=\inf_{t\ge0}\max_{v\in A_k}J(\phi_t^kv)
\le n_ke+\eta_k,\qquad 0<\eta_k<e,\quad\eta_k\to0 .
\]
Along orbits above or at $c_k$ let the energy derivative be $-\|\nabla J\|^2/(1+\|\nabla J\|)$. Assume every sequence of energy tending to $c_k$ and gradient tending to zero has a subsequence converging weakly to a critical $u$ with $J(u)\ge0$ and $c_k-J(u)\in e\mathbb Z_{\ge0}$. Then there are infinitely many distinct nonzero critical values.

## Why it works

**CHECKED** The closed sets $\{v\in A_k:J(\phi_\ell^kv)\ge c_k\}$ are nonempty and nested for positive integral $\ell$. One initial point works for every time. Its energy tends to $c_k$ by squeezing. The energy drop over each late unit interval tends to zero, so some times give gradients tending to zero. The weak limit retains exactly the residue $c_k-n_ke\in(0,\eta_k]$ modulo $e$. Choose a subsequence with successive residues less than half the previous ones.

**PROVED** In the paper boundary and interior profiles cost $e$ and $2e$. Orthogonal fibers with fixed sum of scale powers give the strict lower bound, while weak compactness alone would permit zero.

## Limits

Incommensurate losses or levels exactly at the multiples break the argument. The lower excess can depend on $k$. I did not independently check the entire profile extraction or the curvature estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — A classical action concentration problem may have quantized losses. The Wilson free-energy defect varies continuously with the coupling at finite volume and has no supplied quantization law. No use seen for its gap estimate.
- **ARGUED** Critical Neumann multiplicity in dimension three on convex domains (2026-12-26) — first recover a strictly positive excess where the boundary curvature term has the opposite sign. The cited construction needs a negative-curvature patch there.
