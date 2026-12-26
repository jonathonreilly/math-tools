---
name: Continuous conversion of a diagonal into a weighted cycle
does: Distribute one unitary mismatch among N matrix entries at operator norm cost below 3π/N.
use_when: Two unitary lifts differ by a logarithm after a degree-one change of variable and scalar evaluations can be added.
kind: comparison
field: C*-algebra extensions
status: proved
checked: Codex checked eigenvectors, permutation closure, smoothing error and the noncommuting closing weight.
source: https://arxiv.org/abs/2612.40181 §4.1–4.3 pp. 17–20, Lemma 4.1 and Proposition 4.3
found: 2026-12-26
---

## Statement

PROVED step. In a unital C*-algebra let $N\ge2$, $d=2\pi/N$, $\zeta=e^{id}$, $D(u)=\operatorname{diag}(u,\zeta,\ldots,\zeta^{N-1})$. Let $C(y)$ have unit subdiagonal and top-right entry $y$, otherwise zero. Define $\chi(e^{it})=e^{i\theta(t)}$ by linear interpolation through $(0,0),(d,\pi),(2\pi-d,\pi),(2\pi,2\pi)$, dropping duplicates. A continuous unitary matrix $R$ on the circle satisfies
\[
\|R(u)D(u)R(u)^*-C(\chi(u))\|<\pi/N
\]
for every unitary $u$. If $y_j=\chi(u_j)$ and $y_1y_0^*=e^{ik}$ with $k=k^*$, $\|k\|\le\pi$, then $D(u_1)$ and $D(u_0)$ are unitarily conjugate to within $3\pi/N$.

## Why it works

CHECKED. Diagonalize $C$ by columns $N^{-1/2}(\lambda_j^{-r})_{r=0}^{N-1}$, $\lambda_j=e^{i(\theta+2\pi j)/N}$. Sort the moving diagonal entry into slot $\lfloor t/d\rfloor$ on each open interval. Angular error is at most $d/2$, chord error $a=2\sin(\pi/(2N))$. Smooth each swap over half-width $(\pi/N-a)/2$ by rotating the antisymmetric line through phase $\pi$. The extra cost is at most that half-width since only two nearly coincident entries mix. The final permutation cancels the cyclic monodromy of the eigenbasis. For comparison conjugate $C(y_1)$ by blocks $H_j=e^{-i(N-1-j)k/N}$. Each interior weight becomes $e^{ik/N}$ and the closing weight is $e^{ik/N}y_0$ without commuting $y_0$ through $k$.

## Limits

The first bound holds without a logarithm. The second needs one and adds $N-1$ scalar summands. The paper also keeps a common ideal fixed via its annihilator and moves the added evaluations into connecting maps. I did not audit the classification and range proofs.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for normalized free-energy control by itself. A twist spread round $N$ time slices costs order $1/N$ per step. Telescoping can still cost order one before any spatial multiplicity. The same construction works for a scalar phase.
