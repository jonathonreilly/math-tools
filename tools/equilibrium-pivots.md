---
name: Uniform Cauchy eigenvalue bounds by rounding a constrained equilibrium
does: Estimates each ordered log eigenvalue up to logarithmic error by two adjacent mass problems.
use_when: The diagonal of a Schur complement and the diagonal of an inverse contain reciprocal products.
kind: bound
field: Spectral asymptotics
status: proved
checked: CHECKED by Codex — two pivot identities, rounding and final mass increment by hand
source: https://hexagonmath.org/2612.09716v1 §1 Uniform logarithmic estimate and §§2–3
found: 2026-12-28
---

## Statement

PROVED. Let $\varphi$ be strictly increasing and continuous on $[0,1]$, positive on $(0,1]$, $C^1$ inside. For distinct interior $s,t$ assume
$$\varphi(t)\ge ct^\delta,\quad
|\varphi(s)-\varphi(t)|/(\varphi(s)+\varphi(t))\ge c|s-t|,\quad
|\varphi'(s)|/|\varphi(s)-\varphi(t)|\le C/|s-t|$$
for $c,C>0,\delta\ge1$. Write $u_j=\varphi((j+1/2)/n)$ for $0\le j<n$. For $K(s,t)=2\log((\varphi(s)+\varphi(t))/|\varphi(s)-\varphi(t)|)$ let $\rho_q$ minimize $\int \rho K\rho$ among densities in $[0,1]$ of mass $q$. Set $S(q)=\max K\rho_q$. Uniformly for $1\le k\le n$, the descending eigenvalues of $C_{ij}=1/(u_i+u_j)$ satisfy
$$\log\lambda_k=-nS(k/n)+O_\varphi(\log(2n)).$$
Real diagonal congruence with entries of absolute value between $n^{-a}$ and $n^a$ adds at most $2a\log n$ error for fixed $a\ge0$.

## Why it works

PROVED. In log coordinates the kernel is a positive sum of exponential kernels. Strict convexity in any interior hole and monotonicity outside the support preclude gaps. Variation therefore gives $K\rho_q\le S(q)$ everywhere with equality on unused capacity almost everywhere.

CHECKED. Select cells where the floor of $n$ times cumulative mass increases. Prefix discrepancy at most two costs $O(\log n)$ against the kernel by integration by parts off one mesh neighborhood, omitting the self term. For $q=k/n$ the inverse of the selected principal matrix has diagonal $2u_i\exp(\sum_{j\ne i}K_{ij})$ over selected sites, by the Cauchy determinant. Interlace and bound by the inverse trace. For $q=(k-1)/n$ use the positive Schur remainder instead. Its unselected diagonal is $(2u_i)^{-1}\exp(-\sum_{j\ {\rm selected}}K_{ij})$. Each unselected cell has unused capacity, so its potential is within $O((\log n)/n)$ of the maximum. Its trace bounds $\lambda_k$ above.

To change mass by $v$ ending at $q'<1$, the difference of densities has energy at most $v\Delta S$ by the two contact inequalities. Pair with $(1-\rho_{q'})/(1-q')$ to bound $\Delta S$ by Cauchy–Schwarz, obtaining $O(v\log(e/(1-q')))$. Integrate the derivative bound up to the endpoint to get $O(v\log(e/v))$ there too.

## Limits

The error permits polynomial factors. It cannot establish the central prefactor. The paper's discrete Airy matching and absolute indexing were not independently checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open for a conditioning check. For a Laplace basis $e^{-u_j t}$ on positive time the Gram matrix is exactly Cauchy. Reject uniform inversion if a fixed mass fraction has $S(q)>0$. These small eigenvalues describe the test basis, not the Hamiltonian.
