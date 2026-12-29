---
name: One tangent space along a polynomially parametrized fibre
does: Use a sharp rank bound at one generic point to constrain the span of all derivative images along the entire fibre family.
use_when: Use when the output is fixed along some parameters and the derivatives into transverse directions are polynomial in those parameters.
kind: rigidity
field: Formal geometry and noncommutative algebra
status: proved
checked: Codex checked the specialization argument, quotient dimension and a positive-characteristic counterexample.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kuroshs-Division-Ring-Problem-September-23-2026/paper.pdf §8, stable differential rank, common tangent space and compatible relations
found: 2026-12-28
---

## Statement

**PROVED** for the upper triangular fibre in §8. **CHECKED** in the following form. Over a characteristic-zero field \(K\), take \(J(U)\) a polynomial \(d\times n\) matrix in parameters \(U\). At the generic \(U\) suppose a formal map \(F(H)\) in \(n\) variables over \(K(U)\) has \(F(0)=0,\ dF(0)=J(U)\) of rank \(R\). All \((R+1)\)-minors of \(dF(H)\) vanish identically. Require a formal family \(H(S)\), \(H(0)=0\), with
\[
 F(H(S))=0,\qquad dF(H(S))=J(U+S)
\]
where \(dF\) is the **ambient** Jacobian. Then the joint span over \(K\) of all coefficient columns of \(J\) has dimension exactly \(R\). Thus one fixed \(R\)-space contains all specialized columns, including at rank drops.

## Why it works

Choose a unit \(R\)-minor. Replace those input coordinates by their output coordinates \(y\), retaining the remaining inputs \(z\). In these coordinates the map is \((y,G(y,z))\). The larger minors force \(\partial_zG=0\), so \(G=G(y)\). All fibre derivatives now land on the graph of \(dG(0)\). A covector killing that graph kills \(J(U+S)\) as a polynomial identity. Substitute \(S=V-U\) in the **polynomial** and extract coefficients. Extension of scalars preserves their rank, which is also at least the generic rank.

**PROVED — application.** For \(M\) independent blocks with \(a\) selected coordinates each, let loop columns have rank \(a-g\) per block. Assume the ambient rank bound \(Ma-g\), and two-block columns projecting onto either \(g\)-dimensional loop quotient for a fixed generic forward arrow. A star gives \(M(a-g)+(M-1)g\) columns independent by projection to the leaves. Strictly upper arrows fix all roots. The trace Jacobian is polynomial there because a closed path with one differentiated step can use only boundedly many strictly upper steps. Conversion to root derivatives uses a fixed Vandermonde matrix. Consequently the loops and **all** pairs have a common \(g\)-dimensional annihilator. Its projection to each quotient dual is injective by pair surjectivity and hence bijective. On a pair the annihilator is precisely its restriction by dimension.

The source gets the rank bound by replicating active dimensions, bounding the rank deficit with a fixed number of hubs, and choosing a late occurrence of the tail minimum of that integer deficit. No stabilization of the whole sequence is needed.

## Limits

**CHECKED.** In characteristic \(p\), \((x,z)\mapsto(x,xz^p)\) has rank one yet its derivative images along \(x=0\) span two dimensions. A collection of pointwise rank bounds without the formal ambient minors also fails in characteristic zero, as \((x,xz)\) shows along \(x=0\). I did not independently verify every spectral specialization behind the rank bound.

## Tried on

- **Yang–Mills (2026-12-28), no direct use seen.** A gauge orbit fixes an invariant observable, but infinitesimal rank controls no smallest positive singular value. Rescaling a transverse column to zero with the cutoff defeats a quantitative reading.
