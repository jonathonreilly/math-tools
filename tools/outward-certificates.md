---
name: Outward witnesses at independently hidden addresses
does: Turn a hard partial predicate into a total decision problem with a controlled planting cost.
use_when: A valid candidate can refute every rival with one local witness per rival.
kind: construction
field: Classical and quantum query complexity
status: proved
checked: Codex checked the capped simulation and both hit probabilities by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Nearly-Quartic-Separation-Between-Randomized-and-Quantum-Query-Complexity-October-5-2026/quartic-query-separation.pdf §§2–4, local tests and coupling of inputs
found: 2026-12-22
---

## Statement

PROVED (distributional form of the proof). Let $m\ge4$ be a power of four, $r=\lceil20\log_2m\rceil$, and let $P$ be a partial Boolean predicate on a finite bit cube. Its exact fan-in-two circuit with $S$ non-input gates reports definedness and value. Under a law on defined inputs every deterministic tree of depth $1\le L\le m$ succeeds with probability at most $b$ (fix the depth $L$).

Give each of $m$ columns an $m$-bit string, $r$ inputs to $P$, and a cell for each possible $r$-bit answer. Accept if one string is all ones, all its answers are defined and its answer cell has correct gate transcripts and a pointer to one zero in each other string. This is total. A proposed column and address need $2m-1+r(S+2)$ exact tests costing $O(\log m)$ queries each. For the planting below the difference in acceptance probabilities of any randomized $G$-query tree is at most
\[
 4G/m^2+G/(mL)+Gb^r .
\]
If this is below $1/3$, worst-case error $1/3$ is impossible at that cost.

## Why it works

Start with independent uniform single zeros, independent predicate inputs from the law and blank cells. Choose an independent uniform column. Erase its zero and populate just its true cell. CHECKED. In the blank run, each discovery before half a column has been probed costs probability at most $2/m$ per probe. At most $2G/m$ columns get a half-column budget. Divide their combined expected count by $m$. The probability of exceeding $L$ predicate probes in the chosen column is at most $G/(mL)$.

For each proposed query time simulate that run with all outside data free, aborting before predicate probe $L+1$ there. Guess the proposed cell address or a default. Given any transcript the $r$ local laws still factor. The product of their optimal success probabilities with remaining individual budgets is a supermartingale since only one factor updates. Hence each guess costs at most $b^r$. Union bound over time, averaging over the column. This bounds a joint event without conditioning on staying under budget.

## Limits

Shared addresses or informative blanks break the argument. Outward pointers ensure a real winner cannot be refuted even by an invalid rival. With cheap coherent decoding one can use [fractional tournaments](fractional-tournament.md) and search for a failed test. CITED in §2 for the application is Bansal–Sinha's classical Forrelation lower bound, not rechecked here.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A planted defect could test the reach of a restricted measurement scheme, but the product-law step fails for cells coupled by shared Wilson links.
