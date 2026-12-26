---
name: Recentered excitation tails after state-dependent pruning
does: Turn overlap-weighted tail bounds for individual product tests into uniform tails for unions of retained gates.
use_when: Only a single evolving state matters and overlapping many local tests at once may have negligible probability.
kind: concentration
field: Quantum circuit complexity
status: proved
checked: Codex checked the recentering count, probability factor and telescoping bound by hand. No full exponent audit of tail transport.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Regular-trajectories-pruning-and-quantum-parity-September-24-2026/paper.pdf §§4–6, especially §6 on retained layers
found: 2026-12-22
---

## Statement

**PROVED.** Consider sequences on \(m\to\infty\) qubits, a bounded number \(t\) of layers of one-site unitaries or disjoint nonempty product reflections \(I-2P_g\), and a normalized product input. At each reflection layer use the actual state \(\psi\) of the already pruned prefix and keep exactly \(q_g=\|P_g\psi\|^2\ge m^{-6}\). The output differs from the unpruned vector by at most \(2t m^{-2}\). At every retained layer, before or after its action, any set \(S\) of at most \(m^b\) retained gates satisfies
\[
 \|[H_S\ge m^h]\psi\|\le e^{-m^p}
\]
eventually for each fixed \(0\le b<h<1,\ 0<p<h\). Here \(P_g\) fixes one pure state on each tested qubit, \(H_g\) sums the one-site complementary projections and \(H_S=\sum_{g\in S}H_g\).

## Why it works

**PROVED** input. For output \(\psi\) of a prefix already satisfying these tails, every product test \(B\) has \(q_B\|[H_B\ge m^h]\psi\|\le e^{-m^p}\) for \(0<p<h<1\), uniformly in \(B\). The paper propagates low-degree errors on the particular trajectory, filters a tail on the projected trajectory, then moves the zero-count approximation across a scalar product to the side with controlled spectrum. Backward induction on suffixes permits projection insertion. Projecting back through the rank-one initial state gives exactly \(q_B\psi\).

**CHECKED** closing step. For retained gates this gives \(E H_g\le m^{h_0}+m^{13}e^{-2m^{p_0}}\le m^\epsilon\) eventually for \(0<p_0<h_0<\epsilon\). Choose \(b+2\epsilon<h\). In the simultaneous product basis at least half the mass has weight \(\le R=2m^{b+\epsilon}\). There are at most \((\lfloor R\rfloor+1)m^{\lfloor R\rfloor}\) such outcomes. Some outcome thus has probability at least \(e^{-m^{b+2\epsilon}}\). Recenter the product test on that outcome. Its count differs by at most \(R\). Apply the uniform overlap estimate with \(\max(p,b+2\epsilon)<p'<h'<h\), then divide by this probability. No site independence enters. Deleted reflections cost \(2\sqrt{q_g}<2m^{-3}\) each on the prefix state. Within a layer they commute. Telescope over at most \(m\) gates per layer.

## Limits

**CHECKED.** The probability of the joint all-success outcome could be zero. A test chosen after inspecting the state needs a uniform estimate over all recenterings. The conclusion concerns one input vector. It gives no operator norm pruning guarantee. I did not independently verify all choices of the two polynomial filters.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Recenter a joint spin-label test on a likely low-defect configuration. Kill the attempt if magnetic degeneracy makes the logarithm of the number of outcomes larger than the attainable tail exponent. A vacuum-only estimate would still miss thermal multiplicity.
- **ARGUED · Constant-depth state preparation (2026-12-22), open.** Look for two distant product outcomes of appreciable weight in target states with arbitrary discarded garbage.
