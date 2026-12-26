---
name: Peripheral coefficient extraction for signed transfer traces
does: Recover a physical coefficient from a vanishing trace difference even when the reference trace has zeros.
use_when: Long exterior products have Jordan blocks and exponentially summable end corrections.
kind: bound
field: Statistical mechanics and operator theory
status: proved
checked: Codex rederived frequency grouping and the uniform two-gap evaluation by hand. Lean checked the half-offset substitution and finite sum bound given the grouped identity. The gas construction was not verified.
source: 237.05 signed trace coefficients https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Signed-cylinder-propagation-and-marked-polygons-on-the-honeycomb-lattice-September-26-2026/build/sections/trace-lemma.tex#L1-L105 · 237.05 two exterior gaps https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Signed-cylinder-propagation-and-marked-polygons-on-the-honeycomb-lattice-September-26-2026/build/sections/c7-12-mixed.tex#L372-L481
found: 2026-12-22
---

## Statement

**PROVED** Let \(E\) be Hilbert–Schmidt on a complex Hilbert space, \(r(E)=1\), \(C\) trace class. For each of two countable lists of bounded operators with integer lengths \(\ell\ge0\), assume \(\sum e^{\epsilon\ell(W)}\|W\|\le B\), \(\epsilon>0\). Put \(l=\ell(U)+\ell(V)\) and
\[
 F_s=\sum_{l\le s}\mathrm{tr}(CUE^{s-l}V).
\]
If \(F_s-R\,\mathrm{tr}(E^{s+a})\to0\) for fixed integer \(a\ge0\), then for **each** unit eigenvalue \(\zeta\) (meaning modulus one), with Riesz projection \(P\), rank \(d\), \(J=(E-\zeta I)P,\ J^q=0\),
\[
 R d\zeta^a=\sum_{U,V}\zeta^{-l}\mathrm{tr}\left(CU
 \sum_{t<q}\binom{-l}{t}\zeta^{-t}J^tP\,V\right).
\]
Thus \(|R|\le K\|C\|_1\) independently of \(a\).

**PROVED** For \(E_\pm\) as above, four such lists and \(g=2N-L\), \(L\) a fixed nonnegative integer, sum
\(\mathrm{tr}(CW_1E_+^{g-l_+}W_2W_3E_-^{g-l_-}W_4)\) with each adjacent pair's total length \(l_\pm\le g\). If this sum minus \(R\,\mathrm{tr}(E_+^{4N})\) tends to zero, the paper obtains \(K(1+L)^h\|C\|_1\) as an upper bound on \(|R|\), with \(h=\max(q_++q_- -2)\).

**CHECKED** In this equal-gap statement \(K\|C\|_1\) suffices, uniformly in \(L\) with fixed operators and word bounds.

## Why it works

**PROVED** Split lengths at half the available gap. Short words permit the finite peripheral Jordan expansion, since the complementary powers decay exponentially. Long words cost exponentially little even against polynomial growth. Two Hilbert–Schmidt factors suffice for the complementary bare trace. Each marked term gives a polynomial in gap length times a phase. Uniqueness follows by dividing by the highest power, Cesàro averaging against one conjugate phase and descending. The one-gap formula evaluates this polynomial at zero.

**CHECKED** For two gaps let \(Q_{\zeta\eta}(x)\) be the unrestricted word sum with both powers replaced by the one-gap binomial expressions above, using \(\binom{x-l_\pm}{t}\) and including both phases \(\zeta^{-l_+}\eta^{-l_-}\). Group collisions **before** extracting. Uniqueness in \(N\) gives the identity for all complex \(z\)
\[
 R\sum_{\alpha^4=\beta}d_\alpha^+
 =\sum_{(\zeta\eta)^2=\beta}(\zeta\eta)^{-L}Q_{\zeta\eta}(2z-L).
\]
Choose \(\beta\) from the reference spectrum raised to the fourth power. The left multiplicity is at least one. The paper sets \(z=0\). Set \(z=L/2\) instead. Every phase has modulus one, and the same exponential moment bounds every \(Q(0)\) independently of \(L\). Half-integral \(z\) is allowed because this is a polynomial identity. Equivalently, compare the constant coefficient in the variable \(g\) on its parity class.

## Limits

Constants depend on peripheral ranks, nilpotent orders, projection and nilpotent norms, and word moments. The convergence hypothesis is at each fixed \(L\). No uniform convergence rate follows. Different offsets need not admit a common evaluation. Traces alone do not bound nonnormal powers. For example \(\left(\begin{smallmatrix}1&M\\0&1\end{smallmatrix}\right)^n\) has trace two and off-diagonal entry \(nM\).

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. In a signed expansion of a twisted transfer comparison, extract a common exterior coefficient before bounding a central defect. Reject it if only a ratio along selected lengths is known, if the end sums grow with the cutoff, or if taking infinite exterior length discards the finite-box excitation sum. Ordinary positive Wilson transfer alone needs no such extraction.
