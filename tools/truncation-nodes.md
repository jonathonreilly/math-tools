---
name: Optimal sampling of adjacent polynomial boundaries
does: Certify a whole triangular polynomial ansatz by counting distinct endpoint nodes and one high index.
use_when: Checking many consecutive truncations wastes a shared endpoint each time.
kind: computation-to-proof
field: Polynomial interpolation
status: proved
checked: Codex checked both null examples and the extremal degree contradiction
source: https://hexagonmath.org/2612.08025v1 §3, Freely chosen truncations
found: 2026-12-26
---

## Statement

**PROVED** Let \(D\ge0,\ H(y,t)=\sum_{i=0}^D h_i(y)t^i\) over \(\mathbb Q\) with \(\deg h_i\le i\). Put \(u_j=(2j+1)^2,\ p_j(t)=P_j(1-t)\) for normalized Legendre polynomials. For a finite set \(S\) of positive integers, the identities
\[
 H(u_N,t)p_{N-1}(t)=H(u_{N-1},t)p_N(t)\quad(N\in S)
\]
force \(H=0\) exactly when \(\{u_{N-1},u_N:N\in S\}\) has at least \(D+1\) elements and some \(N>D\). Thus \(\lceil(D+1)/2\rceil\) pairwise nonconsecutive indices above \(D\) suffice and are optimal.

## Why it works

**CHECKED** Too few nodes allow \(t^D\) times their vanishing polynomial. If all \(N\le D\), use the [boundary construction](legendre-boundary.md) with \(F(y)=\prod_{j<D}(y-u_j)\) and \(b=t^{D+1}\).

Otherwise let \(e\) be the lowest nonzero \(t\)-degree. A nonzero sampled evaluation exists by the node count. At the last such edge \(M\), the two evaluations are nonzero and \(p_M\) divides the one at \(u_M\), by coprimality from the recurrence. Since \(p_M(0)=1\), \(M+e\le D\). All nodes of higher sampled edges are strictly beyond \(u_M\) and roots of \(h_e\). Their count \(k>0\) obeys \(D+1\le M+1+k\le M+1+e\le D+1\). So these are all \(e\) roots, implying distinct absolute values at \(u_{M-1},u_M\), contrary to equality of the lowest coefficients.

## Limits

Samples are exact polynomial identities in \(t\), not evaluations at one \(t\). The prescribed degree pattern is essential. I did not test general endpoint ansätze.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). No bounded triangular polynomial ansatz for the torus pressure. A few cutoff samples would give no such certificate.
