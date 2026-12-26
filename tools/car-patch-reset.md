---
name: Local Gibbs comparison by fermionic mode resets
does: Turn a bounded interaction commutator into a volume-independent trace norm bound on a finite patch.
use_when: A free quadratic reference is available and odd interaction errors anticommute at a distance.
kind: comparison
field: Quantum statistical mechanics
status: proved
checked: CHECKED by Codex on the five-neighbour bound, off-diagonal block compression and reset telescoping.
source: https://hexagonmath.org/pdf/2612.08180v1 pp. 1, 4–5, (1)–(2) and Theorem 6
found: 2026-12-26
---

## Statement

PROVED. On the full Fock space of \(N\ge8\) periodic fermion modes with canonical anticommutation relations, take
\[
H_U=-\sum_x(c_x^*c_{x+1}+c_{x+1}^*c_x)
 +U\sum_x(n_x-1/2)(n_{x+1}-1/2)=d\Gamma(h)+UV,
\quad n_x=c_x^*c_x .
\]
At any real \(U\) and \(0<\beta<\infty\) let \(\rho_U\) be the normalized Gibbs density. For any \(L\) sites \(Y\), the restrictions to their CAR algebra satisfy
\(\|\rho_U|_Y-\rho_0|_Y\|_1\le\min(2,4L\sqrt{10}\,\beta |U|)\).

## Why it works

For \(a(f)=\sum f_x c_x\), each \([V,c_x]\) is odd, norm at most one and supported within one step. CHECKED. Bounding \(T^*T\) by \(\{T^*,T\}\) for \(T=[V,a(f)]\) leaves five neighbours per site, giving \(\|T\|^2\le10\|f\|_2^2\). Put \(C=(1+e^{\beta h})^{-1}\). Differentiate
\(\mathrm{Tr}(\rho_U^{1-t/\beta}a(e^{th}Cg)\rho_U^{t/\beta}B)\)
from zero to \(\beta\). The free part cancels and \(\|e^{th}C\|\le1\). Hölder bounds the endpoint difference by \(\epsilon\|g\|\|B\|\), with \(\epsilon=\sqrt{10}\beta|U|\).

Diagonalize the compression of \(C\) to \(Y\). For mode \(i\) with eigenvalue \(\lambda\), the exterior term anticommutes with odd local tests. Trace duality and parity give \(\|\lambda\sigma a_i-(1-\lambda)a_i\sigma\|_1\le\epsilon\) for \(\sigma=\rho_U|_Y\). In mode-first blocks \(A,X,X^*,D\) this bounds both \(\|X\|_1\) (pinch the error) and \(\|\lambda A-(1-\lambda)D\|_1\) (compress it). Resetting this mode to probabilities \(1-\lambda,\lambda\) costs at most \(4\epsilon\). Each off-diagonal matrix unit dies when a differing mode is reset. Diagonal signs cancel. The composite reset gives the free restriction. Telescope with trace-norm contractions.

## Limits

A fixed-sector ensemble loses the endpoint identity. The estimate grows with patch size and inverse temperature. The separate obstruction to dissipative preparation also uses CITED conserved charges whose continuation I did not audit.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, failed as a direct transfer. Disjoint Wilson link multipliers commute, so the odd anticommutator cancellation is absent. A fixed physical patch also has a growing number of links.
