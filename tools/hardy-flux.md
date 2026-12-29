---
name: Cutoff pairing of complementary Hardy powers
does: Compute a cutoff-independent flux as the derivative of the fractional Hardy symbol.
use_when: Two homogeneous solutions have exponents adding to dimension minus operator order and one needs an exact normalization.
kind: algebraic
field: Fractional elliptic equations
status: proved
checked: CHECKED by the reader, symmetrization, sign and the logarithmic integral.
source: https://arxiv.org/pdf/2612.40283 §6, Lemmas 6.3–6.5 and Theorem 1.6, pp. 52–59
found: 2026-12-26
---

## Statement

**PROVED** Let $N\ge2$, $0<s<1$, $2s<N$, $0<a<(N-2s)/2$, $b=N-2s-a$, $U_r(x)=|x|^{-r}$. Set $K(t)=\int_{S^{N-1}}|te-\theta|^{-N-2s}\,d\theta$ for a unit vector $e$ and
\[
\Lambda(r)=2\int_1^\infty K(t)t^{2s-1}(t^r-1)(t^{N-2s-r}-1)\,dt .
\]
Take $L f=2\,\mathrm{PV}\int(f(x)-f(y))|x-y|^{-N-2s}dy-\Lambda(a)|x|^{-2s}f(x)$. For a smooth radial nonincreasing cutoff $\chi=1$ on the unit ball, zero outside radius two,
\[
\int U_b L(U_a\chi)=-\int U_a L(U_b\chi)=|S^{N-1}|\Lambda'(a)>0
\]
with Lebesgue integration over $\mathbb R^N$ using pointwise operators away from zero.

## Why it works

**PROVED** The roots are paired by inversion. The source controls truncated operators uniformly by a multiple of $\min(1,|x|^{-N-2s})$ after the homogeneous term cancels. **CHECKED** Exclude $|\log(|x|/|y|)|\le\delta$ symmetrically before exchanging variables. The remaining numerator is
$(U_b(x)U_a(y)-U_a(x)U_b(y))(\chi(x)-\chi(y))\ge0$.
For $|y|=t|x|$, $t>1$, the common radius has measure $dr/r$ because $a+b=N-2s$. The integral of $\chi(r)-\chi(tr)$ against this measure is $\log t$ by integrating $-\chi'$ first. What remains is exactly the differentiated symbol with the positive sign shown.

## Limits

Linear operator only. At a double root the derivative vanishes. Treating singular powers as globally admissible test functions can lose the flux. I did not independently establish the uniform truncation bounds.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — A dimensional balance in a scale derivative could make an analogous constant boundary term survive cancellation. First find exact complementary zero modes for the same linear operator. No such pair is supplied for the interacting Wilson model.
