---
name: First disagreement across iterated block codes
does: Exclude strict prefix decoding at every nonzero limit ordinal even for an encoder with unrestricted lookahead.
use_when: A compatibility argument would recover the next symbol from a shorter common record.
kind: logic
field: Set theory and forcing
status: proved
checked: Codex checked cardinal arithmetic, the least differing coordinate and the successor label condition by hand.
source: https://hexagonmath.org/2612.07521v1 Lemma 2.1, pp. 4–5 and §4, pp. 6–7
found: 2026-12-27
---

## Statement

**PROVED** Suppose κ is uncountable with κ^{<κ} = κ. No f from κ^κ to itself has the following property for every nonzero limit δ < κ and all x,y. Agreement of f(x), f(y) below δ implies x(δ) = y(δ). **CHECKED** The coding proof only needs κ^ω = κ for an infinite uncountable cardinal.

## Why it works

**CHECKED** Inject countable strings into κ. Let z(v) store at each such δ the code of the string v(δ+n), n < ω, and zero elsewhere. Starting at any v₀ iterate v_{i+1} = f(z(v_i)). There are only κ arrays of the first ω symbols of all rows, and at least 2^κ starts. Collide two distinct starts. The first ordinal of disagreement over *all* rows is δ+k for a nonzero limit δ and finite k. In the row after any disagreeing row the prefixes below δ match. Decoding forces equality of the entire block at δ in the preceding row, a contradiction.

**PROVED** In the forcing application choose one cover colour per condition along each decreasing chain indexed by x. A common bound for distinct chains through all stages below δ must have a common prefix label of successor length ≥ δ, hence > δ. Thus agreement of colours would decode x(δ).

## Limits

**CHECKED** Admitting length δ itself destroys the extra symbol. The iteration also needs the full domain or closure under the encoder and block map with enough starts. The separate comparison with other colouring orders was not checked.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use identified. The cutoff sequence has countably many stages and no internal nonzero limit index. Replacing κ by ω makes the conclusion false.
