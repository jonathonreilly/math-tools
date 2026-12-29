---
name: One cap for several free group embeddings
does: Converts linear word frequencies into compatible cyclic frequencies with bounded endpoint error.
use_when: Several images must determine the same limiting current and long conjugating tails could erase based length.
kind: comparison
field: Geometric group theory
status: proved
checked: Codex bounded the change per deleted end letter and checked cyclic counts on words shorter than the test.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Baumslag-Solitar-free-one-relator-groups-are-hyperbolic-September-25-2026/paper.pdf §3.4, capping and finite windows
found: 2026-12-28
---

## Statement

**PROVED.** Fix bases in nontrivial finite-rank free groups $Q,F_i$ and finitely many injections $\theta_i:Q\to F_i$. Each nonempty reduced word $W$ admits the same suffix $b$ of length at most one making $Wb$ cyclically reduced in $Q$. For each $i$, let $Y$ be the reduced image of $W$, $Z$ a cyclic reduction of the image of $Wb$. Then $\big||Y|-|Z|\big|\le C_i$. For any nonempty reduced pattern $u$, count both $u,u^{-1}$ with overlaps. Linear occurrences in $Y$ and cyclic occurrences in $Z$ differ by at most $C_{i,u}$ independently of $W$. Count one cyclic start per position, repeating $Z$ as necessary, including full multiplicity for powers.

## Why it works

**PROVED.** In rank one use the empty cap. Otherwise avoid the inverses of the first and last letters. The source axis now meets the identity. An injection between these groups is quasi-isometric, by finite generation of the image and its finite core. The image axis is within a fixed distance $D_i$ of the identity by the CITED Morse lemma. Thus the image loses at most $2D_i$ letters in cyclic reduction.

**CHECKED.** If the longest generator image has length $M_i$, at most $2M_i$ end edits implement the cap, so take $C_i=2M_i+2\lceil D_i\rceil$. Each end edit changes at most one linear occurrence per orientation. Cyclic counting adds at most $|u|-1$ starts per orientation even if the pattern wraps several times. Take $C_{i,u}=2(C_i+|u|-1)$. Divide by a diverging reference length at fixed maps before passing to larger systems.

## Limits

The procedure chooses the cap upstairs. Reducing $a^n b a^{-n}$ cyclically without a cap loses $2n$. The bound need not be uniform over maps. Killing a generator can erase the cap as well as destroy the quasi-isometric bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** Closing a free path with one extra letter is cheap for fixed local frequencies. Check a traced holonomy instead. A single inserted central $-I$ flips the fundamental trace regardless of length.
- **PROVED · Gersten’s conjecture (2026-12-28), worked.** Two neighboring intersection groups induce the same interior frequency limit because both see the same linear word to bounded error.
