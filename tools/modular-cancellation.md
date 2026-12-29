---
name: Realizing a flow by cancelling a modular action
does: Produce a relative commutant carrying a chosen flow as the modular action of an operator-valued weight.
use_when: The desired flow need not be modular for a scalar weight on the original algebra.
kind: construction
field: Von Neumann algebras
status: proved
checked: Codex checked the sign of the cocycle and the opposite dual action argument.
source: https://hexagonmath.org/2612.06603v1 §§3–4 construction proposition in the invariant-weight case
found: 2026-12-26
---

## Statement

PROVED. Let $\alpha$ be a continuous one-parameter automorphism group of a von Neumann algebra $A$ preserving a faithful normal semifinite weight $\omega$. Choose a factor $Q$ with faithful normal state $\varphi$ and a type $\mathrm{II}_1$ subfactor $N$ such that $N'\cap(Q\rtimes_{\sigma^\varphi}\mathbb R)=\mathbb C$. Put
$$\beta_t=(\alpha_{-t}\sigma^\omega_t)\otimes\sigma^\varphi_t,\qquad M=(A\bar\otimes Q)\rtimes_\beta\mathbb R.$$
For the copy $1\otimes N$, $N'\cap M=A\otimes1$ and a faithful normal semifinite operator-valued weight $M\to N$ induces $\alpha$ there.

## Why it works

CHECKED. Invariance ensures commuting actions. Embed into the tensor product of the two separate crossed products by sending a translation to the pair of simultaneous translations. In the regular model the change from two time coordinates to one time and their difference, with the modular implementer on the second factor, realizes this embedding. The commutant condition leaves only the first factor. Opposite dual actions fix the diagonal copy, so what remains belongs to $A$. The dual weight fixes translations under its modular group. Perturb by $\lambda(-t)$ to obtain $\beta_{-t}\sigma_t^{\omega\otimes\varphi}=\alpha_t\otimes1$. This fixes $N$, so the trace on $N$ supplies the scalar base for Haagerup's factorization.

## Limits

CITED dual-weight formulas, cocycle perturbation and Haagerup's existence theorem. §3 supplies an auxiliary triple. The general case stabilizes first and removes an inner action, beyond the version checked here. Finiteness on the relative commutant need not hold.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a spectral criterion. Translation on $L^\infty(\mathbb R)$ preserves Lebesgue integration and already fits the construction with continuous frequencies approaching zero.
