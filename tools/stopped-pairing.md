---
name: Stopping the endpoint swap at bounded odds
does: Bound the purity of a positive transfer kernel from the squared changes of a bounded contrast up to its first exit.
use_when: Conditional slice laws can be compared while their cumulative odds remain moderate, but extreme histories are expensive.
kind: decay-and-gaps
field: Probability and transfer operators
status: conditional
checked: Codex derived the stopped comparison by hand and kernel-checked cleared identities and numerical thresholds. The Wilson cost bound is open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-regularity-of-stationary-integral-varifolds-September-23-2026/paper.pdf §6, first-exit packing as inspiration only. New derivation in [the transfer note](../work/openai/b23/transfer.md)
found: 2026-12-22
---

## Statement

**CHECKED · Derived here.** Take two probability laws $P,Q$ for a finite list of observations on standard Borel spaces. Under $M=(P+Q)/2$, at history length $i$ put
\[
 X_i=\frac{dP_i-dQ_i}{dP_i+dQ_i},
\]
using the two history laws with a common dominating measure. Start with $X_0=0$. For $0<t<1$, stop at the first $|X_i|\ge t$, or at the end $N$ if there is no exit. Call this time $\tau$. Put
\[
 D_t=\sum_{i=1}^N \mathbb E_M\!\left[\mathbf1_{\{\tau\ge i\}}(X_i-X_{i-1})^2\right].
\]
For affinity $a=\int\sqrt{dP\,dQ}$,
\[
 D_t=\mathbb E_M X_\tau^2,\qquad
 1-D_t/t^2\ \le\ a\ \le\sqrt{1-D_t}.
\]
The first crossing is charged in full. No assumption is needed on the future after a crossing.

Let $K$ be a nonzero nonnegative real symmetric Hilbert–Schmidt kernel on a standard Borel probability space and $Z=\int K^2$. Let $P$ have density $K(x,y)^2 K(x',y')^2/Z^2$ on four independent reference variables. Let $Q$ interchange $y,y'$. For observations generating these four variables up to null sets, $a=\operatorname{Tr}K^4/Z^2$. For $D_t<t^2$ this gives
\[
 -\tfrac12\log(1-D_t)\le-\log a\le-\log(1-D_t/t^2).
\]
Partial observations still give the upper bound on full affinity and thus a rejection test.

## Why it works

**CHECKED.** The contrast is the conditional expectation of a hidden fair sign choosing the two laws. Stopped increments are orthogonal in $L^2(M)$, giving the equality. Also $a=\mathbb E_M\sqrt{1-X_N^2}$. Jensen and $\mathbb E_M X_N^2\ge D_t$ give the upper bound. On paths with no exit, $1-\sqrt{1-X_N^2}\le X_\tau^2$. On paths that exit, even losing all affinity costs at most $1\le X_\tau^2/t^2$. The trace identity follows by multiplying the square roots and integrating the four-cycle.

At a surviving history let $x=X_{i-1}$ and $p,q$ be conditional densities of the next observation, against a common measure. Set $s=(1+x)p+(1-x)q$. The next mixture density is $s/2$ and the contrast increment is $(1-x^2)(p-q)/s$. Hence the local price is exactly
\[
 V(x;p,q)=\frac{(1-x^2)^2}{2}\int\frac{(p-q)^2}{s},\qquad 0/0=0.
\]
For $\ell=1-\int\sqrt{pq}$ this satisfies
\[
 (1-t)^2(1+t)\ell\le V\le(64/27)\ell .
\]
Indeed $\int(p-q)^2/(p+q)$ lies between $2\ell$ and $4\ell$. Bound $s/(p+q)$ between $1\pm |x|$. The lower factor $(1-u)^2(1+u)$ decreases for $0\le u\le1$ and the upper factor $2(1-u)(1+u)^2$ peaks at $u=1/3$.

## Limits

**CITED.** The source uses first exits to control marked density chains. The library's slice-affinity and prefix-hellinger entries already price conditional observations. **CHECKED.** This variant uses an ordinary mixture of paired copies, includes the crossing jump and discards every later history. One cannot drop the crossing jump or substitute a coarse final observation in the sufficient bound. The stopped cost is comparable to the original deficit, so this comparison alone supplies no decay.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** For even side $D$ use $K=T^{D/2}$, reveal both starting slices first and then the two final slices link by link. At $t=15/17$ the allowed prior odds are between $1/16$ and $16$. Weighted total cost at most $1/130$ over four rectangles suffices. Test a partial reveal first. Cost above $1/50$ in the weighted sum already rules out the target. The [control on SU(2)](../work/openai/b23/transfer.md) never exits and fails the small-cost test. The [kernel file](../work/openai/b23/Stopping.lean) checks integer identities and constants only.
- **ARGUED · Mixing of reversible chains (2026-12-22).** For a positive time kernel, expose conserved labels first. A cost bounded away from zero at that stage rules out purity tending to one even if all unresolved coordinates are inaccessible.
