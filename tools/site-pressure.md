---
name: Positive site pressure and a single law for many wirings
does: For cluster weight below one a signed site polynomial gives positive connected multisets representing all wired target probabilities.
use_when: Positive association is unavailable and the compared connectivity events live under different boundary laws.
kind: comparison
field: Random-cluster measures
status: proved
checked: Codex, sign argument and Wilson cube by hand, exact four-vertex enumerations (finite.py), cube log coefficient in Lean (pressureCoefficient)
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Self-dual-random-cluster-interfaces-below-one-September-23-2026/paper.pdf §3 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Self-dual-random-cluster-interfaces-below-one-September-23-2026/build/sections/01-pressure.tex#L36
found: 2026-12-22
---

## Statement

**PROVED.** On a finite graph \(H=(V,E)\) take \(0<q<1,\ u=1-q\), finite edge odds \(v_e\ge0\). Write \(\mathbb P_H(A)\propto q^{k(A)}\prod_{e\in A}v_e\) counting isolated vertices. Under independent edges with probabilities \(v_e/(1+v_e)\), set
\[
 F(x)=\mathbb E_0\prod_{\text{components }C}(1-u\prod_{i\in C}x_i).
\]
Then \(-\log F=\sum_{m\ne0} c_m x^m\) has nonnegative coefficients, supported on multisets of connected support, absolutely convergent on \(|x_i|\le r\) for some \(r>1\). For \(a\in V\), \(\mu^a(m)=(q/u)m_a c_m\) is a probability. For every nonempty \(S\), collapse \(S\) to one vertex to form \(H/S\). Then
\[
 \mathbb P_{H/S}(a\leftrightarrow S)=\mu^a(\mathrm{supp}\,m\cap S\ne\varnothing)
 \le\mathbb P_H(a\leftrightarrow S),\qquad
 \log\mathbb E_H q^{-k_S}=\sum_{\mathrm{supp}\,m\cap S\ne\varnothing}c_m ,
\]
where \(k_S\) counts components touching \(S\).

## Why it works

**PROVED.** Remove loops and merge parallel edges by multiplying \(1+v\). Rescale \(y_i=x_i/\prod_{e\ni i}(1+v_e)\). Give each occurrence of a vertex a separate label. On adjacent types use two ordinary edge sets \(A,B\) with weight \(v_Av_B(-u)^{k(A)}\). Between equal types add optional edges of weight \(-1\), killing repeated types before taking the log. The log keeps connected unions. Fix \(D=A\cup B\) with \(b\) components. Summing the ordinary choices gives \(v_D\prod_{D_j} Z_{D_j}(-u,1+v)\), using the same cluster polynomial with those parameters. Each factor is negative. Bridges contract with positive multiplier \(1+v_e-u\), loops factor positively and ordinary deletion/contraction preserves negativity. The remaining connected alternating edge sum on the contracted \(b\) vertices has sign \((-1)^{b-1}\) or vanishes by deletion minus contraction. Thus every group contributes nonpositively. Positive \(F\) on the real unit diagonal excludes a first singularity there for this nonnegative series by Taylor expansion from the left.

Attach a hub with link products \(s_i=\prod_{h:i\to o}(1+v_h)\). Summing links contributes \(s_C-u\) per component, \(s_C=\prod_{i\in C}s_i\). **CHECKED.** Its log derivative in \(s_a\) times \(s_a\) is \(1+u/(s_{C_a}-u)\), while the conditional no-link probability is \(q/(s_{C_a}-u)\). Comparing at \(x_i=1/s_i\) gives the generating function of \(\mu^a\). Isolate the hub for normalization, then send the target links to infinite odds. Setting target variables to zero in \(F/F(\mathbf1)\) gives the second formula.

For the inequality, distinct hub edges have nonpositive mixed log derivative term by term. Adding a zero-odds test edge to a terminal gives derivative \(q^{-1}-(q^{-1}-1)P(\text{connected})\). Thus strengthening another terminal edge increases that connection. Condition on an edge touching \(S\). Wiring by a star at its endpoint reduces its open probability, while in the wired graph opening it increases the hit probability. Apply induction to both deletion and contraction.

## Limits

**CHECKED.** On all 64 labeled simple four-vertex graphs, with odds 1 through 6 indexed by the six possible edges and \(q=1/3,2/3\), direct edge-set enumeration verified the signs and connected support through total degree five. Direct wiring agreed with the differentiated polynomial and the hit comparison for every root and nonempty target. This checks finite instances only.

**CHECKED.** On one edge with independent open probability \(p\), \(F=(1-p)(1-ux_1)(1-ux_2)+p(1-ux_1x_2)\). The \(x_1x_2\) coefficient of \(-\log F\) is \(up-u^2(1-p)+u^2(1-p)^2=up[1-u(1-p)]\). The radius need not be uniform in graph size. This yields adjacent-edge and, by planar duality, cofacial negative correlation. It does not give arbitrary edge pairs. I did not check the full geometric crossing argument.

## Tried on

- **CHECKED · Yang–Mills (2026-12-22), failed for direct independent plaquette activation.** Normalize each one-plaquette Wilson weight to Haar mean one, then mix it with one using activation variables. On an isolated cube all proper subsets of the normalized weights integrate to one by successively removing a free edge. The full polynomial is \(1+c\prod x_p\) with \(c>0\) at every positive coupling. Its log has opposite signs on the first two powers. See the cube check in coverage. A different grouping before taking logs would be essential.
- **ARGUED · Random-cluster negative association below one (2026-12-22), open.** Try two independently wired hubs. The first test is the mixed derivative when the test edges share neither endpoint nor face. The single-hub sign recursion no longer applies directly.
