---
name: From log-concave mass growth to discrete cut conductance
does: Bound the weight crossing every grid cut from a comparable continuous density, including for disconnected cuts.
use_when: Rounding or binning spoils exact log concavity but leaves comparable weights on each cell.
kind: decay-and-gaps
field: Sampling and convex geometry
status: proved
checked: CHECKED by Codex for the thin-neighborhood refinement and the population correction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Uniform-Sampling-of-Contingency-Tables-with-Arbitrary-Margins-September-24-2026/main.pdf §5, scaled coordinates, finite-box interpolation and bin conductance | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Cell-Bounded-Contingency-Tables-September-24-2026/main.pdf §6, population correction and bin conductance
found: 2026-12-22
---

## Statement

PROVED · Both papers use positive continuous log-concave densities on a cube with dyadic weights on unit bins. In their respective notation, with dimension allowance $d$, the arbitrary-margin sampler gives conductance at least $1/(10^5d^2K_0)$ for side $K_0$, and the bounded-cell sampler at least $1/(10^4d^2B)$ for side $B$.

CHECKED · A stronger abstract cut estimate follows by taking a small-thickness limit. Tile $[0,B]^e$ for integers $B\ge2,\ e\ge1$ by closed unit bins $Q_v$ of positive weight $W_v$, ignoring common boundaries for volume. Suppose $\mu=\rho\,dx$ has positive continuous log-concave density on the cube and for constants $c,b>0$
$$
 \mu(Q_v)\ge cW_v,\qquad
 \sup_{Q_v\cap Q_w}\rho\le b\min(W_v,W_w)
$$
for every common facet of neighbors $v,w$. For every nontrivial cut $S,S^c$ of the bins, writing $W(S)=\sum_{v\in S}W_v$,
$$
 \sum_{v\in S,w\notin S,\ v\sim w}\min(W_v,W_w)
 \ge \frac{c\log2}{2bB}\min(W(S),W(S^c)).
$$
Multiply this ratio by the per-direction proposal probability for Metropolis conductance. The papers' bin comparisons allow $c=1/4,\ b=2$, hence a cut ratio at least $(\log2)/(16B)$ before the proposal. Here $B$ always denotes the actual side.

## Why it works

PROVED · Choose the union $U$ of open bins on the smaller **continuous** side and $D=(0,B)^e$. For $0<t<1$, $M=(1-t)U+tD$ contains $U$. Prékopa–Leindler on finite box unions (proved in the arbitrary-margin paper) gives
$\mu(M\setminus U)\ge(2^t-1)\mu(U)$. A segment from $U$ to a gained point has sup length below $r=tB$ and crosses a cut facet. Even at a multiple crossing, change the incident bin indices successively. Some consecutive pair changes label at a facet through that point.

CHECKED · The $r$-neighborhood of each closed cut facet has volume at most $2r(1+2r)^{e-1}$. Its density supremum is at most the facet supremum plus $o(1)$ by continuity. Sum over finitely many facets, divide by $t$ and take $t\downarrow0$ at fixed grid. The upper cost per facet is $2B$ times its supremum. The lower gain is $(\log 2)\mu(U)\ge c(\log 2)\min(W(S),W(S^c))$. Bounding each neighborhood's volume by one at a fixed radius would lose this cancellation.

PROVED · For unequal integer populations $I_v$ within bins, draw $v$ proportional to $W_v$ and then uniform $z\in I_v$. If the target unnormalized value is $h(z)$ and the total number of integer points is $M_0$, the correction $(B^e|I_v|/M_0)h(z)/W_v$ has expectation $B^e\sum_z h(z)/(M_0\sum_v W_v)$. The bounded-cell paper controls it between $1/8$ and $4$.

## Limits

CHECKED · Uniform weights and a middle cut of an even-sided cube give ratio $2/B$, so side dependence remains. Single-axis proposals still cost a dimension factor. The limit argument is my refinement. I did not optimize the constants or audit the end-to-end sampling runtime.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. A global log-concave comparison with uniform constants and a comparison between a sampler and physical time would both be needed. Test the sign of the Wilson Hessian at opposite central plaquette values.
- Isoperimetry of discretized log-concave measures, ARGUED · A route to bounds for rounded weights when the thickness comparison remains uniform in dimension. It uses cube diameter and does not settle the KLS conjecture.
