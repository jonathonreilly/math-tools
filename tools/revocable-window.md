---
name: Revocable decisions in a streaming constraint window
does: Retain messages across overlapping windows and retry the previous round on an irrevocable parity violation.
use_when: A candidate solver oscillates near an incomplete boundary but earlier variables can still be unfrozen.
kind: computation-to-proof
field: Quantum error correction
status: tested-only
checked: Codex checked the retirement invariant by induction only. No decoder or performance replication.
source: https://arxiv.org/pdf/2612.41187v1, §§4.1–5.1, PDF pp. 4–5, evaluation §6
found: 2026-12-26
---

## Statement

ARGUED and tested only. Given binary parity equations arriving in rounds, a known incidence horizon for each variable, revisable decisions and a belief-propagation solver, take windows of \(W\) rounds and commit the oldest \(1\le C<W\). Stop an attempt as soon as the hard assignment satisfies the core, subject to an iteration limit. Freeze variables whose last incident check reaches the boundary, fold their bits into remaining right sides and reject any proposal that would leave a fully frozen check false. Keep messages and posteriors on overlapping rounds after success. For an invalid proposal reopen the preceding committed round if available, restore priors and candidates, clear messages, reshuffle layers and try once to commit both portions. Report failure on exhaustion. At final readout require every remaining check to pass, again with one retry.

## Why it works

CHECKED after folding a bit, XOR it into each incident right side precisely when its value is one. The reduced system is equivalent conditional on frozen values. A retiring false equation becomes 0 = 1. A rollback must undo those folds and restore the affected checks. Induction therefore certifies syndrome consistency of a successful final output, assuming the complete check history and correct rollback. Deferring buffer satisfaction prevents incomplete future data from dictating the current stopping time.

## Limits

A consistent syndrome can still encode a logical error. A one-round rollback cannot repair older decisions. New constraints on released variables, irreversible use of corrections, or stale messages after a changed commit defeat the intended schedule. No bound on optimality or convergence.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no proof use. It could schedule a finite search for local identities, but all candidate identities would need exact verification, including the buffer.
