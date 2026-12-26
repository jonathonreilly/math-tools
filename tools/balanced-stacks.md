---
name: Balanced history from a borrowed blank
does: Record a noninvertible machine step by disjoint reversible prefix maps of determinant one.
use_when: All three coordinates already store data and no spare normal direction is available.
kind: construction
field: Symbolic dynamics
status: proved
checked: Codex checked prefix lengths, unique incoming cases, the one-cell boundary and step count.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Incompressible-Box-Transport-and-Finite-Computation-October-6-2026/manuscript.pdf §4, preparatory and final rules, full-prefix separation and solid-box coding
found: 2026-12-26
---

## Statement

**PROVED** A deterministic one-head two-sided tape machine with moves \(-1,0,1\), finite input, blank \(b\), completed missing rules and one halt state admits a simulation by a finite partial three-stack prefix table. Each rule preserves total prefix length and has a unique inverse on its entire output cylinder. A work step with right block length \(m\ge1\) takes \(2m+2\) rules. Gapped radix coding gives separately disjoint closed solid boxes with positive diagonal determinant-one maps.

## Why it works

Start stacks \(L,R,J\) with blanks, input followed by \(\star b^\infty\), and blanks respectively. Use \(b\) for an empty input. Tops come first. At a ready control mark the first right work letter while transferring it to the left. Transfer ordinary letters until the right top is \(\star\). Replace right \(\star b\) by \(\star\) and push \(b\) to history \(J\). Transfer ordinary letters back, then unmark and restore the marked one. Distinct outward, return and execute controls remember the machine state.

Execute the instruction reading \(a\), writing \(d\). In all cases change the fresh history blank into a unique tag for this entire row including any neighbor \(c\), and enter the successor ready control. The work prefixes change as follows, with \(\epsilon\) empty.

| Move | Input \((L,R)\) | Output |
|---|---|---|
| stay | \((\epsilon,a)\) | \((\epsilon,d)\) |
| left | \((c,a)\) | \((\epsilon,cd)\) |
| right | \((\epsilon,ac)\) | \((d,c)\) |
| right at boundary | \((\epsilon,a\star b)\) | \((d,b\star)\) |

**CHECKED** The two scan entries differ from their loops by a written marked letter or boundary. Restoration exposes the old letter. Ready-state predecessors are identified by the tag. The work block stays nonempty, and the prefix-length totals including history in the four final cases are \(2,3,3,4\) on both sides. For odd digits \(1,\ldots,2s-1\) spaced by two in base \(B=2s+1\), a prefix of length \(r\) is a closed interval of length \(B^{-r}\) starting at its radix value. Replacing lengths \(r_j\) by \(s_j\) scales volume by \(B^{\sum(r_j-s_j)}=1\). Separate controls in disjoint unit cubes.

## Limits

The initialized infinite blank tails supply letters indefinitely. A partial rule table need not continue on arbitrary stacks. The output boxes can overlap in projection, requiring [solid detours](solid-detours.md). I did not audit all alternative compiler tables.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. The fresh letter is guaranteed only under special initialization. A Haar-distributed auxiliary variable cannot be presumed blank.
