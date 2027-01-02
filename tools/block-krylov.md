---
name: Volume-free Krylov tails for a local excitation
does: Use the two growing ends of a commutator word to bound depth uniformly in chain length on bounded time intervals.
use_when: An extensive Hamiltonian acts on a state made by changing a bounded interval of an eigenstate.
kind: bound
field: Quantum spin chains
status: proved
checked: CHECKED the generating function and Taylor remainder by hand.
source: https://arxiv.org/pdf/2612.37196v1 §VII C and Appendix G, p. 49, Eqs. (G17)–(G18)
found: 2026-12-28
---

## Statement

PROVED. Let $H=\sum_j h_j$ be a finite spin chain or ring with one Hermitian bond term per neighboring pair and $\|h_j\|\le J$. Let $H\Omega=E\Omega$, $\|\Omega\|=1$, and $O$ unitary on $r$ consecutive sites. For $\psi=O\Omega$ let $\Phi_\ell$ be the squared projection norm of $e^{-itH}\psi$ onto the span of $H^j\psi$, $0\le j\le\ell$. For $\rho>0$ put $F=\exp(2rJ\rho+2(e^{2J\rho}-1))$. Then
$$1-\Phi_\ell\le F^2(|t|/\rho)^{2\ell+2},\qquad \sum_{\ell\ge0}(1-\Phi_\ell)\le F^2t^2/(\rho^2-t^2)\quad(|t|<\rho).$$

## Why it works

CHECKED. The centered power $(H-E)^m\psi$ is the nested commutator of $H$ with $O$ on $\Omega$. After $p$ support enlargements there are at most $r+p$ internal bond choices but just two growing choices. The exponential generating function for words with $p$ enlargements solves $f_p'=(r+p)f_p+2f_{p-1}$, $f_p(0)=1_{p=0}$, giving $e^{rz}[2(e^z-1)]^p/p!$. Each bracket costs $2J$. Sum, use positivity at $z=2J\rho$ and insert the moment bound into the order-$\ell$ integral Taylor remainder for the centered unitary. Squaring gives the tail.

## Limits

Volume independence needs the eigenstate cancellation. In higher dimensions a growing support can have many exposed bonds. I did not verify the paper's separate infinite-volume limit.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. Failed as a uniform Wilson estimate. The number of exposed faces grows and the electric Hamiltonian need not have bounded local terms. The propagation bound gives no decay to the vacuum.
