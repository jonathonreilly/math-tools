---
name: Selecting a transfer amplitude through collisions of residues
does: Identify the coefficient seen by two boundary states even if other residue branches coalesce or their weights have poles.
use_when: A solvable trace exists generically but the physical boundary twists differ from the bulk and repeated powers are needed.
kind: algebraic
field: Integrable models and analytic perturbation theory
status: proved
checked: Codex checked the jet support argument, the end convolution and pole comparison. Properness, fusion identities and root isolation in this model are unverified.
source: 237.13 finite jets https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cap-selected-amplitudes-and-triangle-chords-for-honeycomb-walks-September-26-2026/build/sections/common-twist.tex#L453-L519 · 237.13 removing auxiliary pairs https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cap-selected-amplitudes-and-triangle-chords-for-honeycomb-walks-September-26-2026/build/sections/repeated-moments.tex#L210-L233 · 237.13 isolated term and cap selection https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cap-selected-amplitudes-and-triangle-chords-for-honeycomb-walks-September-26-2026/build/sections/physical-amplitude.tex#L116-L305
found: 2026-12-22
---

## Statement

**PROVED** (abstract selection step). Fix the matrix size. Let \(G_h\) satisfy
\[
 G_h=C_h+\sum_{a+b\le h}E_b^+Z_{h-a-b}E_a^-,
 \quad Z_m=d\lambda^m+O(\gamma^m),
 \quad |C_m|+|E_m^+|+|E_m^-|\le K\gamma^m,
 \quad 0<\gamma<|\lambda|.
\]
Then for any \(\gamma<\beta<|\lambda|\),
\(G_h=c\lambda^h+O(\beta^h)\) where
\(c=dE^+(1/\lambda)E^-(1/\lambda)\) and \(E^\pm(z)=\sum E_j^\pm z^j\).
If for all sufficiently large \(h\) one also has a finite sum of polynomials in \(h\) times exponential bases with an isolated term \(aF^h,\ a\ne0,\ |F|>\beta\), then \(F=\lambda,\ a=c\). Isolation is after combining equal bases.

**PROVED** The second expansion can come from \(\tau(B^h)\) for a Laurent polynomial \(B\). Suppose a finite sum of weighted root evaluations on generic fibers is holomorphic at specialization for every Laurent polynomial test. Assume after finite ramification each branch extends holomorphically to a torus point and its weight is meromorphic of pole order at most \(M\). Then the specialized functional is a sum of jets of order at most \(M\). If \(\tau(cf)=0\) for every test \(f\), every surviving support point is a zero of \(c\).

## Why it works

**CHECKED** Take the constant term on each ramified branch. A test vanishing to order \(M+1\) contributes zero. Comaximal powers of distinct maximal ideals allow independent jets, and a nonvanishing multiplier is invertible on its local jet space. Derivatives of \(B^h\) give polynomial factors in \(h\), with zero bases gone for \(h>M\). Generating the first expansion in \(z\) leaves only one possible pole inside \(|z|<1/\beta\). The isolated term forces it and fixes its coefficient.

**PROVED** In 237.13 the first and last empty cuts split off the end words. Marked cap arches can be consumed only once, so at most \(N\) exceptional rows contribute a polynomial factor \(O_N((h+1)^N)\) against the smaller nonempty-block rate. To supply arbitrary powers introduce a pair of extra sites per distinct row argument, fuse away the pair on both sides and then continue to repeated arguments. The generic ordinary branch contributes a root weight over a Jacobian. Normalizing by the vacuum value cancels its common factor before continuation to the physical twists.

## Limits

The identities must hold for all powers on the generic locus. Jet support does not determine derivative weights. For example \((f(1+s)-f(1-s))/(2s)\) retains a derivative despite identical limiting points. A fixed-width gap need not be uniform and \(c\) can vanish without the isolated term.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested as a diagnostic. Given a proposed boundary state, compress the transfer to its orthogonal complement. Check the entire compressed trace at physical time and whether the boundary state misses a neutral low mode. A single large overlap gives no count of dark modes. See the rectangular test in coverage.md.
