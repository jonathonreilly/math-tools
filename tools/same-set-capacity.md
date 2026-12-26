---
name: Absorbing a concentrating measure on the comparison set
does: A small mass with no density bound can be absorbed into a moving Monge–Ampère barrier.
use_when: An exceptional measure may concentrate exactly where a sublevel bound is needed and the class volume can collapse.
kind: comparison
field: Pluripotential theory
status: proved
checked: CHECKED by Codex for the same-set subtraction, iteration and order of limits
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/minimal_metric.tex#L13-L35 (metric lemma) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/minimal_metric.tex#L167-L252 (normalized capacity) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/minimal_metric.tex#L637-L871 (tail transport and residual comparison)
found: 2026-12-26
---

## Statement

**PROVED step, stated with its input estimates exposed.** On a compact Kähler \(n\)-fold, \(n>0\), let \(\beta\) be a smooth representative of a Kähler class, \(V=\int\beta^n\), \(M(w)=(\beta+dd^cw)^n/V\). Let \(E\) be the upper-regularized envelope of \(\beta\)-plurisubharmonic functions \(\le0\). Define \(\mathrm{cap}(A)=\sup_{E-1\le\varphi\le E}\int_A M(\varphi)\) using \(\beta\)-psh tests. Take bounded \(\beta\)-psh \(u,v\), \(\sup v=0\), with
\[
 M(u)\le C_0\mu+m M(v),\qquad 0\le m\le r^n,\quad 0\le r\le1/2 ,
\]
where \(\mu\) is a positive finite measure. For \(v_*=rv+(1-r)E,\ A_l=\{u<v_*-l\}\) and \(0<\tau\le1-r\),
\[
 \tau^n\mathrm{cap}(A_{l+\tau})\le C_0\mu(A_l).
\]
If \(\mu(A)\le C e^{-a\mathrm{cap}(A)^{-1/n}}\) and \(\mu\{u<-l\}\to0\) uniformly in a family, with fixed \(n,a,C,C_0>0\), then \(u\ge v_*-C'\) uniformly, regardless of \(V\).

## Why it works

**PROVED.** For each test set \(v_\tau=rv+(1-r-\tau)E+\tau\varphi\) and \(B=\{u<v_\tau-l\}\). The inclusions \(A_{l+\tau}\subset B\subset A_l\) hold. Positivity of mixed products and the comparison principle (CITED) give
\[
 r^n M(v)(B)+\tau^n M(\varphi)(B)\le M(v_\tau)(B)
 \le M(u)(B)\le C_0\mu(B)+m M(v)(B).
\]
Cancel **before** enlarging either set. Take the supremum. For the uniform conclusion put \(g(l)=\mathrm{cap}(A_l)^{1/n}\). First use \(\tau=1/4\) and \(v_*\le0\) to start small. Then \(\tau g(l+\tau)\le K g(l)^2\) by exponential decay. Choose \(\tau=2Kg(l)\le1/2\), halve \(g\) and sum the steps. The final sublevel has zero capacity. The psh representatives give the inequality everywhere by local averaging.

**PROVED application.** For \(p:M\to Z\) a compact Kähler log resolution of a normal compact Kähler klt pair with effective rational \(\Delta\) and nef rational line \(K_Z+\Delta\), the paper proves zero Lelong numbers for minimal semipositive weights on the pullback. It solves for \(M(v)\) from a smoothed normalized tail, allowing \(r\to0\). First take the regularization limit at fixed class perturbation \(t\), obtaining \(\nu(u_t,x)\le C r_t\), then send \(t\) to zero against a fixed positive lower bound from weighted integrability.

## Limits

**CHECKED.** Moving the right residual to \(A_l\) before subtraction leaves an uncontrolled annular mass. A small total variation error by itself would only bound capacity down to an error floor. I checked the iteration and subtraction by hand. I did not verify the full weighted Bochner estimate giving the small tail. This metric lemma has no orbifold subadditivity hypothesis.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Worth testing on exceptional contributions to a positive trace comparison. Keep the very same submeasure on both sides before replacing events by larger ones. A single event on which compensation is smaller than the exceptional contribution kills that cancellation. Open for Wilson data. See the [trace test and adaptive exchange obstruction](../work/openai/b38/Swap-test.md).
- **ARGUED · Kähler abundance (2026-12-26).** Useful when the relevant classes tend to a nef nonbig class and divisors of fixed twist are unavailable. Does not provide sections on its own.
