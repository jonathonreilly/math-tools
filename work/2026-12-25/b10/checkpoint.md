# Reading checkpoint · 2026-12-26

CHECKED. Complete for rows 1–25. Per-PDF digests and page counts are in manifest.log. The ledger is [coverage.md](../../../coverage/2026-12-25.md). All 32 entries passed the library reader, including the same-key compressed-trace improvement. See verify.log. No changes to the source library, lane or a repository. No pending paper retrieval.

CHECKED. Poppler was unavailable so PDF extraction used PyMuPDF. A May URL for the Clay statement failed. The June document linked from the ledger opened. One extraction lacked a visible version stamp, so the entry for 2612.40756 uses the unversioned source. There is no independent AI provenance check.

CHECKED. Initial Lean API experiments had unavailable names or tactics (probe.log, probe2.log, probe3.log, last exploratory source saved as probe-source.txt). The shell data-limit option was unavailable. Lean 4.37.1 used -j1 -M700 and a CPU time limit. The first complete Checks file passed with linter warnings (checks1.log). The expanded version eliminated them (checks.log). The first Contact run failed to infer nonnegativity of a square (contact1.log). The explicit square proof fixed it (contact.log). These final two logs alone are the kernel results used. Separate exact finite examples are in examples.py and examples.log.

ARGUED. Open obligations are mathematical. For the periodic test, first compare the necessary contact against the packing ceiling at each proposed short-period ratio. A viable choice still needs estimates for that ratio, the two-slice contact and the discarded weight on the same Wilson family, plus the cited continuum bridge. No inference from a toy kernel to the Wilson family is made. External proof artifacts, numerical certificates and simulations were not replayed.

## Source and check revisions

SHA-256 of local inputs, background, ledger and Lean sources follows. The compressed-trace hash below is the read-only predecessor.

- papers.tsv b52dc4951c9a4ffb69d1a3e0e8862076012fe6cc95e884c137f95edbebb252df
- manifest.log 5c7278118ee31eadb12637a5572cf7e7e785cfe73f080dae3530c3d6b7ecc70b
- TEMPLATE.md d2b2311daee0873bea7d87ab9606847ee8bae1ea110f971bb3be353b4bc6d152
- INDEX.md f4d56d385b629ab8cd9d3917756ada4482aa7b8f407989b01ee85c6becad3b86
- lib.py 2a25352f03ee349d8e827a9dbbb5681b4a793bcce8ec9b8bdfa0b73a4f4ab699
- compressed-trace.md d36055f18fd3d49f9f4ab8dc4eb7a993e17a296e4d58e9f2d6bc075fdc97fda3
- cmtev-skeleton-r1.md a17b34c61128716e9fe501053c3e53e0855f4e176e64c3c06618405097061267
- gap-obstruction-inventory.md 7065e0906e0226a052592231f0b9c1a9b65566baf22d9381c8104753cf660c34
- coverage.md 35f46cd82b85df148b44578a5af010e4c71d3f99123cc5ae37d7287fa2874297
- Checks.lean 909334a46333a09d285e442864a5c1a94dd5482d3067a8970be87b2e4cfd548e
- Contact.lean ce6468c6698ab8daf7f0bc95187751fde2858f798e866a8c939e27b77c7bfd26
