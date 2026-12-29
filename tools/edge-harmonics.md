---
name: Removing cycles from a product of nonnegative harmonic factors
does: Force a zero at every commuting pair in a graph while preserving the integral over independent Haar variables for every fixed choice of transports.
use_when: Pair conditions overlap, cycles spoil the normalization, and a polynomial of degree bounded in the vertex degree is affordable.
kind: construction
field: Compact harmonic analysis and SU(2) lattice gauge theory, local derivation
status: conditional
checked: CHECKED by Codex by integration in vertex order and an equal-degree cycle counterexample. Lean checks the local cancellation from orthogonality and the convolution arithmetic.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Rationality-of-the-Canonical-Unramified-Arthur-Filtration-September-24-2026/paper.pdf §6, finite character tests (inspiration only). Local construction below and ../work/Harmonic.lean
found: 2026-12-26
---

## Statement

**CHECKED here.** Let a finite loopless graph have maximum degree $\Delta\ge1$. Order its vertices. Orient each edge from the earlier vertex to the later one. Give the $d$ edges leaving each vertex the degrees $2,4,\ldots,2^d$ in any order. Write $\ell_e$ for the assigned degree and $s_v=\sum_{e\ni v}\ell_e$ for the sum over **all** incident edges. Choose arbitrary fixed rotations $R_e\in SO(3)$ from the head frame to the tail frame.

For unit quaternions $U_v$ put $\operatorname{Im} U_v=r_v x_v$, $r_v\ge0$, $x_v\in S^2$. Write $P_j$ for the Legendre polynomial normalized at one, and $\rho_{2k}=\binom{2k+2}{k+1}/2^{2k+1}$. Form
$$
W=\prod_v\frac{r_v^{s_v}}{\rho_{s_v}}
\prod_{e=(v,w)}\bigl[1-P_{\ell_e}(x_v\cdot R_e x_w)\bigr].
$$
Use one for isolated vertices and continuous extension at zero radii. Then $W\ge0$ is polynomial of degree at most $\Delta 2^\Delta$ in each quaternion and
$$\int W\,\prod_v dU_v=1$$
for probability Haar measure, independently of all rotations. It is divisible by the product of $\det(U_v V_e-V_e U_v)$ over the edges, where $V_e$ is $U_w$ conjugated by any lift of $R_e$ to SU(2). In particular **one** commuting edge suffices to kill the integrand.

## Why it works

**CHECKED.** Haar gives independent radii and uniform directions, with $\mathbb E r^{2k}=(2/\pi)\int_0^\pi\sin^{2k+2}\theta\,d\theta=\rho_{2k}$. Move each radial power to its own edge. For even $\ell$, $1-P_\ell(t)$ is even and divisible by $1-t^2$. Multiplying by $(r_v r_w)^\ell$ clears the denominators and gives the factor $|\operatorname{Im}U_v\times R_e\operatorname{Im}U_w|^2$, one quarter of the stated determinant. The quotient is polynomial as well. CITED the spherical harmonic addition formula gives $|P_j|\le1$ by Cauchy–Schwarz. At degree two a single normalized edge is precisely [commuting-pairs](commuting-pairs.md).

Integrate directions in vertex order. At the first remaining vertex every remaining incident edge is outgoing. In the product the term containing its largest harmonic is that harmonic times a polynomial of degree at most $2^d-2$. Its integral vanishes by orthogonality on the sphere. Indeed rotating the pole to the north, azimuthal averaging turns each lower monomial into a lower-degree polynomial in height. The uniform height law and integration by parts in Rodrigues' formula kill it. Remove the largest degree and repeat. Each vertex integral is exactly one **conditional on every later direction**. [Harmonic.lean](../work/Harmonic.lean) checks this induction given the degree rules and orthogonality.

**CHECKED counterexample.** With all degrees two and identity transports on a simple $k$-cycle, $k\ge3$, the normalized mean instead equals $1+(-1)^k 5^{1-k}$. Only the empty and full edge subsets survive, since a dangling edge averages to zero. For uniform $x$,
$$\mathbb E P_2(u\cdot x)P_2(v\cdot x)=P_2(u\cdot v)/5.$$
Indeed $\mathbb E (u\cdot x)^4=1/5$ for a unit $u$ by uniform height. Polarizing gives the mixed fourth moment $(1+2(u\cdot v)^2)/15$. Substitution and repeated convolution prove the formula. A square costs $126/125$, so independent squares accumulate an extensive error.

## Limits

The ordering removes the error in the mean. A selected spanning tree also permits [one inverse Gram determinant per edge](tree-frames.md). It does not control variance or preserve reflection positivity. The degree bound concerns holonomy variables. Spatial paths used for the rotations can have high total degree. Uniform one-site **marginal** laws alone are insufficient. Identical Haar variables at the ends of one edge with identity transport give zero.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED comparison, ARGUED use open. For a periodic four-dimensional SU(2) Wilson box with Haar links, all sides at least four and $\beta\ge0$, use the $N$ temporal lines of length $n$ as vertices, spatial neighbors as edges and fixed spatial paths at time zero as transports. The maximum degree is six, so the polynomial degree in each holonomy is at most 384. Set $K=4+6\beta$, $\delta_n=(3\pi e/4)^2 K^3(1-3/(2K))^{n-4}$. CITED library line-holonomy, part 1, gives a conditional density within $\delta_n$ of one for **one** line given all links off it. This uses the independent tilted increments described in [commuting-pairs](commuting-pairs.md). Conditional independence between lines is unnecessary.

  **CHECKED.** For $\delta_n\le1/2$ and any nonnegative integrable $f$ of the spatial links alone, with $\mathbb E$ under Wilson probability,
  $$(1-\delta_n)^N\mathbb Ef\le\mathbb E(fW)\le(1+\delta_n)^N\mathbb Ef.$$
  Replace one holonomy in the test by an independent Haar integral using its conditional density bound. The new test remains nonnegative, with that line absent. Iterate under the original law. The terminal test is $f$ by the graph identity. In particular $|\log Z^W-\log Z|\le2N\delta_n$ for the inserted partition function. For cubes $D,2D$ at equal coupling the absolute change in $16\log Z(D)-\log Z(2D)$ is at most $48D^3\delta_D$. This tends to zero for $\beta=O(\log D)$. A modified defect $\le9/1000$ suffices if $48000D^3\delta_D\le1$. With all holonomies and transports in the same U(1), every edge weight vanishes.

  **ARGUED failure test.** Try a gluing bound that uses divisibility before averaging any line. If it only tests spatial events, the displayed inequality leaves their normalized probabilities within a factor $e^{4N\delta_n}$ of the originals. The same slow invariant mode can survive. No estimate of the modified defect follows from the comparison itself.
