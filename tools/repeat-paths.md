---
name: Transport of maximal-repeat paths
does: Replace many simultaneous substring extensions by runs of unchanged tree labels separated by missing-child tests.
use_when: A string scan repeatedly extends nested suffixes that share forced continuations.
kind: construction
field: Compressed string indexing
status: proved
checked: Codex · checked the occurrence inclusions and the strict-prefix case
source: https://hexagonmath.org/2612.09409v1 §§2–3, two trees and paths preserved by right extensions
found: 2026-12-29
---

## Statement

PROVED · In a finite text count the two ends as distinct special neighboring letters. Take the empty word and all factors with at least two distinct neighbors on each side. On this node set build trees $A,B$ by longest proper node suffix and prefix respectively. Label a child $DaX$ in $A$ by $a$ and a child $XcZ$ in $B$ by $c$, for single letters $a,c$. Let $F_c(X)=XcZ_X$ denote the latter child when present.

If $Y=DaX$ is an $A$ child and both $F_c(X),F_c(Y)$ exist, then $Z_X$ is a prefix of $Z_Y$. For equality, $F_c(Y)$ is the $a$ child of $F_c(X)$ in $A$. For strict inclusion that child is absent.

## Why it works

CHECKED · A right-branching $aX$ extends uniquely left until it also branches left, preserving occurrences. This constructs the $A$ child. Reverse the argument for $B$. Every occurrence of $Yc$ ends at one of $Xc$, hence inherits its forced continuation. Every $aX$ is preceded by $D$, so $aXcZ_X$ branches right exactly when $YcZ_X$ does. This yields the two cases. Mark the lower endpoints of cuts. Between cuts a whole path moves with the same labels.

## Limits

The path must stay in the domain of $F_c$. The total sizes of these domains sum to the number of nonroot nodes of $B$, permitting a shared forest. I did not check the microtables, full space accounting or information lower bounds.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct use identified. Formal word repeats would ignore the continuous values and noncommuting holonomies.
