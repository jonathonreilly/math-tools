---
name: Classical transcript lifting for a single interaction
does: Transfer uniform statistical and linear bounds for deterministic response rules to a quantum participant exchanging only classical messages.
use_when: The participant has quantum memory but the experiment sees one bounded classical transcript and never rewinds it.
kind: comparison
field: Quantum information
status: proved
checked: CHECKED by Codex by factoring transcript probabilities and identifying the independence requirement.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000012-pq-zcash/12-quantum-proofs.md#the-one-run-lift §12, one-run lift, lines 93–114
found: 2026-12-22
---

## Statement

**PROVED.** In finite classical interactive experiments with bounded lengths and numbers of messages, consider the same participant in each experiment. It may have finite quantum memory, initialized independently of the experiment's private randomness. All communication, including final output, is classical. Include in the transcript all visible history, roles and stopping information. For one fresh run there is one probability distribution on deterministic history-to-message tables, common to all classical partners, reproducing the joint law of transcript and partner coins. Hence linear inequalities valid for every table, statistical distance bounds between experiments uniform over tables, and couplings agreeing until a transcript-and-coins flag transfer. A reduction may use the participant once from its start and inspect only this interface.

## Why it works

**CHECKED.** Along a fixed history the participant's unnormalized state is obtained by composing its local outcome maps with the specified incoming messages. The partner's conditional likelihood contributes only a scalar. After normalization the next response law is independent of the partner. Fill every table position independently with this law, choosing arbitrarily on locally impossible histories. Multiplying along any one path reproduces its probability. Average inequalities with the same weights, using convexity for distance. The exponentially large table is only a proof device.

## Limits

Two related runs on the same private state, a coherent interface, shared initial randomness or conditioning on hidden measurements invalidate the argument. Complexity bounds for a classical participant do not automatically transfer. For a computational hypothesis one must bound the actual composed quantum process.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use. A Euclidean field record available through classical tests need not determine a full transfer operator. Requiring a quantum state to be passed between slices already leaves this setting.
