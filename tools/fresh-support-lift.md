---
name: Filling a quotient and doubling precision with fresh commuting tests
does: Turn lists of approximate inverse pairs into many exact solutions while losing only bounded length and a summable error.
use_when: A left identity is available up to a fixed denominator and new tests commute with older images.
kind: local-to-global
field: Arithmetic geometry
status: proved
checked: Codex checked the quotient recursion and divisibility versus radius argument. Existence of uniformly supported approximants and entropy bounds is not verified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L14677-L14786 (Synthetic IV, §28.1, filling reductions and exact pairs, with §26.3 and §31)
found: 2026-12-27
---

## Statement

**PROVED** in IV. **CHECKED** the following algebraic form. Fix \(p\) prime, \(d,k\ge1\), \(K\ge0\). Use additive length \(\ell\) on finite-length modules. In \(H_0=\Lambda^d/p^j\Lambda^d\) assume \(\ell(H_0)=dj\log p\) and \(\ell(H_0/p^KH_0)\le dK\log p\). At each round use \(k\) endomorphisms \(f_i\) and left multipliers \(L_i\) satisfying \(\sum L_i f_i=p^K I\). All must preserve the sum of earlier images. Quotient by the sum of all images seen so far. After \(r\) rounds the remaining length is at most
\[
 dK\log p + dj\log p\,e^{-r/k}.
\]

For precision lifting take integral lattices \(J,U\) with real gauges, \(J\) having no nonzero point of norm below one. Let \(\nu:J_p\to U_p\) be integral and invertible after inverting \(p\), with \(p^a\nu^{-1}\) integral. Assume reductions of lattices agree with the charts at every precision and the charts are torsion-free and separated. For a fixed pair \(x\in J,y\in U\) with \(\nu x-y\in p^m U_p,\ m\ge\max(a,K,1)\), suppose integral maps \(B_i:U\to J\) and commuting actions \(\nu f_i^J=f_i\nu\) give
\[
 (\nu B_i-f_i)y\in p^{3m}U_p,\qquad
 \|f_i^J x-B_i y\|<p^{m-a},\qquad \sum_i L_i f_i=p^K I.
\]
Then the same pair has precision \(3m-K\ge2m\). If the hypotheses recur at doubled precisions the pair is exact.

## Why it works

**CHECKED.** In a current quotient \(H\) the length of \(p^KH\) is at least \(\ell(H)-dK\log p\), and at most \(\sum_i\ell(f_iH)\). One image removes at least \(1/k\) of the positive excess. Iteration gives the first bound. At precision \(m\), \(z_i=f_i^J x-B_i y\) has \(\nu z_i\in p^m U_p\), hence \(z_i\in p^{m-a}J\). The real radius forces \(z_i=0\). Consequently all \(f_i(\nu x-y)\) vanish modulo \(p^{3m}\). Sum after left multiplication and cancel \(p^K\).

## Limits

**PROVED** the paper uses \(O(\log n)\) disjoint trials to fill \(j=\lfloor sn/\log p\rfloor\) digits and precision \(n,2n,\ldots\), with \(0<s<\min(1,\log p)/2\). The price of imposing each stage is summable since the error is \(\exp(-(\log n)^3)\). **CITED** the integral presentations come from III and the capacity and completeness facts from II. Reusing a test without preservation of old images breaks the quotient identity. Letting \(K\) grow like the precision removes the gain. See [entropy discrepancy](entropy-discrepancy.md) for the next step.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), untested.** Try commuting probes supported on disjoint parts of a seam. First test whether the weighted sum of probe compositions dominates the identity on the quotient by earlier images, uniformly in cutoff. A shared invariant kernel refutes that step. Continuous gauge variables provide no direct divisibility-to-equality argument.
- **ARGUED · Integral period comparisons, open.** Look for bounded denominators on all auxiliary supports before trying simultaneous descent.
