---
name: Exact eigenfunction repair through the first jet
does: Cancel a weighted elliptic residual locally by changing the principal tensor and density together.
use_when: The candidate has zeros and an exponentially uneven amplitude but its value and gradient never vanish together.
kind: construction
field: Spectral geometry
status: proved
checked: Codex checked the product rule, all derivative exponents and the five-dimensional small-ball arithmetic. Packet covariance was not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Power-law-violations-of-Yaus-nodal-upper-bound-September-23-2026/paper.pdf §5, quantitative nonvanishing and exact coefficient correction and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Smooth-counterexamples-to-Yaus-nodal-upper-bound-in-dimensions-three-and-four-September-23-2026/paper.pdf §§4 and 9, scalar and weighted correction
found: 2026-12-22
---

## Statement

**PROVED.** On a fixed closed smooth base with smooth positive density $\mu$ and background inverse metric $I$, take a smooth positive symmetric contravariant tensor $A$, a smooth positive scalar $\rho$, and a smooth real function $u$. Write $k\ge1$, $\mathfrak r=\operatorname{div}_\mu(A\,du)+k^2\rho u$. If $\mathcal D=u^2+I(du,du)>0$ everywhere, set
\[
 F=-\mathfrak r/\mathcal D,\quad
 \delta A=FuI,\qquad
 \delta\rho=k^{-2}\{Fu-\operatorname{div}_\mu(FI\,du)\}.
\]
The residual becomes zero exactly, and both changes vanish on every open set of zero residual. Small enough uniform changes preserve positivity for a fixed input pair.

For a fixed finite smooth atlas, integer $R\ge0$ and positive weight $W$, suppose
\[
 |u|+|du|\ge k^{-500}W,\quad
 |D^j u|\le C_j k^{2j+41}W\ (0\le j\le R+2),\quad
 |D^j\mathfrak r|\le C_j k^{-M}W\ (0\le j\le R+1).
\]
Then $\|(\delta A,\delta\rho)\|_{C^R}\le C_R k^{-M+2129+1088R}$. The source uses a four-dimensional base.

## Why it works

**CHECKED.** Expanding the extra divergence gives $F|du|^2+u\operatorname{div}_\mu(FI\,du)$. The density term cancels the derivative of $F$ and adds $Fu^2$. For derivatives, $\mathcal D\ge k^{-1000}W^2/2$ and $|D^j\mathcal D|\lesssim k^{2j+86}W^2$. The reciprocal rule at order $j$ costs at most $k^{1000+1088j}W^{-2}$ since there are at most $j$ differentiated factors. Multiplying by the residual and one derivative of $u$, taking one divergence and paying $k^{-2}$ costs $1000+43+1088(R+1)-2=2129+1088R$. Never differentiate the weight estimates.

**PROVED.** To get the lower bound, the paper uses five real Gaussian jet coordinates in four dimensions. A small-ball probability $O(k^{260-5D})$ times $O(k^{4D+192})$ grid points tends to zero for $D=500$. A derivative bound extends the result off the grid. The small-ball bound is unconditional, with a deterministic wave controlling the complementary region.

## Limits

**ARGUED.** A common zero is singular for the formula. An ordinary metric does not generally let density and conductivity vary independently. Use [conformal repair](conformal-eigenpair.md) where applicable. An exact eigenpair at each frequency still needs spectral persistence to give a single limiting operator.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed as a direct repair.** Changing a Wilson action to make a proposed eigenvector exact changes the target measure. Test whether the two changes are precisely a gauge-compatible change of variables with its Jacobian. Otherwise a separate uniform comparison on both tori is necessary.
