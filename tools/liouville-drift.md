---
name: Obstructing a Weinstein structure by drift on a cover
does: Use a closed form positive on a Liouville field and Hamiltonian recurrence upstairs to exclude every Weinstein primitive.
use_when: A closed form winds monotonically and a covering space has a nondisplaceable compact set.
kind: counterexample
field: Symplectic geometry
status: proved
checked: Codex checked the cohomology correction and the two flow estimates by hand, without rebuilding symplectic homology.
source: https://arxiv.org/pdf/2612.36635v1 §2 pp. 2–4, Proposition 2.2 and Lemmas 2.3–2.4
found: 2026-12-28
---

## Statement

PROVED. Let \((X,d\lambda_0)\) be Liouville with \(\iota_{Z_0}d\lambda_0=\lambda_0\), complete flow and exhaustion by compact Liouville domains. Suppose a smooth closed one-form \(\alpha\) satisfies \(\alpha(Z_0)>0\) everywhere. If on some covering \(\pi:\widetilde X\to X\) one has \(\pi^*\alpha=du\) and a compact set \(K\) meeting its image under every Hamiltonian isotopy of the cover, the symplectic manifold is not symplectomorphic to a Weinstein manifold.

## Why it works

Pull back a proposed Weinstein primitive \(\mu\), with complete flow. CHECKED for \(\Psi_t=\Phi_0^t\Phi_\mu^{-t}\), the difference \(\Psi_t^*\lambda_0-\mu=-e^t(\Phi_\mu^{-t})^*(\mu-\lambda_0)\). Both flows are isotopies, so \([\Psi_t^*\mu-\lambda_0]=(2-e^t)[\mu-\lambda_0]\). At \(\log2\) this gives a Weinstein primitive \(\lambda_1\) differing by an exact form. The same difference formula, now for the pulled-back contraction of the generator of \(\Phi_0^t\Phi_1^{-t}\) with the symplectic form, makes that comparison Hamiltonian upstairs.

For any \(T\), choose \(x,y\in K\) with \(z=\widetilde\Phi_1^{-T}x=\widetilde\Phi_0^{-T}y\). Backward flow from \(\pi K\) stays in a fixed Liouville domain, so \(u(z)-u(y)\le-\epsilon T\). On the Weinstein return arc to \(x\), the integral of \(\alpha\) is bounded independently of \(T\). Indeed the arc projects into a compact sublevel of the exhausting Morse function \(\phi\). Subtract a cutoff primitive near the finitely many critical points, after which the remaining form on \(Z_1\) is bounded in absolute value by \(C\,d\phi(Z_1)\). Thus \(u(x)-u(y)\) would tend to minus infinity on a compact set.

## Limits

Nonnegative drift without a positive minimum on the trapping domain is insufficient. Nondisplaceability must hold on the cover. To use compactly supported isotopies only, cut off along the compact trace of \(K\).

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no application seen. The Hamiltonian intersection condition supplies recurrence of a geometric flow, with no quantum spectral bound.
