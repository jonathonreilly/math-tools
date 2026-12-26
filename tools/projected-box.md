---
name: Interpolation on a projected box by the nearest nonzero translate
does: Obtain full evaluation rank with separate degree budgets after projecting four lattice coordinates to three.
use_when: The kernel misses every rational hyperplane and the product of the available degrees is large.
kind: construction
field: Diophantine approximation
status: proved
checked: CHECKED by Codex including a dimension-general version and the conditioning obstruction. No analytic estimates enter this lemma.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-exclusion-of-Landau-Siegel-zeros-October-1-2026/paper.pdf (§3 projected-box interpolation and rectangular corollary) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-exclusion-of-Landau-Siegel-zeros-October-1-2026/build/paper.tex#L246-L444
found: 2026-12-26
---

## Statement

**PROVED** Suppose \(A:\mathbb C^4\to\mathbb C^3\) is onto and a generator of its kernel has four rationally independent coordinates. For \(N\ge1\) integral and integers \(t_j\ge3(N-1)\) with
\[
 \prod_{j=1}^3(t_j-3(N-1)+1)>(4N-3)^4 ,
\]
polynomials of separate degrees at most \(t_j\) realize arbitrary functions on \(A\{0,\ldots,N-1\}^4\). In particular one can take the floors of \(32N^{4/3}(H^{2/3},H^{-1/3},H^{-1/3})\) for \(1\le H\le N\).

## Why it works

Assume a nonzero linear relation on evaluations, with support \(S\) and hull \(P\). Reserve \(3(N-1)\) degrees per variable. By dimension choose a nonzero polynomial \(R\) in the remaining budget vanishing on \(A(4P\cap\mathbb Z^4)\). The composition \(R A\) cannot vanish on the entire lattice. Choose an integer \(m\) with \(R(Am)\ne0\) closest to \(4P\), nearest point \(y\). The normal \(h=m-y\) exposes a face containing \(y/4\).

Express \(y/4\) by at most four vertices of that face. Some vertex \(u\) has coefficient at least \(1/4\), so \(y-u\in3P\). For \(n\in S\) off the face, \(y+n-u\in4P\). Moving it slightly toward \(y\) strictly reduces distance to \(m+n-u\) since \(h\cdot(u-n)>0\). Minimality makes \(R(A(m+n-u))=0\). On the face, a rational affine hyperplane through its integer vertices maps bijectively under \(A\). Pull back three free coordinates and use three ordinary degree-\((N-1)\) Lagrange selectors at \(u\). Their product times the translated \(R\) isolates one nonzero term, a contradiction.

## Limits

**CHECKED** The same argument for \(d\to d-1,\ d\ge2\) reserves \((d-1)(N-1)\) in each variable and needs the remaining dimension greater than \((d(N-1)+1)^d\). The supporting face has dimension at most \(d-1\) even when the entire hull lies in it, giving the required coefficient \(1/d\). This gives full rank on the given box, distinct from the library's selected crowded plane. No condition number follows. Taking the kernel close to the first coordinate axis makes two projected columns nearly coincide for \(N\ge2\).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no uniform recovery from this rank argument. If proposed for a truncated loop basis, first put two evaluation columns close together as above. A degree count alone does not bound the reconstruction norm.
