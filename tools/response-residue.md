---
name: Turning a resolvent residue into an algebra of label functions
does: Classify the span of first and return responses by a partition after dividing by one transverse derivative.
use_when: Use when two response paths concatenate through a moving copy of a repeated spectral block.
kind: algebraic
field: Noncommutative perturbation theory
status: proved
checked: Codex checked the pole sign, interpolation and the implication from transported leading relations to branch linkage.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kuroshs-Division-Ring-Problem-September-23-2026/paper.pdf §§4–5, maximal root count and partition of eigenvalue labels, §7 functional linkage
found: 2026-12-28
---

## Statement

**PROVED** in the generic matrix setting of §§4–7. Here are sufficient hypotheses isolating the calculation. Over a characteristic-zero splitting field let \(W\) be a noncommutative polynomial or a free series with well-defined coefficientwise triangular and Taylor evaluations, acting by \(W(P)=\sum a_w\otimes P^w\). Assume \(W(P)\) split semisimple with distinct labels \(\lambda_h\) and projectors \(\pi_h\). Use scalar loop compressions \(D_h(Y)\pi_h=\pi_h W'_P(Y)\pi_h\). For a partner \(Q\) disjoint in spectrum put
\[
 T=\begin{pmatrix}P&U&0\\0&Q&V\\0&0&P\end{pmatrix},\qquad
 m_h\pi_h=\pi_h\left(W(T)_{13}-W(T)_{12}(W(Q)-\lambda_h)^{-1}W(T)_{23}\right)\pi_h.
\]
Inputs are tuples, so triangular placement is componentwise. Assume these compressions scalar. Take a space \(\mathcal T\) spanned by loop and pair vectors, allowing independent partner copies for two spanning lists over an extension. Require pair containment also over the Laurent field when the partner is a triangular chain consisting of an optional first partner, \(P+\xi v\), and an optional second partner. Assume \(d_h=D_h(v)\ne0\) for all \(h\).

Then \(\mathcal T\) consists of exactly the vectors with \(c_h/d_h\) constant on each class of a partition. Two labels are in the same class iff all normalized spanning columns agree there.

## Why it works

**CHECKED.** Concatenate the paths for columns \(a,b\) at the moving middle copy. Eliminate the optional blocks first. Their inverses are regular. The Schur complement of \(W(P+\xi v)-\lambda_h\) on the resonant space is \(\xi d_h I+O(\xi^2)\). Its inverse has residue \(\pi_h/d_h\) in the full space. The two effective couplings at zero compress to \(a_h\pi_h,b_h\pi_h\). The return formula therefore has residue \(-a_hb_h/d_h\). Every annihilator of \(\mathcal T\) kills this Laurent coefficient. Bilinearity and descent give closure. Dividing by \(d\) produces a unital coordinatewise algebra. A generic element separates its distinct classes and interpolation gives each indicator.

**PROVED — getting the hypotheses.** The paper evaluates over a symbol division algebra. Irreducibility gives common root multiplicity. Take the minimum multiplicity at large sizes. Disjoint direct sums and the minor bound on minimal-polynomial degree keep that multiplicity on all multiples of the chosen size. At maximal root count every separated Taylor block must stay scalar since its minimal polynomial contributes at least one degree. For partner specialization clear resolvent determinants first. Independent residue variables detect the least-valuation numerator terms. This is needed even when the formal inverse at zero exists.

**PROVED — upgrading linkage.** At a moved base \(P+\eta v\), assume the same linked relation transports on all leading errors by [word transfer](word-transfer.md), including after adjoining independent blocks. Fix the second branch \(h'\) by eliminating its transverse coordinate. Any first nonzero shift of \(h\) would violate the linked relation there. Writing \(g_j(\eta)=\lambda_j(P+\eta v)-\lambda_j(P)\), the branch shifts thus satisfy \(\Delta\lambda_h=g_h\circ g_{h'}^{-1}(\Delta\lambda_{h'})\). This same series works after adding partners. Differentiating in both opposing arrows preserves the linkage since either alone has zero first variation.

## Limits

The loop span alone need not be an algebra. One needs closure under the enlarged partners and a nowhere-zero direction. I did not independently prove all generic field embeddings, or infer linkage from one pair of proportional derivatives at a point.

## Tried on

- **Yang–Mills (2026-12-28), no direct use seen.** A response partition could identify sectors invisible to loop tests. First check scalar compression inside degenerate spin multiplicities. Even a perfect partition does not bound the reciprocal derivatives or give decay.
