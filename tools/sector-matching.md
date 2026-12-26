---
name: Matching tunings by normalized twist vectors
does: Two independently tuned parameters coincide if duality aligns all normalized sectors and one nondegenerate winding event has uniform logit slope.
use_when: Bulk free energies obscure comparisons and the dual disorder need not have the original distribution.
kind: rigidity
field: Random-bond Ising models
status: proved
checked: CHECKED by Codex — normalization, ratio stability and integrated derivative argument. Did not establish the tuned trajectories or reprove the cited decision-tree theorem.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE3-limits-for-general-weak-random-bond-Ising-models-October-5-2026/build/sections/matching.tex#L14-L299 §4, differentiation and four-sector matching | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quenched-SLE3-Universality-for-the-Weak-Random-Bond-Ising-Model-October-5-2026/build/sections/criticality.tex#L157-L216 §8, symmetric case | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Logarithmic-Relative-Fluctuations-in-the-Weakly-Disordered-Planar-Ising-Model-October-5-2026/build/sections/transition.tex#L133-L175 §10, nonchart terms
found: 2026-12-22
---

## Statement

**PROVED.** On square tori with side \(N_k\ge3\) tending to infinity, take ferromagnetic Ising couplings \(K_e=\beta J_e\) with common disorder \(0<j_-\le J_e\le j_+<\infty\). Form the four partition functions with flat sign holonomies \(00,10,01,11\) and divide the vector by its Euclidean norm. Write \(\hat Z^0\) for the corresponding pure vector at \(\sinh(2K_0)=1\). Suppose two fixed positive inverse temperatures \(b,d\) satisfy in probability
\[
 \|\hat Z(K(b))-\hat Z^0\|\to0,\quad
 \|\hat Z(K(d)^*)-\hat Z^0\|\to0,\qquad
 e^{2K^*}-1=2/(e^{2K}-1)
\]
on crossing edges. If \(1-Z^0_{10}/Z^0_{00}\in[c,1-c]\) for some \(c>0\) uniformly, then \(b=d\).

## Why it works

**PROVED / CITED.** Torus duality sends the normalized dual vector to the primal by \(H_{\alpha,\nu}=(-1)^{\alpha_1\nu_2+\alpha_2\nu_1}/2\), orthogonal and fixing the pure vector. In the untwisted random-cluster expansion (cluster weight 2) a spin coloring with twist exists exactly when no open cycle evaluates oddly on it. Thus \(q=1-Z_{10}/Z_{00}\) is an increasing event probability. Differentiation gives the sum of edge covariances with its indicator times \(2J_e/(1-e^{-2\beta J_e})\). Positive association and the monotone OSSS inequality with every edge queried give \(q'\ge c_1q(1-q)\) for \(c_1>0\) independent of size.

**CHECKED.** All ratios are at most one, so the normalized first coordinate is at least \(1/2\). Both endpoint logits approach the same bounded, possibly size-dependent value. Their difference in absolute value is at least \(c_1|d-b|\), forcing equality. For a way to get the input, a common scalar times the reference vector with componentwise errors \(e^{\pm S}\) has normalized coordinate ratios in \([e^{-2S},e^{2S}]\). Use the same auxiliary choices and plane centering in every trivializable chart.

## Limits

**CHECKED.** An annealed mean alone cannot exclude sample probabilities near zero and one. Equal normalized vectors impose no constraint on an overall scalar. Physical criticality still needs a separate argument.

## Tried on

- **ARGUED · SU(2) (2026-12-22), failed for the full pressure as stated.** Flat centre twists could test whether a blocking rule has a common scalar across magnetic sectors. Multiplying all sectors by an arbitrary volume-dependent factor leaves every test here unchanged. It changes the desired pressure difference. A neutral-sector approach would additionally need its own transfer comparison and a selective slope bound.
