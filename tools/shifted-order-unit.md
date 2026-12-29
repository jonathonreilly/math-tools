---
name: Order units in a shifted homogeneous localization
does: Turns strict character positivity in any degree into interior cone membership after multiplication by all sufficiently high powers of a fixed element.
use_when: The degree of a target misses the multiples of the denominator degree and homogeneous positivity is multiplicatively stable.
kind: algebraic
field: Real algebraic geometry
status: proved
checked: CHECKED by the reader, the ratio identity, a direct extreme-state argument and the clearing of torsion.
source: https://arxiv.org/pdf/2612.40499 pp. 7–11, Def. 3.4 and Thms. 3.3, 3.6
found: 2026-12-26
---

## Statement

**PROVED** Let \(R=\bigoplus_{k\ge0}R_k\) be a commutative graded real algebra with \(1\in R_0\). Cones \(P_k\subset R_k\) are closed under addition and nonnegative scaling, \(P_kP_l\subset P_{k+l}\). Write \(u\in P_k^\circ\) if \(u\in P_k\) and for every \(v\in R_k\) some \(\lambda>0\) gives \(\lambda u-v\in P_k\). Require \(1\in P_0^\circ\), every \(P_k^\circ\ne\varnothing\) and \(P_k^\circ P_l^\circ\subset P_{k+l}^\circ\). Fix \(0\ne r\in P_e^\circ,\ e\ge1\).

A character is a unital graded real algebra map to \(\mathbb R[T]\), nonnegative on each cone in the sense \(\Phi(v)=[v]_\Phi T^k\) with \([v]_\Phi\ge0\) for \(v\in P_k\), normalized by \([r]_\Phi=1\). Require that every such character restricted in domain to degrees divisible by \(e\) extends to the whole algebra. For \(d\ge0,\ p\in R_d\), if \([p]_\Phi>0\) for all full characters, then \(r^mp\in P_{me+d}^\circ\) for every sufficiently large \(m\).

## Why it works

**PROVED** Invert \(r\). Form the ring \(A\) of fractions with denominator \(r^m\) and numerator in degree \(me\), and the module \(G\) with numerators in degree \(me+d\). The corresponding positive numerator cones \(S,M\) have order units \(1,u\) for any \(u\in P_d^\circ\), by domination by \(r^m,r^mu\). For a linear state \(\varphi\ge0\) on \(M\) with \(\varphi(u)=1\) and \(\varphi(fg)=\chi(f)\varphi(g)\) for \(f\in A,g\in G\), \(\chi(f)=\varphi(fu)\), lift the character \(v\mapsto\chi(v/r^m)T^{me}\) on degree \(me\). Since \(u^e\ge\delta r^d\) in cone order for some \(\delta>0\), \([u]_\Phi>0\). Now
\[
 (u^e/r^d)p=(u^{e-1}p/r^d)u
 \quad\Longrightarrow\quad \varphi(p)=[p]_\Phi/[u]_\Phi>0 .
\]
**CITED** Module separation, Thm. 3.3, gives \(p\in M^\circ\).

**CHECKED** Alternatively, if \(p\) misses the interior, algebraic separation from that convex interior gives a nonzero functional nonnegative on \(M\) with value \(\le0\) on \(p\). Normalize at \(u\), possible by domination. States form a compact convex set in the product topology by coordinate bounds and closed constraints. Choose an extreme point minimizing evaluation at \(p\) by the extreme point theorem on the minimizing face. For \(f\in A\) split the state using the positive functionals \(g\mapsto\varphi((c\pm f)g)\) for \(c\) large, since \(c\pm f\in S\). Their sum is \(2c\varphi\), so each is proportional to \(\varphi\) by extremality. Evaluation at \(u\) gives precisely the required factorization. Finally write \(p-\epsilon u=q/r^n\) with \(q\in P_{ne+d}\). Some \(r^\ell\) kills \(r^n(p-\epsilon u)-q\), giving the claim for \(m\ge n+\ell\).

## Limits

**CHECKED** Assuming an extension only for characters arising from known evaluations can miss a separating state. The argument gives no exponent bound. Localization can kill torsion, hence the extra power in the last step.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — Treat a fixed block comparison as an element of a graded cone preserved by gluing. First enumerate the positive characters at degenerate boundary data. An extra character with nonpositive target, failure of extension, or unbounded degree as the spacing shrinks kills this use. Open. See the more concrete toric test in [toric-denominator](toric-denominator.md).
