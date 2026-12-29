---
name: Extending derivatives with small test pairings
does: Enforce an exact derivative constraint while keeping all its coordinate pairings against a feature family small.
use_when: A low-energy auxiliary feature can encode a strong derivative profile and errors are measured against selected vectors.
kind: construction
field: Metric embedding theory
status: proved
checked: CHECKED by Codex — reconstructed the correction with a general residual tolerance and recomputed the cutoff errors. The direction net proof was not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Near-square-root-logarithmic-integrality-gaps-for-uniform-sparsest-cut-September-24-2026/Near-square-root-logarithmic-integrality-gaps-for-uniform-sparsest-cut-September-24-2026.pdf §§2–3, direction estimates, common kernel and chart derivative lemma
found: 2026-12-26
---

## Statement

**PROVED in the Gaussian setting below. CHECKED parameter form.** Let \(p\) be a differentiable map from a domain of \(\mathbb R^m\) to a real Hilbert space. For \(J:\mathbb R^m\to\mathbb R^N\) with left inverse \(L\), suppose \(\max_i\|Le_i\|\le c\). Let \(A_0(\theta):\mathbb R^N\to\mathcal H\) satisfy on the set of tested \(\theta,\eta\)
\[
 |\langle A_0(\theta)e_i,p(\eta)\rangle|\le b_0,\qquad
 \|(Dp(\theta)-A_0(\theta)J)^*p(\eta)\|\le b_1 .
\]
Then \(A=A_0+(Dp-A_0J)L\) satisfies \(AJ=Dp\) everywhere and the coordinate bound with \(b_0+cb_1\). No small operator norm on the residual is required.

**PROVED example.** For sufficiently large \(m\) use \(S=m^3,\ N=m^6\) and vectors \(g_{si}\) of norm at most \(2\sqrt m\). In each chart assume \(N^{-1}\sum_i g_{si}g_{si}^T\) has spectrum in \([1/2,2]\) and
\[
 \sup_{|w|\le m^{42}}\left|N^{-1}\sum_i g_{si}\sin(g_{si}\cdot w)-w e^{-|w|^2/2}\right|\le2/\sqrt m .
\]
Take \(J_s\) with rows \(g_{si}^T/\sqrt m\). There is a common smooth \(p\) whose squared distances on the ball of radius \(3\sqrt m\) differ from \(\sqrt{2\pi m}|\theta-\eta|\) by at most \(m^{-37}\), and extensions \(A_sJ_s=Dp\) with every coordinate pairing \(O(m\log m/N)\). The norms of \(p,Dp,D^2p,A_s,DA_s\) are at most \(m^{300}\). The direction family is supplied by §2 and its appendix.

## Why it works

**CHECKED.** Take \(a=m^{-40}, b=m^{40}, \varepsilon=m^{-200}\), \(E(t)=(\cos t,\sin t)\). Use the orthogonal sum of

- \(m^{1/4}E(g\cdot\theta/\sigma)\) under standard Gaussian \(g\) and Lebesgue \(d\sigma\) on \([a,b]\),
- one block \(\sqrt\varepsilon E(g_{si}\cdot\theta/\sigma)\) for each \(s,i\), with measure \(d\sigma/\sigma\).

The full Gaussian integral gives the stated constant by integration by parts in \(2\int_0^\infty(1-e^{-1/(2t^2)})dt\). Cutting it off and adding the weak blocks costs at most \(2\sqrt m\,a+36m^{3/2}/b+4\varepsilon SN\log(b/a)\).

For chart \(s\) put \(A_0e_i=(m/N)\varepsilon^{-1/2}E'(g_{si}\cdot\theta/\sigma)\) in its own block alone. The two reciprocal amplitudes cancel in pairings, giving \(b_0\le(m/N)\log(b/a)\). Differentiate the Gaussian kernel in the first argument. With \(w=(\eta-\theta)/\sigma\) one gets \(\sqrt m\int w e^{-|w|^2/2}d\sigma/\sigma\). The pairing for \(A_0J_s\) replaces that integrand by the empirical average. Thus \(b_1\le2\log(b/a)+2\varepsilon SN\sqrt m/a\). Take \(L=(J_s^TJ_s)^{-1}J_s^T\), so \(c\le4m/N\). Multiplying the correction by \(J_s\) verifies exactness. The coarse norm bounds follow by differentiating at most twice, costing at most \(1/a\) and a Gaussian moment or a direction norm per derivative, and using \(\|I-J_sL\|\le1\).

## Limits

A small pairing is a weak guarantee. Displacements must be small enough to absorb terms quadratic in the large extension norms. The source rounds on mesh \(m^{-2000}\), then uses [angle repair](angle-repair.md) and [many charts](many-chart-gradients.md). Sending \(\varepsilon\) to zero first destroys the construction.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), failed for unrestricted states.** For a test family equal to the unit sphere the pairing bound already is an operator norm bound. An auxiliary feature of vanishing weight has no free action on a fixed physical kernel. Identify a smaller test family with a uniform reconstruction theorem first.
- **ARGUED — Optimal distortion for negative-type metrics into \(L_1\) (2026-12-26), open.** Try to shorten the scale interval by a different kernel while retaining the uniform derivative approximation. Test the smallest required edge against the cutoff error.
