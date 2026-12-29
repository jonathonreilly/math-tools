---
name: Sector-resolved doubling with a binary terminal bound
does: Convert two tables of twisted partition functions into a bound on the full directional loss.
use_when: The neutral part of a transfer is tractable and the charged errors can be squared in a rotated direction.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: Codex checked the order of the averages, binary numerator, charged union bounds and final share by hand. Wilson transfer construction is an input here.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 34–37, equation (11))
found: 2026-12-26
---

## Statement

PROVED. Assume permutation covariance of a common array of periodic partition functions with binary plane twists. Each twist value is carried with its plane under permutations. In each time direction at every fixed spatial triple and fixed magnetic background, each temporal twist vector \(v\in\{0,1\}^3\) gives \(\sum_h(-1)^{v\cdot h}Z_h(t)\), where each \(Z_h\) is a finite-valued power sum of a fixed list of nonnegative eigenvalues over the times used. In this formula \(h\) ranges over the same bit vectors. Use the positive untwisted totals. At lengths \((a,b,b,2b)\) and \((b,b,b,2b)\), \(2\le a<b\) integers, call the readings \(S(x,y,z;w)\) and \(G(x,y,z;w)\). Bits denote planes 12, 13, 14, 23 respectively. All other bits vanish. Write \(E_I\) for the uniform average over bits in \(I\).

Set \(k=b/a\). At every call below require \(U,L>0\) and \(0\le k\log U-\log L<(k-1)\log2\). Solve uniquely on \(0\le r<1\)
\[
 k\log(1+r)-\log(1+r^k)=k\log U-\log L,\qquad
 B(U,L)=L^2(1+r^{2k})/(1+r^k)^2 .
\]
Define
\[
 N_w=E_{xyz} S(\cdot;w),\quad M_w=E_{xyz}G(\cdot;w),\quad
 B_w=B(N_w,M_w),\quad T=G(0,0,0;0),
\]
\[
 E=(T-G(1,0,0;0))/2,\qquad F=(M_0^2+(T-M_0)^2-B_1)/2 .
\]
Let \(n(x,z)=E_y S(x,y,z;0),\ e(x,z)=E_y(-1)^yS(x,y,z;0)\). Compute
\[
 L_1=(B_0+B_1)/2-2E^2,\quad U_1=E_{xz}n^2,\qquad
 L_2=B(U_1,L_1)-3F^2 ,
\]
\[
 h_0(z)=E_x(n^2+e^2),\quad h_1(z)=E_x n^2,\quad
 U_2=E_z[(h_0^2+h_1^2)/2].
\]
For the untwisted array,
\[
 1-\frac{Z(2b,2b,2b,2b)}{Z(b,2b,2b,2b)^2}
 \le 1-\frac{B(U_2,L_2)}{(L_2+3F^2)^2}.
\]

## Why it works

CHECKED. Binary [secants](binary-trace-secants.md) at exponent \(1/k\) convert an upper bound at \(a\) and lower bound at \(b\) into the stated \(B\) at \(2b\), and purity at least \(B/L^2\). The defining left side increases strictly for \(r<1\). At \(r=0\) the spectrum has one positive weight. Squaring a projected trace bounds its doubled value from above.

First double axis 1 in \(G\). The two totals retaining \(w\) are at least \(B_w\) by keeping only the neutral projection. Splitting the untwisted trace before squaring bounds its total by \(M_0^2+(T-M_0)^2\). Thus \(F\) bounds the odd flux between remaining short axes. Read along one of them. Averaging \(w\) removes flux to the other. Each flux to a long axis costs at most \(E^2\) by the first doubling and exchange of equal sides. This gives \(L_1\). For the matching short reading, double axis 3 in \(S\) after projecting bit \(y\), then average \(x,z\). This gives \(U_1\).

Double another short axis and bound each of the three remaining long fluxes by \(F^2\) by symmetry. For the matching short reading cut the doubled axis 2, projecting bit \(x\) before squaring. To bound that projection cut axis 3. At \(y=0\) both sectors contribute at most \(n^2+e^2\) in total. At \(y=1\) the odd part subtracts, leaving at most \(n^2\). The average over \(x\) is nonnegative in either case. This yields \(U_2\). Finally the neutral share is at least \(L_2/(L_2+3F^2)\). Multiply its square by the neutral purity bound.

## Limits

ARGUED. Magnetic backgrounds must stay fixed during each temporal projection. Squaring after too many averages can underestimate the answer. The test can fail simply because a bound is too loose to enter the domain of \(B\). A centerless group has no corresponding nontrivial binary decomposition.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Worth testing on the SU(2) witness at one common bare coupling. First check the three rounds of domain inequalities and the ratio \(3F^2/L_2\). Even unit neutral purity in this lower estimate cannot certify loss \(q\) if \(3F^2/L_2>(1-q)^{-1/2}-1\). Passing the full formula at \(q=.062\), \(b\ge512\), feeds the compatible-trace test. No Wilson table is certified.
