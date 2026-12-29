---
name: An overlap obstruction for adaptive Wilson seam exchanges
does: Bound the mass any of several cuts can transfer while retaining a forest of old plaquette traces.
use_when: A reconstruction chooses its cut from the data and hopes that matching gauge-invariant records avoids a small acceptance probability.
kind: counterexample
field: Lattice gauge theory and probability
status: claimed
checked: CHECKED by Codex by hand. Lean 4.37.1 checks triangular invertibility and finite rational overlap algebra only. No formal Haar or transfer proof.
source: https://hexagonmath.org/2612.07501v1 proof of the conditional screening lemma, inspiration only. New derivation here using LIBRARY tools seam-frames.md step 5 and plaquette-moments.md common-direction bound · [TeX 07](../work/07.txt) line 223
found: 2026-12-27
---

## Statement

ARGUED here. For two independent periodic SU(2) Wilson boxes with common time period \(D\ge3\), three spatial periods at least three and common \(\beta>0\), use probability Haar links and action \(\beta\sum_p(1-\mathrm{Re}\,\mathrm{tr}(U_p)/2)\), once per geometric plaquette. Call this law \(P\). For each of \(N\) proposed time cuts \(r\), exchange the endpoints of all forward temporal links crossing that cut between the two boxes. Keep link labels by start site. Let \(Q_r\) be the normalized Wilson law on the resulting doubled box.

At cut \(r\) retain at least the **old** time-like plaquette traces in box zero above any fixed spatial forest of \(m\) edges. Use the same record map \(R_r\) on both laws. If successful outcomes have sublaws \(\mu_r\) on these records dominated separately by both \((R_r)_*P\) and \((R_r)_*Q_r\), then
\[
 \sum_r\|\mu_r\|\le N\left(\frac{128}{\pi\beta^3}\right)^{m/4}.
\]
Here mass is total positive mass. This includes adaptive choice with one successful cut per trial, if each cut's successful output is dominated by its target law. For a fixed cut the same factor without \(N\) bounds Hellinger affinity. A spanning tree gives \(m=\text{spatial volume}-1\).

## Why it works

**Independent Haar tests under the new wiring.** Orient a tree away from its root. For an edge \(x\to y\) write \(L,B\) for its spatial links on the lower and upper old slices of box zero and \(T\) for its temporal links. Put \(A=T(x)^{-1}L T(y)\). The old normalized trace is \(\tau(A^{-1}B)\). Under the new law, rotate the new temporal endpoints in box one by independent Haar gauges \(g\), leaving \(B\) alone. The tested word becomes \(g_y A^{-1}g_x^{-1}B\). Conditional on the original links and the root gauges, reveal each child after its parent. This is a fresh Haar variable times a known right factor. Thus all \(m\) words have independent Haar law after averaging, hence also under \(Q_r\) by gauge invariance. Sharing vertices costs nothing on a forest.

**Two opposite exponential moments.** Write \(F=\sum(1-\tau)\) on the forest and \(z_b=\int e^{-b(1-\tau)}\,dU\). Then
\[
 E_{Q_r}e^{-\beta F/2}=z_{\beta/2}^m,\qquad
 E_Pe^{\beta F/2}\le(z_{\beta/2}/z_\beta)^m.
\]
CHECKED. The second expectation changes only the marked temporal couplings for one step. CITED Peter–Weyl decomposition. The dimension-\(n\) multiplier for one-link convolution is \(2e^{-b}I_n(b)/b\) by integrating \(\sin(n\theta)\sin\theta\) against the exponential. After division by \(z_b\) it is \(I_n/I_1\), increasing as a product of successive ratios. Indeed \(I_{j+1}/I_j\) is the mean of \(x\) for density proportional to \(e^{bx}(1-x^2)^{j-1/2}\) on \([-1,1]\), by differentiation of the integral for \(b^{-j}I_j\). Its derivative is a variance. Tensor the positive convolution orders, compress by gauge averaging and sandwich by the spatial half weights. Trace against the unchanged positive transfer to power \(D-1\). This uses only one modified step.

By Haar integration \(z_b=(2/\pi)b^{-3/2}\int_0^{2b}e^{-u}\sqrt{u(2-u/b)}\,du\). Hence \(z_{\beta/2}/z_\beta\le2^{3/2}\) and \(z_{\beta/2}\le4/(\sqrt\pi\,\beta^{3/2})\). Apply Cauchy–Schwarz to the two square-root densities multiplied by \(e^{\pm\beta F/4}\) respectively. Every common submass is at most their unweighted affinity. Sum over the cuts. [Finite algebra](../work/Forest.lean) and [log](../work/Forest1.log) cover the leaf change of variables and the finite sum inequality after clearing denominators, without the measure theory.

## Limits

Distinct from the entropy lower bound in seam-frames. Large relative entropy alone would not force small common mass. A cyclic graph need not have the stated independence. Integrating out the old plaquette record, moving links so the record changes, or allowing a large density multiplier changes the test. This is no lower bound on the pressure defect. The paper proves a swap for iid heights and supplies no Wilson estimate.

## Tried on

- Yang–Mills (2026-12-27) · CHECKED by hand, failed for raw rewiring with this record. Even \(N=D\) and \(m=D^3-1\) give vanishing success as \(\beta,D\to\infty\). For \(N\) alternatives one needs a gain at least comparable to the reciprocal of the displayed factor. An analogous Haar test also obstructs U(1). ARGUED, open. Test a thick bridge after removing the old temporal links from the record. Check first that the surviving gauge-invariant statistics no longer separate the two laws.
