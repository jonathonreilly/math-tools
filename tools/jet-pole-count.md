---
name: Counting distinct unmatched poles from the first nonzero Taylor coefficient
does: Turn high-order contact and a small zero-free disk into a lower bound for the number of distinct surviving zeros or poles of a ratio.
use_when: An analytic quotient agrees with one to high order, the first coefficient is known and a proposed continuation requires sparse poles.
kind: bound
field: Complex analysis and statistical mechanics
status: claimed
checked: Codex derived the coefficient bound, the zero-free disk by finite deletion and the Wilson counts by hand. Neither the count nor its Wilson consequences are results claimed by IV.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L23508-L23649 (Synthetic IV, §48, holomorphic weights on logarithmic derivatives. The count and lattice applications are derived here, using the LIBRARY winding-minors coefficient)
found: 2026-12-27
---

## Statement

**CHECKED · derived here.** Let finitely many \(F_j\) be holomorphic near \(|\lambda|\le2R\), \(F_j(0)=1\), and \(\log|F_j|\le A_j\) there. Let \(f=\sum c_j\log F_j=C_m\lambda^m+O(\lambda^{m+1})\) at zero with real \(c_j\), \(m\ge1,\ C_m\ne0\). Put \(A=\sum|c_j|A_j\). Form the set
\[
 P_R=\{a:|a|<R,\ \sum_j c_j\operatorname{ord}_a F_j\ne0\}.
\]
These are the distinct poles of \(f'\), counted once each. Then
\[
 \sum_{a\in P_R}\log(R/|a|)\ \ge\
 \log\frac{2m|C_m|R^m}{43(m+1)A}.
 \tag{1}
\]
If \(0<r_0<R\) and none lies in \(|\lambda|<r_0\), then
\[
 |P_R|\ \ge\
 \frac{\big[\log(2m|C_m|R^m/(43(m+1)A))\big]_+}{\log(R/r_0)} .
 \tag{2}
\]
Integer coefficients \(c_j\) give the distinct zeros and poles of \(\prod_j F_j^{c_j}\) **after cancellation**. Neither a real interval with a large change in value nor a sign condition on residues is needed.

## Why it works

**CHECKED.** On the unit disk put \(H=(d/dz)f(Rz)\), using logarithmic derivatives. Multiply by
\(W=\prod_{a\in P_R}(z-a/R)/(1-\bar a z/R)\).
One factor per distinct point suffices. Then \(WH\) is holomorphic. Its area norm in \(dA(z)/\pi\) is at most \(43A\). For completeness, for each \(F_j(Rz)\) divide out all zeros up to a zero-free circle of radius \(s\in[3/2,8/5]\) by the radius-\(s\) Blaschke factors. Jensen at two counts at most \(5A_j\) of them. The holomorphic logarithm left over has real part bounded above by \(A_j\) and real part at zero at least zero. Its derivative on the unit disk is bounded by \(2s A_j/(s-1)^2\le12A_j\) by the positive-real-part coefficient estimate on the radius-\(s\) disk and summation. Every removed log derivative has area norm at most five, three for the simple pole by integration within and outside distance one, two for its reflection. The resulting \(37A\) already suffices. We use \(43A\) for compatibility with [partial removal](matched-fisher-zeros-openai-1225-b.md).

Extract the coefficient of order \(m-1\) of \(WH\) by angular averaging and integrate in radius. Its absolute value is at most \(43(m+1)A/2\). It is also exactly \(m|C_m|R^m\prod_{a\in P_R}(|a|/R)\) in modulus, where the product is of the factors \((|a|/R)\). Taking logs gives (1). Bounding each summand by \(\log(R/r_0)\) gives (2).

**CHECKED · a uniform inner radius for local integrals.** Suppose \(F(\lambda)=\mathbb E\prod_{p\in S}\exp(\lambda X_p)\) with finite \(S\), \(|X_p|\le1\) and a dependency graph of maximum degree 20, meaning collections on disjoint sets without connecting edges are independent. Then \(r_0=1/4000\) works for \(F\). Write \(Z(B)\) for the expectation on \(B\subset S\), and \(u=e^{|\lambda|}-1\le1/2000\). Expand by choosing the nonconstant factors \(e^{\lambda X_p}-1\). The connected component of a chosen vertex \(v\) gives exactly
\[
 Z(B)=Z(B\setminus\{v\})+
 \sum_{\substack{v\in C\subset B\\C\text{ connected}}}
 \mathbb E\prod_{p\in C}(e^{\lambda X_p}-1)\ Z(B\setminus N[C]),
\]
where \(N[C]\) includes \(C\) and its neighbors. Induct from \(Z(\varnothing)=1\) that each deletion ratio \(Z(B)/Z(B\setminus\{v\})\) differs from one by at most \(1/21\). A connected \(k\)-set containing \(v\) is visited by a tree walk from \(v\) of \(2(k-1)\) steps, giving at most \(400^{k-1}\) choices. Telescoping smaller deletion ratios costs at most \((21/20)^{21k}<3^k\). The sum of absolute errors is at most \(3u/(1-1200u)\le3/800<1/21\). This proves nonvanishing. Deterministic factors and factors with coefficient one half are allowed.

**CHECKED · cost if some poles are retained.** Suppose a holomorphic weight \(W\) bounded by one in the unit disk vanishes at \(a/R\) for all but \(k\) members of \(P_R\). Use a query \(0<t<1\) as in the weighted correction and \(b=\min_{[0,t]}|W|>0\). Divide out the Blaschke factors of the removed points. The quotient stays bounded by one by applying the maximum principle on circles tending to the boundary. Thus
\[
 b\le |W(0)|\le\prod_{\rm removed}(|a|/R)
 \le \frac{43(m+1)A}{2m|C_m|R^m}(R/r_0)^k .
\]
Here (1) bounds the product over all poles, and each retained factor is at least \(r_0/R\). The error allowance in (1) of [matched-fisher-zeros](matched-fisher-zeros-openai-1225-b.md) must therefore satisfy
\[
 E=\frac{43A t^m}{b(1-t)}
 \ \ge\ \frac{2m}{m+1}\frac{|C_m|(Rt)^m}{1-t}(r_0/R)^k .
 \tag{3}
\]
This applies even when the retained poles have adjustable weights or the selection depends on the boundary data. It concerns the displayed bound. It gives no lower bound on the actual residual.

**CHECKED · charts.** For a holomorphic change \(\lambda=p(z)=a z^q+O(z^{q+1})\), \(a\ne0,\ q\ge1\), regular near \(|z|\le2\), suppose the original functions are holomorphic and bounded there after composition, with no original unmatched pole below \(r_0\). Let \(M=\sup_{|z|\le2}|p(z)|\). Use \(R=1\) for the new disk and new order and coefficient \(qm,\ C_m a^m\). By Schwarz applied to \(p(2z)/M\) at order \(q\), a valid inner radius is \(\min(1,2(r_0/M)^{1/q})\). Count distinct preimages. Use the growth allowance of the composed factors. For \(p(z)=\beta(z/t)^q\), the query factor in (3) is still \(|C_m|\beta^m\). A pure power reparametrization does not remove the obstruction.

## Limits

**CITED** the motivating step in Synthetic IV weights a logarithmic derivative before estimating a contour. Its arithmetic input consists of global pole and Euler estimates from earlier sections, absent here. The estimate above instead uses the first coefficient and an area bound. Compare LIBRARY surviving-zeros, where two incompatible intervals force a count on a different disk. This argument only counts in disks centered at the Taylor origin. It gives no location within an annulus, phase information, lower bound on absolute residues or obstruction to a chain of small disks along a real segment. Without an inner radius a single close pole could be costly in (1).

## Tried on

- **CHECKED · Yang–Mills, four-dimensional SU(2) Wilson partition ratio (2026-12-27).** With normalized Haar and centered plaquette weights, two plaquettes interact under the reference law only when they share a link. Each of four links is in at most five other plaquettes. Thus \(r_0=1/4000\) works independently of volume, also for fixed slab pins. For \(D\ge5\), \(f=16\log Z_D-\log Z_{2D}\) has \(m=4D,\ C_m=192D^3/4^m\) by the [minor calculation](matched-fisher-zeros-openai-1225-b.md). On radius \(2R\) take \(A=384RD^4\). Consequently for every \(R>4\) the quotient \(Z_D^{16}/Z_{2D}\) has at least
  \[
  \frac{\left[4D\log(R/4)-\log\!\left(43(4D+1)RD/(4D)\right)\right]_+}
       {\log(4000R)}
  \]
  distinct unmatched zeros or poles inside that radius. For fixed \(R>4\) this grows at least linearly in \(D\). For \(R=\beta(D)\to\infty\) the bound is \((4-o(1))D\). Thus an exact polynomial clearing the logarithmic derivative on such a disk needs at least this degree. This rules out a sublinear global pole budget, even if all multiplicities are available for perfect matching. More strongly, take \(\beta\to\infty,\ \beta<R\le c\beta\) for fixed \(c>1\), and \(t=\beta/R\). To get even \(E<1\) in (3), the signed correction must **retain** at least \((4-o(1))D\) distinct poles. Indeed \(k\log(4000R)>4D\log(\beta/4)+\log(192D^3)\). Clearing most poles only to evaluate a fixed number of residues cannot close this estimate. It says nothing adverse about the size of the physical defect.

- **CHECKED · pinned version.** In [the slab calculation](pinned-pole-budget.md) take \(m=4h,\ C_m=S/4^m,\ A=48RVh\). For any integer \(k\ge0\), (1) and the two-link test give
  \[
   \Pr(|P_R|\le k)\le\frac4\pi e^{24\beta}
    \left(\frac{43(m+1)A}{2m}(4/R)^m (4000R)^k\right)^{1/2}.
  \]
  At fixed \(R>4\) and \(\beta+\log V=o(h)\), every \(k\le(1-\epsilon)4h\log(R/4)/\log(4000R)\), fixed \(0<\epsilon<1\), has exponentially small lower-tail probability. For \(\beta<R\le c\beta,\ \beta\to\infty,\ \beta=o(h)\), (3) implies that any rule retaining at most \((1-\epsilon)4h\) poles has \(\Pr(E<1)\to0\). Indeed this event forces \(|S|\le(4/\beta)^{4h}(4000c\beta)^{(1-\epsilon)4h}\), whose square root overwhelms the \(e^{24\beta}\) cost in the small-ball bound. In both applications the small-disk argument works also for U(1), so it cannot supply the nonabelian gap estimate.

- **ARGUED · Ising Fisher-zero accumulation, untested.** Compare two periodic lengths. First compute the wrapping coefficient and a uniform inner radius. The count alone cannot place zeros at criticality.
