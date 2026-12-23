---
name: Uniform factorization across auxiliary models
does: Turn a potentially vacuous dependence claim into cross-model equalities and exhibit a two-run witness to failure.
use_when: The recorded data may identify the hidden input for each fixed model, making a separate factorization per model automatic.
kind: logic
field: Formal verification
status: proved
checked: CHECKED by Codex by a fiber argument and a two-model counterexample, also checked in Lean (work/Checks.lean). The application contracts were not replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000003-fast-mlkem-mldsa/SOUNDNESS.md#assembly-targets Assembly targets, lines 94–109 | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000003-fast-mlkem-mldsa/README.md#verification Verification
found: 2026-12-22
---

## Statement

**PROVED** in 000003 for the source's trace contracts. **CHECKED** general criterion. Let \(I\) be any set of auxiliary models, \(X_i\) the admissible runs including all allowed realizations in model \(i\), \(p_i:X_i\to Y\) the permitted data, \(t_i:X_i\to Z\) the output, \(Z\ne\varnothing\). A single \(g:Y\to Z\) satisfies \(t_i=g\circ p_i\) for every \(i\) iff
\[
 p_i(x)=p_j(y)\ \Longrightarrow\ t_i(x)=t_j(y)
 \quad\text{for every }i,j\in I,\ x\in X_i,\ y\in X_j .
\]
Separately prove that each intended model has admissible realizations. In the source the map must be fixed before the internal function and its implementations, and the real implementation must satisfy its contract.

## Why it works

On the disjoint union, define \(g\) on each occupied fiber by its unique output and elsewhere by a default. The other direction is substitution. **CHECKED** counterexample to swapping the quantifiers. For bits \(p_i(x)=x\oplus i,\ t_i(x)=x\), each \(p_i\) is invertible. Yet both \((0,0)\) and \((1,1)\) report zero and have different outputs. Making an internal function arbitrary creates collisions that a fixed instance can conceal.

## Limits

This is a contract design, with a standard factorization proof. It gives neither a computable factor nor regularity of that factor. Putting the model identifier in the permitted data loses the cross-model check. Laws that exclude relevant realizations can still make the condition vacuous.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, diagnostic only.** For an exact closure of blocking on a few summaries, seek two admissible actions with identical summaries and different blocked outputs. For an error tolerance \(\epsilon\), a separation above \(2\epsilon\) refutes uniform reconstruction in a metric. An enlarged model class can refute a proposed class-wide argument only. It cannot disprove the Wilson estimate.
