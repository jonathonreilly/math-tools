---
name: A high-modulus mesh for a second-order equation
does: Exclude near-maximal boundary growth at every center along common logarithmic scales.
use_when: A holomorphic solution has many large values but zeros obstruct direct integration of its inverse square.
kind: rigidity
field: Complex analysis
status: proved
checked: Author of this entry checked the projected-length argument, zero residues, common limit and enclosure step by hand.
source: §9 mesh theorem and shadows https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/09-model.tex#L1290-L1416 | §9 routing https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/09-model.tex#L1418-L1522 | §9 global contradiction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Rigidity-of-Smooth-Billiards-with-a-Continuous-Caustic-Collar-September-24-2026/build/sections/09-model.tex#L1524-L1845
found: 2026-12-22
---

## Statement

**PROVED.** Let \(F\not\equiv0\) be holomorphic in the lower half-plane with \(F''/F\) extending holomorphically there. The following three properties cannot hold together for a number \(\lambda\ge1\) and unbounded \(E\subset(0,\infty)\).

1. On every compact real interval \(I\), \(\sup_{x\in I}\log|F(x-i e^{-v})|\le\lambda v+o(v)\) as \(v\to\infty\).
2. \(\operatorname{dist}(v,E)=o(v)\).
3. For each \(I\) there are \(A<\infty,\ r(u)\to0\) such that at every sufficiently large \(u\in E\) and every \(x\in I\) there is \(p-i d\) with \(|p-x|\le A d,\ |-\log d-u|\le u r(u),\ \log|F(p-id)|\ge\lambda u-u r(u)\).

## Why it works

**PROVED.** Select epochs separated by \(8s_j+o(s_j)\) with \(1\ll s_j=o(u_j)\) dominating depth errors and gaps. One choice is \(s_j=u_j\theta(u_j)\) with decreasing \(\theta\to0\) at least \(u_j^{-1/4}\), whose square dominates the relative errors. Use bands \(u_j\pm s_j\) and tiles of side a small fixed fraction of depth. On adjacent bands use \(U=M-\log|F|\ge0\), \(M=\lambda u_j+o(u_j)\). Choose a bad-tile threshold \(H=o(u_j)\) much larger than all local witness deficits. Bad means \(U\ge H\) throughout.

**CHECKED.** From a witness at depth \(d\), bad tiles of depth at most \(d/2\) within fixed horizontal distance \(Kd\) cast total projected union length \(O(d\,U(w)/H)=o(d)\). In a surrounding rectangle of width a large multiple of \(d\), bottom at \(2d\), top shallower than one quarter the smallest tile depth, the hit probability of their central disks is at most \(U(w)/H\) by superharmonicity. For a tile of side \(\rho\), first hit its central segment on its horizontal row, then exit through its projection. Rescaling first by \(d\), then by tile depth gives probability at least \(c\rho/d\) by rectangle harmonic measure. Select disjoint projections covering at least a third of the union in total length. The final exits make these events disjoint.

**PROVED.** A bad depth crossing would cast a shadow of order \(d\) by the time it travels \(d\) horizontally or reaches depth \(d/4\). A previous deeper epoch similarly forbids a lateral bad crossing of either side strip. Planar duality gives transverse good chains. On a good square the integrated deficit on a fixed enlargement is \(O(\rho^2H)\) by super-mean comparison, and a cutoff Laplacian counts \(O(H)\) zeros. Removing their logarithms and using Cartan disks of arbitrarily small total relative radius bounds \(U\) by \(O(H)\) elsewhere. Choose junction coordinates outside both tiles' disk projections, then join by horizontal and vertical segments. The resulting horizontal paths and side paths spanning three bands have length at most \(e^{o(u_j)}\).

**CHECKED.** Uniqueness for \(F''=qF\) makes every zero simple with vanishing second derivative. Thus \(F^{-2}\) has no residues, giving a single-valued meromorphic primitive \(C\). Its oscillation on each path is at most \(e^{-2\lambda u_j+o(u_j)}\). Intersections and summability give a **common** limit \(c\). The function \(F(C-c)\) is holomorphic through zeros and tends uniformly to zero on the paths. Enclose each shallow point between horizontal paths \(j,j+2\) and the two side paths. The walk winds once even if it crosses itself, since each side stays in its respective open half-plane. Maximum modulus and Schwarz reflection force \(F(C-c)=0\) identically, impossible.

## Limits

**ARGUED.** Witness epochs must work simultaneously at all centers. A center-dependent subsequence supplies no crossing argument. The primitive fails if inverse-square residues survive. The application to the billiard's rescaled fields was not independently verified.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. For partition zeros in a complex coupling first test \(Z''=0\) at each simple zero. A single zero with \(Z''\ne0\) obstructs this primitive. No common near-maximal epochs are known here.
