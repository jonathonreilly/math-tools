---
name: Detecting a divergent moment ratio by local score tests
does: Gives a lower bound on a log moment ratio from the response of conditional scores, without factoring the tilted law.
use_when: An estimate on the same random background must be compared with a product of separately averaged factors.
kind: comparison
field: Entropy and lattice gauge theory
status: conditional
checked: CHECKED by Codex by hand as a reader extension. The two-point trace, curvature and entropy arithmetic have Lean certificates. The source supplies the score idea only.
source: https://arxiv.org/pdf/2612.41400 Lemmas 9–10, PDF pp. 25–29 for score control. Reader application using score-translation.md and plaquette-pinning.md.
found: 2026-12-26
---

## Statement

CHECKED reader result. Let \(P\) be a positive smooth density relative to product Haar probability on a finite product of compact Lie groups. On coordinates \(e\in I\) fix one left multiplication flow per coordinate with derivative \(\partial_e\). Conditional on the complement, these coordinates must be independent. Write \(a_e=\partial_e\log P\) for the bare log-density derivative. Suppose \(|\partial_e a_e|\le K,\ K\ge1\).

Let \(G=e^f>0\), \(J_b=\log E_P G^b,\ dP_r=G^r e^{-J_r}dP\), with \(r>0\) and \(J_{16r}<\infty\). Assume \(f\) is \(C^2\), or that the two integrations by parts below hold with finite terms, for example by dominated smooth approximation. If for \(0<\delta\le1\) every \(e\in I\) has
\[
 r E_{P_r}\big[\partial_e^2 f+r(\partial_e f)^2\big]\le-\delta,
\]
then
\[
 J_{16r}-16J_r\ \ge\ 15 D_{\rm KL}(P_r\|P)
 \ \ge\ \frac{15\,|I|\,\delta^2}{256K^2}. \tag{1}
\]
The test can also use averages over \(I\). It does not require independence under \(P_r\).

**CHECKED application.** Take independent Haar SU(2) links on a periodic \(D^4\) lattice reweighted by the Wilson factor \(\exp(\beta\sum_p\operatorname{ReTr} U_p/2)\), normalized to \(P\). Let \(A\) be the adjoint nearest-neighbor Laplacian with energy \(\sum_{x,i}|u_x-\operatorname{Ad}(U_{x,i})u_{x+e_i}|^2\), \(u_x\in\mathbb R^3\), and \(G=G_D=(2\pi)^{3D^4/2}(\det A)^{-1/2}\). For any fixed \(r>0\) and \(\beta\to\infty,\ \beta=O(\log D)\), eventually
\[
 \log\frac{E_P G_D^{16r}}{(E_P G_D^r)^{16}}
 \ \ge\ \frac{15\min(1,r/2048)^2}{6912}\,
 \frac{D^4}{(1+6\beta)^2}. \tag{2}
\]
This quantifies the cost of sharing the sample. The power 16 reflects the volume ratio in four dimensions.

## Why it works

**Conditional score.** CHECKED. Use \(X_e=\partial_e a_e+a_e^2\). Its conditional mean under \(P\) vanishes by integrating the second derivative of the density. Conditional independence makes \(a_e\), hence \(X_e\), functions only of the exterior and coordinate \(e\). Translating that coordinate by time \(h\), the log density increases by at least \(h a_e-Kh^2/2\). Integrating and averaging \(h\) against \(N(0,1/(2K))\) gives
\(E_P[\exp(a_e^2/(4K))\mid\text{exterior}]\le\sqrt2\)
as in [score translation](score-translation.md). Thus the conditional mean of \(\exp(|X_e|/(4K))\) is at most \(e^{1/4}\sqrt2<2\). Bound each moment of order \(j\) by \(2j!(4K)^j\) and drop the centered first term. For \(|t|\le1/(8K)\), summing from degree two gives
\[
 \log E_P e^{t\sum_{e\in I} X_e}\le64|I|K^2t^2 .
\]

**Shift.** CHECKED. Integrate the derivatives of \(a_e\) and \(\partial_e f\) times the tilted density, differentiating the products. The two zero integrals give
\[
 E_{P_r}X_e=-rE_{P_r}[a_e\partial_e f]
 =rE_{P_r}[\partial_e^2 f+r(\partial_e f)^2].
\]
By Jensen applied after changing measure, relative entropy is at least \(t\sum E_{P_r}X_e-64|I|K^2t^2\). Choose \(t=-\delta/(128K^2)\). Also \(J_{16r}-J_r=\log E_{P_r}e^{15rf}\ge15rE_{P_r} f\). This proves (1).

**Wilson input.** CHECKED using [plaquette pinning](plaquette-pinning.md), steps 1–4. Write \(V=D^4,\ R=A^{-1},\ \lambda=\min\operatorname{spec} A,\ s=1/(8D^2)\). The cited local derivation gives the following inputs, all under \(P_r\).

* In the spectral range below \(s\) there are at most three modes, with the corresponding part of \(R\) bounded on each diagonal block by \(3/(V\lambda)\). On \([s,\infty)\) each diagonal block of the inverse has norm below 8. The positive block matrix inequality controls off-diagonal blocks by the geometric mean of the two diagonal norms.
* For any fixed \(m>3r/2\) and \(0<y\le1\), once \(D\) is large enough,
\(P_r(\lambda<sy)\le C_{m,r}D^4((1+6\beta)s)^m y^{m-3r/2}\).
For any fixed positive moment order \(b\), take \(m>b+3r/2+4\). Integration against \(b y^{-b-1}\) bounds the \(b\)-th moment of the low inverse blocks by \(C(Vs)^{-b}D^4((1+6\beta)s)^m=o(1)\). The same bound with \(r=0\) allows any fixed inverse moment at sufficiently large \(D\). Consequently \(J_{16r}\) is finite. For both integrations by parts at fixed large \(D\), approximate \(A\) by \(A+\varepsilon I\). The differentiated factors cost at most \(C_{D,r,\beta}(1+\lambda^{-2})G_D^r\), integrable by the rank-three split and those bare inverse moments.

**Local flatness persists under the tilt.** CHECKED. On \(\lambda\ge s\), \(G_D\le e^{CV}\) since \(-\log x\le1/x\) and \(\operatorname{Tr}R\le24V\). Everywhere \(G_D\ge e^{-CV}\) since \(A\le16I\). Under \(P\) the event \(\sum_p(1-\operatorname{ReTr}U_p/2)>\eta V\) has probability at most \(\exp[-\beta\eta V+O(V\log\beta)]\) for fixed \(\eta>0\). To see this, lower-bound the integral of the negative-action exponential by restricting every link to a quaternion ball of radius \(1/\beta\) around identity. Each Haar cost is at least \(c\beta^{-3}\) and each plaquette action there is \(O(1/\beta)\) including its factor \(\beta\). The tilted probability still tends to zero on \(\lambda\ge s\), and the small-eigenvalue event tends to zero by the tail above. The average plaquette deficit is bounded. By translation and axis symmetry every fixed plaquette therefore converges to identity in probability. On a fixed contractible lattice box gauge a spanning tree to identity. Each remaining link is then a product of finitely many conjugated plaquettes or their inverses by filling its fixed loop. Hence all transports in that box converge to identity in this gauge.

**Local inverse.** CHECKED. Gauge a fixed edge to identity. Its two endpoint blocks of \(R\) converge in every fixed finite \(L^b,\ b\ge1\), to
\[
 \begin{pmatrix}uI&vI\\vI&uI\end{pmatrix},
\]
where \(u,v\) are the origin and neighbor Green values for the scalar Laplacian \(8I-\mathrm{Adjacency}\) on \(\mathbb Z^4\). Indeed integrate the heat kernel first to fixed time \(T\). Its walk series truncated to a fixed number of jumps has the flat limit by the preceding paragraph. The discarded probability is bounded by a Poisson tail of mean \(8T\). Choices of gauge setting the edge to identity differ at its endpoints by a common rotation, leaving the limiting blocks unchanged. The low inverse contributes \(o(1)\) by the preceding moment estimate. For \(1\le T\le D^2\), the remaining high integral is bounded blockwise by
\[
 (81/16)\int_T^{D^2} t^{-2}\,dt+16/D^2
\]
by the heat comparison in step 3 of [plaquette pinning](plaquette-pinning.md). The infinite scalar integral has the same \(O(1/T)\) tail by taking the fixed-time scalar limit. This proves the claim without interchanging an uncontrolled long-time limit with the tilt.

**Strict response at flat local data.** CHECKED. Use the flow \(U_e\mapsto e^{it\sigma_3}U_e\) for the third Pauli matrix. Then \(|\partial_e a_e|\le6\beta\) by differentiating six plaquettes. In the fixed frame at the sampled connection the infinitesimal adjoint rotation \(B\) is skew with \(\operatorname{tr}B^2=-8\). Freeze this frame while differentiating. On the two endpoints the only nonzero derivative blocks are
\[
 A'=\begin{pmatrix}0&-B\\B&0\end{pmatrix},\qquad
 A''=\begin{pmatrix}0&-B^2\\-B^2&0\end{pmatrix}.
\]
Since \(f'=-\operatorname{Tr}(RA')/2\) and \(f''=-\operatorname{Tr}(RA''-RA'RA')/2\), the block limit gives \(E_{P_r}(f')^2\to0\) and
\[
 E_{P_r} f''\longrightarrow -8[v-(u^2-v^2)] .
\]
Here \(8(u-v)=1\) by the equation at zero. The scalar walk expansion gives
\[
 u\ge\frac18\left(1+\frac18+\frac{168}{8^4}+\frac{8^3}{8^6}\right)=\frac{299}{2048}.
\]
The four-step count uses \(4\cdot6\) one-axis and \(\binom42 4!\) two-axis returns. For six steps count just three successive backtracks. Thus \(8[v-(u^2-v^2)]=6u-7/8\ge1/1024\), giving the advertised \(\delta\) for all sufficiently large \(D\).

**CHECKED independent sign test.** Add a mass \(\varepsilon I\), \(\varepsilon>0\), to the flat operator on a large finite torus. Expand the log Gaussian integral in powers of the transported adjacency divided by \(8+\varepsilon\). The term of length \(j\) has coefficient \(1/[2j(8+\varepsilon)^j]\) times the sum over rooted closed walks. Differentiation twice along the single moving link is absolutely summable since its cost is at most \(8j^2\) per walk. At flat data the traced transport is \(\operatorname{tr}\exp(t w B)\), where \(w\) is the signed traversal count of that link. Its second derivative is \(-8w^2\). All terms have the same sign. Just the six incident squares, with two orientations and four roots each, give \(-f''\ge48/(8+\varepsilon)^4\). For fixed mass the local inverse converges to the infinite massive one by the same geometric walk expansion. Then let the mass decrease to zero by the scalar heat bound. This gives the stronger lower bound \(3/256\) on the limiting magnitude, consistent with the conservative constant in (2).

Take direction-one edges with arbitrary first coordinate and the other three coordinates in \(\{0,2,\ldots,2\lfloor D/2\rfloor-2\}\). No plaquette meets two selected edges, so conditioning on the remaining links gives independence under \(P\). There are at least \(V/27\) selected edges. This proves (2).

## Limits

CHECKED [Lean 4.37.1](../work/Score.lean) verifies the finite two-endpoint trace computation, scalar identities, walk budget and entropy arithmetic ([log](../work/score-kernel.log)). The analytic limit, probability comparisons and integrations by parts are hand arguments. The threshold in (2) is not explicit. The same test may apply to other random media. It does not infer a physical mass from an auxiliary determinant.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED failed transfer. For \(G_{2D}\) evaluated on a periodic repetition of the **same** sample, [plaquette pinning](plaquette-pinning.md) gives \(\log E_P G_{2D}^r=J_{16r}+o(1)\). Hence the log ratio to the product of sixteen separate small-box means diverges at least as in (2) up to \(o(1)\). Even a deterministic volume counterterm cancels out of this test. Any proposed replacement with bounded error must supply a compensating term or use another coupling. The genuine Wilson integral on the large torus has its own link law and is untouched by this lower bound.
- ARGUED next test for effective actions. Differentiate the complete interaction, including Jacobians and gauge terms, in a conditional link direction. A nonvanishing averaged score shift rules out a bounded replica comparison before attempting a long-distance estimate.
