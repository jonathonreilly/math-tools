---
name: Charging adaptive interval failures by realized histories
does: Bound the probability of a failure somewhere on a parameter interval without paying for all possible adaptive partitions.
use_when: Independent local random data are reused at every parameter value and decisions split intervals.
kind: concentration
field: Random operators
status: proved
checked: Codex checked the cylinder equivalence and the expected count refinement
source: https://hexagonmath.org/2612.05938v1 §11.1, Lemma 11.2, pp. 55–56
found: 2026-12-22
---

## Statement

PROVED. On a finite layered directed acyclic graph use a finite product of independent finite-valued random coordinates. At a source the input is an open interval $I$. Each vertex $v$ receives the common refinement of its predecessors' interval outputs, retaining every inherited cut and the complete ancestral history on each cell. Ignore endpoints. On its own input cell it may query coordinates adaptively and subdivide into at most $b_v$ output cells. Each decision uses only inherited data and replies on that branch, including any failed attempts. A repeated query gives the same reply.

Let $T_v=b_v(1+\sum_{u\to v}T_u)$. For any fixed subcollection of possible input cell/history pairs at $v$, suppose the probability of failure **anywhere on that cell** is at most $p_v$ per pair with past replies fixed and unread coordinates at their original law. The probability of failure on any occurring listed pair is at most
$p_v(1+\sum_{u\to v}T_u)$.

## Why it works

CHECKED. For each pair choose an interior point avoiding all finitely many possible ancestral endpoints. Fix just the replies in that complete history. Under any completion of unread data, replay at the point through each ancestor's own input interval. Sibling decisions cannot alter the retained cell. Thus occurrence is exactly this cylinder, even when ancestor sets overlap. Sum its probability over the list to count the expected number of realized input cells. A common refinement on a line adds cuts, so induction gives the stated bound. In fact $p_v$ times the expected number of listed cells suffices.

## Limits

A fixed-energy failure bound alone is inadequate. Merging histories just because outputs agree, suppressing a rejected query, or using a sibling reply can change the conditional law. The cited restriction to finite coordinates is substantial. I did not check the entire trial construction in §§7–11.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open for simultaneous energy or coupling tests using the same latent random variables at all values. First count cuts caused by a single local decision. A number growing like the volume with no probability gain would remove the advantage. Wilson links are dependent and continuous, so this needs a separately justified representation.
