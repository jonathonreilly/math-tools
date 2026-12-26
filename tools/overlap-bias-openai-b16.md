---
name: A single signed term from positive moment matrices
does: Force all nonempty labels in a parity expansion while prescribing the sign of their joint contribution.
use_when: Local diagonal terms are positive and the sign you need is an off-diagonal moment.
kind: counterexample
field: Graph densities
status: proved
checked: Author of this entry checked Walsh cancellation by hand and enumerated both sign laws at bias one half and all 33 support intersections.
source: §3.2 expansion https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/kernel.tex#L102-L235 | §3.3 support forcing https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/kernel.tex#L237-L373 | §2 example https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/complex.tex#L20-L88
found: 2026-12-22
---

## Statement

**PROVED.** Use distinct three-element sets called faces. Each occurring pair \(e\) belongs to exactly two faces and the nonempty graph joining faces along shared pairs is connected. Let \(C\) be the set of corners \((v,j)\) with point \(v\) on face \(j\). Let \(U_e\) be the four corners of the endpoints on the two faces. At each corner \(c\), let \(e,f\) be the two pairs there, \(M=U_e\cup U_f,\ G=U_e\triangle U_f=M\setminus\{c\}\). Fix \(0<\theta<1\) and signs \(\sigma_c\).

Choose a support \(S=M\) or \(G\) equiprobably. On the chosen support take signs \(\xi\) with density \(1\pm\sigma_c\theta\prod_{i\in G}\xi_i\) against uniform signs, plus for \(M\), minus for \(G\). Write \(\phi_A=1_{A\subseteq S}\prod_{i\in A}\xi_i\), zero off the support, and \(K_c(A,B)=\mathbb E\phi_A\phi_B\). Each matrix is positive semidefinite. Yet
\[
 \sum_{(A_e\subseteq C)_e}\prod_{c\in C}K_c(A_{e(c)},A_{f(c)})
 =1+(\theta/2)^{|C|}\prod_c\sigma_c.
\]
Only the empty assignment and \(A_e=U_e\) contribute.

## Why it works

**CHECKED.** Every nonconstant first moment vanishes. Only the character on \(G\) can have a bias and the two branches cancel it. Disjoint labels with nonempty union therefore give zero. Nonemptiness propagates to all pairs by connectivity.

**PROVED.** For any \(g\), the intersection of all \(M_c\) for \(c\in U_g\) is exactly \(U_g\). Availability is symmetric. A coordinate on one face is available on that face and on the two endpoint sets of the opposite faces of its two pairs. Those opposite sets have only one endpoint in common, so cannot support both endpoints of a further shared pair. Thus \(A_g\subseteq U_g\). Since \(U_e\cap U_f=\{c\}\), overlap forces \(c\) into both labels. With these labels only the larger support contributes and the repeated sign at \(c\) squares away. The remaining moment is \(\sigma_c\theta/2\).

## Limits

**ARGUED.** This certifies a finite contraction at one type assignment. To turn it into a nonnegative graph kernel the paper also uses [type pinning](histogram-pinning.md), a matrix realization and control of singular samples. The example has 66 corners, so even the selected term is very small. [Checks](../work/complex.py) do not establish the matrix limit.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Open as a falsification test. Before inferring positivity of a whole representation sum from local Gram matrices, impose its actual intertwiner identities on this contraction. Discard the analogy if they force a common positive basis or a reflection square. No Wilson realization is known here.
