---
name: Finite lookup laws for irregular stopping boundaries
does: Local ordered replacements and weak convergence approximate all bounded target observables by one finite table.
use_when: The revealed boundary has no deterministic complexity bound and the target test changes with the mesh.
kind: local-to-global
field: Critical planar Ising interfaces
status: proved
checked: CHECKED by Codex — derived the transfer with a sharper normalized-weight bound and checked the exceptional probability. Did not verify slit convergence or the lattice incidence construction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Buffered-comparison-and-stopping-band-resolution-in-critical-Ising-September-23-2026/build/sections/regularization.tex#L27-L95 §8, ordered replacement | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Buffered-comparison-and-stopping-band-resolution-in-critical-Ising-September-23-2026/build/sections/regularization.tex#L502-L665 §8, wall change and plugs | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Buffered-comparison-and-stopping-band-resolution-in-critical-Ising-September-23-2026/build/sections/descriptors.tex#L10-L137 §9, descriptor construction
found: 2026-12-22
---

## Statement

**PROVED, abstract form.** For meshes \(\delta\downarrow0\) let \(T_\delta\) be a stopping transcript and \(X_\delta=X(T_\delta)\) in a separable metric space, converging in distribution to a law \(\mu\). Let \(P_t\) be the conditional law of a target given transcript \(t\). Fix \(C>0\). For almost every limiting datum, for each \(\eta>0\), assume there is an open neighborhood and a mesh threshold such that for *every* realizable transcript in that neighborhood below the threshold there are two successive pin insertions with laws \(P_t^+,Q_\delta\). The last law is independent of the transcript there. Assume a real test with means \(m_0,m_+,m_f\) under the three continuations gives
\[
 d_{\rm TV}(P_t,P_t^+)+d_{\rm TV}(P_t^+,Q_\delta)
 \le C(2m_+-m_0-m_f),\quad m_+\ge\max(m_0,m_f),
\]
and all three means lie in one interval of length \(\le\eta/(2C)\). TV is the supremum over events.

For any \(\epsilon>0\) a fixed finite partition of the data into continuity sets has an exceptional cell of probability at most \(\epsilon\) for all sufficiently small meshes. On each other cell one law \(Q_{i,\delta}\) approximates the target uniformly to TV error \(\eta\). For every \(|f_\delta|\le H\), use its means under these laws and an arbitrary value in \([-H,H]\) on the exceptional cell. Under any transcript law whose datum has probability density \(\le B\) relative to the reference datum, the squared error in predicting the **reference continuation** \(P_t f_\delta\) has expectation at most \(4H^2(\eta^2+B\epsilon)\), assuming the same realizable transcripts.

## Why it works

**PROVED.** In the Ising construction the stopping rule exposes a facing signed boundary. Plug neighborhoods of slit roots and tips identically for all three laws to prevent leakage between displaced sides. Each plug with remote likelihood in \([e^{-b},e^b]\) costs at most \((e^b-1)\|M\|_2\) for the test \(M\). Upper and lower regular outlines bracket the plugged means. Choose the plugs small, then the outlines close enough that their convergent means differ little, then the neighborhood and mesh. Inserting plus pins first makes both comparisons ordered even when the completed contour has mixed signs. Cut transmission bounds each TV error by the corresponding mean difference.

**CHECKED.** Cover the good data by balls inside the neighborhoods with null boundary mass. Such radii exist since disjoint spheres of positive mass are countable. Take a countable subcover, then a finite union of mass above \(1-\epsilon/2\). Assign overlaps to the first ball. Weak convergence controls these finitely many bins. Squared errors are at most \(4H^2\eta^2\) on good bins and \(4H^2\) elsewhere.

## Limits

**CHECKED.** If the distant wall changes, first include an intermediate contour in the joint target. A common reweighting \(1\le w\le K\) on that contour multiplies the TV bound by at most \(K\) (the paper uses \(2K\)). For event \(A\) and \(a=Q(w1_A)/Qw\), subtract the two normalized probabilities as \((P-Q)[w(1_A-a)]/Pw\). The bracket has oscillation at most \(K\). Use a fresh table for this wall. A small error for the old target alone need not control the joint law. No mesh-independent bound on the table size as \(\eta\downarrow0\) follows.

## Tried on

- **ARGUED · SU(2) (2026-12-22), untested.** Try to compress a boundary law using finitely many holonomy measurements and a gauge-invariant collar. Two admissible traces in every proposed small cell with persistent TV separation refute that descriptor. Pointwise convergence for each fixed loop would not justify the table. It would still describe normalized laws only.
