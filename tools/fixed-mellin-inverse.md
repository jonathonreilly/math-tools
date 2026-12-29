---
name: Fixed Dirichlet inverse and successive Mellin orders
does: Preserves cancellations between weights in a joint limit of quadratic twists by turning coincident leading terms into different derivatives.
use_when: Several weighted sums share coefficients and normalizing separately at each frequency would destroy the original linear combinations.
kind: comparison
field: Analytic number theory
status: proved
checked: Codex rederived the local convolution gain, power of the scaling parameter and derivative orders and checked the prime-square drift.
source: https://hexagonmath.org/pdf/2612.07558v1 Theorem 2.1, §§2.3, 4–5 and 7, pp. 4–5 and 8–18
found: 2026-12-28
---

## Statement

PROVED. Fix finitely many multiplicative complex sequences \(\lambda_j(1)=1\), each designated real or complex and real-valued for a real index. At every prime require
\[
 \log\sum_{\ell\ge0}\lambda_j(p^\ell)u^\ell
 =\sum_{\ell\ge1} b_j(p,\ell)u^\ell/\ell,\qquad |b_j(p,\ell)|\le H
\]
as formal series for one fixed positive integer \(H\). Write \(b_j=b_j(p,1)\). For the three numerators \(b_i\overline b_j,\ b_i b_j,\ b_j(p,2)\), summing over primes with denominator \(p^{1+w}\) must give respectively
\[
 \delta_{ij},\quad \delta_{ij}1_{\{j\ {\rm real}\}},\quad\kappa_j\in\mathbb R
\]
times \(\log(1/w)\), each up to a holomorphic germ at zero from \(\Re w>0\).

Take for each index a nonzero finite-dimensional real space of locally bounded piecewise continuous real weights \(K\) on \((0,\infty)\), identified almost everywhere with representatives chosen linearly. Require \(K(y)=K_0+O(y^\epsilon)\) at zero for some \(\epsilon>0\), and \(O_A(y^{-A})\) for every \(A>0\) at infinity. Let \(q_j\) be the smallest order at zero of a nonzero weight's Mellin transform \(M_K(s)=\int_0^\infty K(y)y^{s-1}dy\), counting a simple pole as \(-1\). Require \(q_j-\kappa_j/2\ge-1/2\).

Sample either a uniform prime \(P\in(X,2X]\) optionally in a fixed reduced progression with \(\chi(n)=(n/P)\), or a uniform fundamental discriminant \(X<|D|\le2X\) optionally of fixed sign with \(\chi(n)=(D/n)\). Put \(L=\log X\). For any predetermined \(T\to\infty,\ T\le L/(\log L)^2\), any fixed \(0<c<d\), form coordinates in a basis of each space,
\[
 U_{j,K}(x)=\sum_{n\ge1}\lambda_j(n)\chi(n)n^{-1/2}K(nx),
\]
splitting complex indices into real and imaginary parts. On \((e^{-dT},e^{-cT})\) the minimum number of strict sign alternations over all nonzero real coefficient vectors tends to infinity in probability. Zeros are ignored. The vector may be chosen after the sample.

## Why it works

PROVED. Eliminate successive leading Laurent coefficients to get a basis \(M_{K_{j,l}}(s)=s^{q_{j,l}}(1+O(s))\) with strictly increasing integer orders starting at \(q_j\). Mellin uniqueness makes the procedure terminate. For dilates \((hy)^\nu e^{-hy}\), \(\nu>0\), division by the common gamma factor leaves the Vandermonde matrix in \(-\log h\), so distinct dilates give consecutive orders.

Let \(a=1/T,\ Y=\exp(L/\sqrt{\log L})\). Truncate the Dirichlet series with terms \(\lambda(n)\chi(n)n^{-1/2-s}\) at \(Y\) to get \(D_\lambda(s)\). Define \(B_\lambda(s)\) likewise with the Dirichlet inverse of \(\lambda\). Use \(R(z)=D_\lambda(az)B_\lambda(a)\). **Freeze the inverse at the real point.** The moving inverse is used only to justify integrating a logarithmic derivative on bounded segments.

CHECKED. For \(z=1+it\) the coefficient through \(Y\), after removing \(\chi(n)n^{-1/2-a}\), at \(p^r,\ r>0\), is
\[
 \sum_{s=1}^r\lambda(p^s)\lambda^{-1}_{*}(p^{r-s})(p^{-iats}-1).
\]
This gains \(\min(1,a|t|\log p)\) up to \(2r d_{2H}(p^r)\) where \(d_k\) counts ordered factorizations into \(k\) positive factors. In the second moment even the cross terms at \(p^2\) are summable with cost \(O(1+\log(2+|t|))\) in the log of the bound. Terms above \(Y\) gain \(Y^{-a}\), smaller than every fixed power of \(1/L\).

PROVED. Lemma 4.1 works on larger auxiliary samples, uniform integers for discriminants and a squared upper-bound sieve weight for primes. Nonsquare expectations cost \(O(nLX^{-9/10})\), missing prime probabilities at most \(1/p+O(LX^{-9/10})\). Paired primes give independent Gaussian limits. Prime squares contribute \(-\kappa_j\log z/2\) by differencing the third prime sum at \(2az,2a\). Higher powers vanish. The original laws are dominated by constant multiples of the auxiliary laws for transferring rare failures.

CHECKED. Substitution \(y=ne^{-v/a}\) gives the bilateral Laplace transform of \(a^{-1-q_{j,l}}B_{\lambda_j}(a)U_{j,K_{j,l}}(e^{-v/a})\) for the truncated sum as \(a^{-q_{j,l}}M_{K_{j,l}}(az)R(z)\). The resulting local test limit under the auxiliary law is derivative \(q_{j,l}-q_j\) of [the causal distribution](causal-noise.md) with exponent \(q_j-\kappa_j/2\). Polynomial second moments on the line suffice against rapidly decreasing test transforms. The omitted arithmetic tail is negligible on compact test supports.

PROVED. For \(B+1\) ordered disjoint subintervals take countably dense nonnegative tests in each. On the unit sphere of directions maximize the required alternating signed pairing over the first \(n\) tests in each interval, then minimize over intervals and directions. Strict positivity for some finite \(n\) follows almost surely by compactness and simultaneous oscillation. Fix \(n\) for failure probability below any given tolerance before using weak convergence of that finite array. Strictly signed integrals give signed points. The normalizations are invertible with probability tending to one and constant in \(v\).

## Limits

The limit law in this proof is for the auxiliary measures. Domination alone does not transfer weak limits. The theorem gives no rate in a prescribed window. CITED inputs include the prime number theorem in fixed progressions and, in the newform application, Deligne and Rankin–Selberg theory. I did not independently verify those inputs or all sieve and tightness estimates.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · open for short distances.** For a finite collection of dilated smears extract successive logarithmic moments before comparing mixed correlators. First check that the resulting independent rows survive contact subtraction with uniformly bounded remainders. A row that becomes a null field, or a different mixing matrix at each separation, defeats this transfer. See the explicit two-scale test in the batch coverage. This is a field-identification test only.
- **Character sums. PROVED** for the joint sharp and exponential cutoffs via \(K=\sqrt y\,1_{y\le1}\) and \(\sqrt y\,e^{-y}\), \(\lambda=1\). Their different higher coefficients matter at the threshold. The argument gives no deterministic result for a specified character.
