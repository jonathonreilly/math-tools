---
name: Frobenius diagonal rank loss on cyclic products
does: A one-point order bound on the base limits jet separation on all diagonal cyclic quotients independently of cover order.
use_when: Ordinary jets appear plentiful on products but all character twists coalesce on the diagonal.
kind: bound
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for common twist, determinant class and incompatible orders
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Pluricanonical-Iitaka-Fibrations-October-3-2026/build/sections/diagonal.tex#L15-L47 (diagonal jet bound) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Pluricanonical-Iitaka-Fibrations-October-3-2026/build/sections/diagonal.tex#L206-L516 (rank comparison) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-effective-log-Iitaka-fibrations-for-fourfolds-September-26-2026/build/sections/frobenius.tex#L15-L61 (fourfold case) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-effective-log-Iitaka-fibrations-for-fourfolds-September-26-2026/build/sections/frobenius.tex#L565-L675 (determinant)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(V\) be a normal complex projective \(n\)-fold, \(n\ge2\), with canonical singularities, \(K_V\sim_{\mathbb Q}0\), index \(r=\min\{a>0:aK_V\sim0\}\), canonical cyclic cover \(Y\). For ample rational Cartier \(L\), suppose \(1\le L^n\le2\) and at a very general point every nonzero section of divisible \(kL\) has order \(\le k C_1\), \(C_1>0\) rational. Choose rational \(b_0>0\) with \(3(2b_0)^n<1/4,\ b_0(C_1+1)<3/4\). On \(Y^t/\mu_{r,\mathrm{diag}}\), \(t\ge2\), pull back \(\sum_i\mathrm{pr}_i^*L\) from \(V^t\) to \(P_t\). At a very general point \(z\),
\[
 \inf_{C\ni z}\frac{P_t\cdot C}{\operatorname{mult}_z C}
   =\varepsilon(P_t;z)\le(n+1)t^2/b_0 .
\]
The infimum uses integral curves.

## Why it works

**PROVED.** Set \(b=b_0/t,\ q=2tr\). Failure gives ordinary jets through \((n+1)tk_0\) for one \(k_0 bP_t\) by blowing up and Serre vanishing. Spread out this **finite** spanning set, a flag on a resolution \(W\), and a strongly movable curve test on a point blowup separating \(bL+(q+1)K_W\) from exceptional coefficient \(d_0=b(C_1+1)\) (CITED movable duality). Specialize at large \(p\nmid r\). Multiply \(\lfloor p/k_0\rfloor\) jet sections to span the local quotient by all parameter \(p\)-th powers. Its top degree is \(nt(p-1)\). Put \(B=\lfloor p/k_0\rfloor k_0 bL,\ \mathcal E=F_*\mathcal O_W(B)\) for relative Frobenius.

Each tensor has canonical exponents \(m_i<pr\) summing to zero modulo \(r\). Choose \(a_i\in[r,2r-1]\) with \(pa_i\equiv m_i\bmod r\), then increase the first until \(\sum a_i=q\). The difference is a nonnegative multiple of \(r\). A canonical trivialization raised to the required powers makes the remaining frame factors \(p\)-th powers, constant on the thick point. These columns span rank \(R=p^{nt}\) generically in \(\mathcal E^{\boxtimes t}\), and **all have the same twist on the diagonal**.

There their space filters into sections of \(\mathcal O(tB+pqK_W)\otimes A_j((\Omega_W^1)^{\oplus(t-1)})\) with \(A\) the symmetric algebra modulo \(p\)-th powers. Truncated slopes and the fixed flag bound the section count per rank by \(p^n((2b_0)^nH^n+O(p^{-1}))\), \(H^n\le3\). Summed rank \(p^{n(t-1)}\) yields at most \(R/4\) independent columns. A nonzero maximal minor has order at least \(3R/4\) at a diagonal point.

## Limits

**CHECKED.** Complementing each truncated exponent shows its mean is \((p-1)/2\). Thus the determinant class per row in slot \(i\) is \(B/p+((p-1)/(2p)+\bar a_i)K_W\), where \(\bar a_i\) averages the chosen columns. The curve test bounds each slot order by \(<Rd_0\). Bases adapted to order have independent initial forms in each degree, and their products remain independent in separate variables. Even a sum has order \(<Rt d_0<3R/4\). The prime may depend on the entire fixed cover and \(t\). I did not verify all spreading, generic semipositivity or flag choices independently.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** A rank drop on coincident replicas would need a quantitative estimate near the diagonal in the Wilson measure. Exact coincidence already has Haar measure zero on a single independent link. Failed as a direct bound.
- **PROVED · Uniform canonical index (2026-12-26).** The bound grows only quadratically in the number of slots. This enables the degree-one omission argument despite unbounded cover degree.
