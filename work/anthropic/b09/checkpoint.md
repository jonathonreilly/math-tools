# Reading checkpoint

Source revision a9d52cd52f439085d5bcb306a8c318cd258878e9. The supplied library, research record and list were read only. All 26 listings have dispositions in [coverage](../../../coverage/anthropic.md). Read mathematical arguments from 197–220 and the general probability argument in 222. Only the overview of 221 was considered. The 31 tool files include two same-name revisions. No downloads were run as code.

## Evidence

- Source hashes and sizes are recorded in pdfs.log, pilot.log, summaries.log and table.log. The remaining two overview hashes are in validate.log.
- [Checks.lean](Checks.lean), [Pair.lean](Pair.lean) and [Winding.lean](Winding.lean) ran separately with Lean 4.37.1, -j1 -M640 -T1800000. Final kernel reports are algebra.log, pair.log and winding2.log. Only local mathematical steps are formal.
- [validate.py](../../../work/anthropic/b09/validate.py) uses the supplied library's read function without invoking the index builder. It checks source digests, the TSV rows, file links, the task index, front matter, counts and the axiom reports. The library directory is its sole argument.

## Failed attempts

The recursive source tree response was truncated. The listed source directories and file paths gave the needed material. Initial Python downloads failed certificate verification, as recorded in downloads.log. New requests used the verified system CA bundle. The timing utility could not query the kernel clock in initial.log. Subsequent runs recorded child resource usage directly. Two discarded intermediate Lean runs failed, one on normalization of a zero sum in expanded.log and one on a natural-number coercion in winding.log. The final sources correct these by rewriting the zero sum and using an explicit dimension recurrence. The earlier logs are excluded from the success counts.

## Open question

The [conditional sign test](wilson-test.md) fails as a pressure criterion. [Commutator contraction](../../../tools/staple-commutator.md) survives separate endpoint data. [Straight-line summation](../../../tools/line-holonomy.md) controls the change from gauge projection, with an obstruction for invariant characters. The open step is to estimate the complete excited invariant trace uniformly in the physical box. Next test the singular values of the actual boundary insertion, with weights, before applying the alternating-list estimate. No full source-project replay, invariant trace estimate or mass-gap proof is claimed.
