---
name: Eliminating a defect by freezing the test before amplification
does: Kills a first-level loss when it must repeat linearly but each fixed finite test has arbitrarily accurate limiting slope.
use_when: An auxiliary depth or list can be chosen to reduce a slope error even though the resulting additive constant explodes.
kind: bound
field: Arithmetic cohomology
status: proved
checked: CHECKED by hand here, including the order of limits, projected-kernel caution and the loss in degree three. No check of the local Tate construction.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026/build/main.tex#L28512-L28534 (§§50–51, fixed equations at L28403, finite-depth comparison at L28962–29055)
found: 2026-12-27
---

## Statement

**PROVED in §51. CHECKED abstraction.** Suppose a nonnegative defect \(d\) satisfies \(a d\le T_a-a b\) for each positive integer \(a\). For every \(\epsilon>0\) choose a single test \(F\), with finite constant \(C_F\), such that along an unbounded sequence of \(a\),
\[
 T_a\le K_{F,a}+C_F,\qquad
 \limsup K_{F,a}/a\le b+\epsilon
\]
on that sequence. Then \(d=0\). The same holds if replication costs an additional \(o_F(a)\).

## Why it works

**CHECKED.** Pick the test at fixed tolerance, divide by \(a\), and take the upper limit before shrinking the tolerance. The hard part is making the inequalities share the same fixed test. A mechanism in §50 is to present solutions in retained variables by fixed integral equations \(f(x,y)=0\). Put \(g(y)=f(0,y)\). Their projected length is the difference of two kernel lengths. For ordinary integer matrices modulo \(p^a\), a kernel has log size \(a\log p\) times rational nullity plus \(\log|\operatorname{coker}(f)[p^a]|\) by Smith form. The two corrections stay bounded for fixed matrices. The paper obtains the corresponding formula in its length category.

**PROVED.** For \(m=\ell^a\) the comparison at degree three has length at most \(a\) times its value at \(\ell\), by filtering coefficients. The missing length from \(a\log\ell\) is bounded by \(T_m-\#S_f\log m\), with \(S_f\) the fixed finite primes. At prime two choose distant arcs so the remaining pole bound iterates \(h\mapsto\epsilon(h+1)\), then choose a sufficiently long finite prefix. This gives a dyadic bound of \(\#S_f+O(\epsilon)\) in units of \(\log2\). The two-prime test lemma bounds the limiting normalized odd slope by this fixed dyadic reading. Multiplication by a fixed \(\ell^u\) loses only bounded kernel length, even if \(u\) depends on the list. Thus the exponent-one loss vanishes. **CITED** I supplies finite-coefficient length laws. §§23 and 50 of II supply comparison defects and integral descent.

## Limits

For projected solutions the difference of torsion corrections can be negative. A first-level upper bound for the slope requires proof. For example \(x=p y\) modulo \(p^a\) has projected log size \((a-1)\log p\), zero at level one. Choosing the test anew at each exponent could also permit \(C_F\) of order \(a\).

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), worth testing.** Let \(d=(\Phi_2-0.01)_+\). On \(a\) independent copies it replicates exactly as a positive total excess when \(\Phi_2>0.01\). Seek one common comparison on the copies charging a boundary term once. First check two copies and the rank of their boundary data. A sum of independent boundary costs is linear in \(a\), so that construction fails. The available two-slice bound alone has that problem. Correlating the copies requires a new lower bound retaining the original excess. Open.
