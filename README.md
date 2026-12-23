# Maths tool library

Mathematical tools collected from new papers, mostly AI-written or AI-assisted, so that they can be found again when a problem needs one. One file per tool in `tools/`. The subject of the source paper does not matter; an entry is filed by what the tool lets you do.

- `INDEX.md`: every tool on one line, grouped by what it does. Generated; do not edit.
- `TEMPLATE.md`: the format of an entry.
- `coverage/`: per day, every paper that was read, with one line on its method, also when nothing was kept.
- `work/`: working files that an entry cites, such as hand calculations, Lean files and scripts. Written by the same model as the entry and unreviewed.

Search: `python3 lib.py find gap transfer` (all words must occur). Rebuild and check: `python3 lib.py build`.

An entry is a pointer, not a proof. `status` says what the source itself does, and `checked` says what we checked. Most sources are unreviewed. Read the source before you build on a tool.

When you try a tool on a problem, add a line under "Tried on" with the outcome, also when it failed.
