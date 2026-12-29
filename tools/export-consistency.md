---
name: Independent reconstruction of export metadata
does: Separate inconsistent declaration records from failure to check a proof term.
use_when: A verifier consumes a formal export with derived fields that its kernel may ignore.
kind: computation-to-proof
field: Proof assistant validation
status: tested-only
checked: CHECKED the simple constructor rule and the reported distinction between edits and files by inspection.
source: https://doi.org/10.5281/zenodo.25651912 pp. 3–7, Figs. 3, 5–6 and Methods
found: 2026-12-26
---

## Statement

CITED protocol. Fix a supported declaration grammar and a canonical field function \(F(D)\) computed from types and declaration order alone. For a record \((D,m)\) check \(F(D)=m\) separately from kernel acceptance. For example, on an ordinary constructor telescope with \(p\) leading parameters and \(d\ge p\) displayed argument binders, the field count is \(d-p\). Count binders before the result type, including implicit arguments. Return undecided outside the implemented grammar. Require a baseline that passes both stages.

## Why it works

CHECKED. For fixed \(D\), any edit changing an exactly reconstructed field necessarily breaks equality. Compare the two stages separately on prespecified inconsistent examples and semantics-preserving controls. Group repeated observations by declaration, field and edit. The paper's 37 accepted files in one class reduce to three distinct changes. The experiment measures which contract was enforced.

## Limits

A coordinated change to both inputs can pass. A decline, panic, malformed file and mathematical rejection have different meanings. Agreement cannot establish soundness. Neither the reported suite nor its repairs were replayed. This audits representation, distinct from testing a weakened specification.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, untested as an audit only. If transferring an exported gap proof, compare the declaration inventory and types with the intended consumer before replay. Discard the audit if its expected values come from the same metadata. No estimate follows.
