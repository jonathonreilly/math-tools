# Reading checkpoint

2026-12-28 · Completed locally. Coverage has all 25 versions in input order, the task index and three follow-up tests. The 42 cards include one improvement under the existing name slice-affinity.md. The read-only library index contained 3435 names. Input and record files remain outside the changes.

## Source revisions

Per-article source archive hashes are in sources.log by last two digits before the version. All entries are v1 except 09636v2. The official Clay statement is jw/paper.pdf. Snapshot SHA-256 values follow.

- papers.tsv 61314337321c5a8f420354ebd0a8401282e6a5fcdd847d6f557e5668d814969a
- paper.pdf 3558403ca14c11e382f73a09e548222708540bfdf478cf96aa11c52d43e23e09
- cmtev-skeleton-r1.md a17b34c61128716e9fe501053c3e53e0855f4e176e64c3c06618405097061267
- gap-obstruction-inventory.md 7065e0906e0226a052592231f0b9c1a9b65566baf22d9381c8104753cf660c34
- TEMPLATE.md d2b2311daee0873bea7d87ab9606847ee8bae1ea110f971bb3be353b4bc6d152
- INDEX.md 46fea151a4843adf2ca3222e13279ad5041924ac5d30b7a4cf46888ba149313f
- lib.py 2a25352f03ee349d8e827a9dbbb5681b4a793bcce8ec9b8bdfa0b73a4f4ab699
- slice-affinity.md 52a3b573758ccd137fc1cc3051e74e84b180d3d79c393b97100d458b63c9ee1e

## Recovery and verification

The web viewer failed. Local verified HTTPS downloads provided the papers. Python's initial certificate error is in inventory.log and the curl recovery is in fetch.log. The first Clay URL returned 404, so the corrected PDF came from the official problem page. The initial Lean issues in lean01.log (integer lemma name) and loop01.log (wrong fourth-power value) were corrected. The successful logs are lean02.log, sign01.log, loop02.log and projection01.log. Lean 4.33.1 ran with one worker and a 700 MB cap. No upstream projects were executed.

The interim check in validation01.log covered 41 entries. The final one followed addition of the separate feedback selection lemma and the task index. Invoke python3 -I -B work/validate.py with the library directory as its sole argument. The script uses only the entry reader and leaves the shared index untouched. Final validation.log reports:

PASS 25 papers 42 tool files 23 Lean declarations

## Open work and next decision

No unread paper or missing tool file is known. This is a proof-level reading with selected local checks. The papers' external theorems, full formalizations, numerical searches and full continuum arguments remain unaudited. No four-dimensional cutoff-uniform conclusion is claimed. The first further experiment would test the retained-layer observable obstruction before constructing trial score corrections on two Wilson half slabs. The other candidates are contraction before absolute values and the common positive remainder test. See coverage.md for their hypotheses and limits.
