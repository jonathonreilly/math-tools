---
name: Zero-reply labels for safe deletion
does: Reduce a two-stage deletion protocol on arbitrary tables to certificates on singleton rows.
use_when: A decoder can inspect some entries but must leave a witness whenever one exists.
kind: comparison
field: Advice complexity
status: proved
checked: CHECKED both transcript transformations by hand including adaptive interleaving.
source: https://doi.org/10.5281/zenodo.25651056 §2, Lemma 1
found: 2026-12-26
---

## Statement

PROVED. Fix \(r\ge1\) binary rows, each partitioned into \(m\ge2\) blocks of size \(B\). A deterministic encoder has \(A\) probes in total and at most \(M\) messages. A decoder given that message and a requested row can probe \(T<B\) cells of that row and must discard a block leaving at least one mark if any existed. Put \(d=B-T\). Feasibility is equivalent to an encoder with the same budget on rows containing at most one mark each, selecting a public word from a list of size at most \(M\). Each letter is a \(d\)-subset of one block. In each row either a hit was found outside its letter, or no hit was found and every cell of its letter was probed. The equivalence holds for adaptive or fixed encoder probes.

## Why it works

CHECKED. Run each message's decoder on zero answers and take unread cells of its discarded block. A missed unread letter cell could be made the unique mark preserving the entire adaptive transcript. A found singleton in the letter also defeats that zero path. Conversely simulate sparse rows by retaining the first hit and suppressing subsequent fresh hits, remembering repeated answers. In the nominated block read its \(T\) other cells. On a hit discard a different block. On a miss the nominated block is empty or a known mark elsewhere survives.

## Limits

This requires zero error, one requested row, the same public list on every table and at least two blocks. It gives no efficiency guarantee for finding the list.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. Dropping all but one excitation changes a trace even when existence of an excitation survives.
