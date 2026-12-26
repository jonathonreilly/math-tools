---
name: One-error extension of finite strategy tables
does: Turn a robust finite verifier into a first-order definition of its target.
use_when: A fallback strategy succeeds from every new trial and certificates inspect only finitely many replies.
kind: logic
field: Set theory and ordinal games
status: proved
checked: CHECKED by Codex by tracking the first missing move, including unreachable queries
source: https://hexagonmath.org/2612.08367v1 · §7, finite evidence theorem (ii), and §5
found: 2026-12-26
---

## Statement

PROVED (abstracted from the window case). Work in a structure coding actual finite sequences and finite tables, with definable legality, trial boundaries and success for a perfect-information game of finite trials. A total legal strategy P succeeds in any whole trial played according to P from any legal boundary. Suppose a fixed first-order predicate F(x,f) satisfies
$$x\in A\iff \exists\text{ finite } f\subseteq S\;F(x,f)$$
for each total strategy S that loses at most one trial per play. Then A is definable with just the fixed game and verifier parameters. Neither P nor A need be internal objects. In particular full satisfaction over the paper's transitive model with syntax coding cannot have such a verifier (CITED, Tarski).

## Why it works

CHECKED. Quantify over finite legal partial functions g closed under earlier defender turns. Require success through every completed boundary whose defender moves are all recorded and matched. Every fragment of P can be closed this way, even at unreachable queries. Conversely use g wherever defined and P elsewhere. Once a play leaves g it cannot re-enter by prefix closure. Only the unfinished trial can fail. Thus the ordinary formula asking for such g and some f inside it passing F defines A.

## Limits

A strategy perfect only along its original histories need not restart. A persistent bad state can spoil all later trials. The result excludes a uniform finite verifier, not recovery using the entire graph. I did not check the set-existence equivalences.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A uniform symbolic proof in a cutoff variable is not a table of finitely many observed cutoffs.
