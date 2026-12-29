---
name: Recovering pairs via a large filter or an entropy bound
does: Reduce a set-family product to a cancellative subproblem or a sum of coordinate costs.
use_when: An observed set difference identifies one of two inputs but leaves many choices for the other.
kind: counting
field: Extremal set theory
status: proved
checked: CHECKED injectivity of the restriction and the entropy averaging step by hand.
source: https://doi.org/10.5281/zenodo.25651175 pp. 7–9, Lemma 2.8, Propositions 2.9–2.10, following Mond–Souza–Versteegen
found: 2026-12-26
---

## Statement

PROVED following prior work. Let nonempty families \(\mathcal A,\mathcal B\) of \(k\)-subsets of \([n]\) be recovering, meaning \(A\setminus B\) determines \(A\), and \(B\setminus A\) determines \(B\), across all pairs. Let \(a_i,b_i\) be uniform inclusion probabilities and \(H\) binary entropy in nats. Fix \(\theta>0\). For \(C\in\mathcal A,\ S=C\setminus B,\ P\subseteq S\), form
\[
 U=\{A'\setminus C:A'\in\mathcal A,\ A'\cap S=P\},\quad
 V=\{B'\setminus C:B'\in\mathcal B,\ C\setminus B'=S\}.
\]
The pair on \([n]\setminus C\) is cancellative (fixing the other member, each difference map is injective). Either some \(|U||V|>\theta^{-k}|\mathcal A||\mathcal B|\), or
\[
 \log|\mathcal A|\le\sum_i[a_i(1-b_i)H(a_i)+H(a_i(1-b_i))-a_i\log\theta].
\]
Run the same alternative in reverse for the other side.

## Why it works

CHECKED. On the first filter equality outside \(C\) gives equality after deleting the witness \(B\), since the surviving part inside \(C\) is \(P\). On the second, membership on \(C\) is fixed. The same restoration proves cancellation. A largest \(P\)-fiber has relative mass at least \(\exp(-\sum_{i\in S}H(a_i))\). Under independent uniform draws the probability \(w(S)\) is \(|V|/(|\mathcal A||\mathcal B|)\) because \(S\) fixes \(C\). Combine with the product cap, then average \(-\log w(S)\) and bound by coordinate entropies.

## Limits

The first alternative needs an independent cancellative bound. For reduction to uniform pairs use the product with the swapped pair and take powers. Both sides have identical slice counts, so a common slice costs at most a squared linear factor against exponential growth. This relies on closure under products and restrictions. No full Lean replay.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. A slab boundary does not determine the entire half-configuration.
- Simonyi's sandglass conjecture (2026-12-26). PROVED application to the weaker bound in the paper. ARGUED, open for base two. Test slack in the coordinate entropy inequality on correlated differences before refining numerical constants.
