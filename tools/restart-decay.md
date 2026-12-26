---
name: Decay from occupation tightness and a rebound bound
does: Uniform control of large excursions and of time spent above small fractions gives exponential decay of a fractional moment.
use_when: There is a useful random clock but no generator or Markov description yet.
kind: decay-and-gaps
field: Random interfaces and stochastic processes
status: proved
checked: Codex, derived the block constant and a counterexample to dropping restart uniformity by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Thermal-FK-Ising-interfaces-and-massive-SLE-October-5-2026/paper.pdf §4 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Thermal-FK-Ising-interfaces-and-massive-SLE-October-5-2026/build/sections/energy.tex#L298
found: 2026-12-22
---

## Statement

**PROVED** (probabilistic step). Let \(X_s\) be nonnegative, adapted and continuous while positive, absorbed at zero, with first downcrossings stopping times. At every live stopping time \(\sigma\) write \(R_u=X_{\sigma+u}/X_\sigma\). Assume uniformly given the past
\[
 P(\sup_{u\ge0}R_u>t\mid\mathcal F_\sigma)\le Kt^{-a}\quad(t\ge1),\qquad
 P\left(\int_0^\infty R_u^2du>L\mid\mathcal F_\sigma\right)\le h(L)\to0,
\]
where \(a>0\), \(K<\infty\), \(h\) deterministic. For \(0<p<\min(1/4,a/4)\) there are \(C,b>0\) independent of the restart with
\(\mathbb E[R_u^p\mid\mathcal F_\sigma]\le Ce^{-bu}\) and \(\mathbb E[(\sup R)^{2p}\mid\mathcal F_\sigma]\le C\). Discrete time works with sums and first drops to **at most** the threshold.

## Why it works

**CHECKED.** Tail integration gives \(M=1+2pK/(a-2p)\) for the higher moment. Choose \(\alpha>0\) with \(\lambda=2^{-p}+\sqrt{2M\alpha}<1\), then \(\rho<1/2\) with \(K(2\rho)^a\le\alpha\), \(L\) with \(h(L)\le\alpha\), and \(H>L/\rho^2\). Unless the occupation budget fails, the process dies or drops to \(\rho\) by \(H\). Restart there. Its chance of ever rebounding above half the original value is at most \(\alpha\). Cauchy–Schwarz on the combined exception gives the contraction \(\lambda\). Iterate conditionally with \(b=-\log\lambda/H\) and pay \(\sqrt M/\lambda\) for the last partial block.

The paper uses \(X=\sin\arg v\) for a point in the moving chart, with \(ds=dt/|v|^2\). To pay a negative power of the running minimum, bin the minimum at \(2^{-k}X_0\). The \(2p\) moment in the bin is bounded by both \(CM' X_0^{2p}2^{-2pk}\) by restarting there and \(CX_0^p e^{-bs}\) since \(X\le1\). Their geometric mean permits a factor \(2^{\epsilon k}e^{2\epsilon s}\) for \(\epsilon<\min(p,b/4)\). Here \(M'\) is a fixed tail constant.

## Limits

This proves decay in the chosen clock. Conversion to physical time is extra. **CHECKED.** \(X_s=(1+s)^{-1}\) satisfies both bounds at time zero yet its restarted occupation is \(1+\sigma\). No uniform decay follows from the initial tests. I did not reprove the paper's avoidance estimates giving the two premises.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** For a nonnegative normalized defect exposed by blocks, seek occupation control and a maximal inequality under the actual conditional law. Check a long plateau in a fixed physical range first. For the deterministic dyadic box defect a direct budget already forces a small box by counting, so applying the lemma to that sequence adds no estimate. A random proxy needs a uniform comparison back to the trace.
- **ARGUED · Three-dimensional loop-erased walk exponents (2026-12-22), untested.** Try a normalized separation observable at annular restarts. Check whether near-colliding entrances have uniform rebound tails.
