---
name: Forcing an outgoing differential by matching known survivors
does: Exclude a whole orbit of possible lifts without deciding which of several outgoing arrows is nonzero.
use_when: One-dimensional slots must disappear after localization, yet some are known to be images of actual classes.
kind: rigidity
field: Algebraic topology
status: proved
checked: Codex checked the parity, residues and forced pairing conditional on the arrow inventory. The full inventory was not independently regenerated.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Invariant-Problem-at-the-Prime-Three-September-24-2026/paper.pdf §§5.9–5.11, final unit, row offsets and surviving detector, with §§2.4 and 2.6
found: 2026-12-22
---

## Statement

**PROVED** finite criterion. Work on pages of a spectral sequence over a field, possibly after localization and quotienting by translations that act by units through the pages used. Suppose the remaining slots are one-dimensional, and on each page there is at most one possible target and one possible source per slot for that length. Give a complete list of allowed directed edges by length. Suppose all slots must die by a known finite page, allowing specified exits to already accounted targets. Mark a slot as protected if it comes from an actual lift whose image cannot support an outgoing differential while nonzero.

Every realization pairs all the slots, counting marked exits, by disjoint edges. Delete outgoing edges of protected slots. If every pairing in this reduced graph pairs a further slot as a source, that slot cannot represent an actual lift. In particular, when a protected vertex has a unique incoming neighbor and a second vertex has only that same incoming neighbor, the second vertex is forced out. Both must still be present at the starting page.

## Why it works

**CHECKED.** A nonzero map of lines removes both endpoints. A consecutive pair on the same page is forbidden by \(d^2=0\). The uniqueness per length excludes branching. Forgetting some chronological constraints only enlarges the set of pairings, so forced directions still hold. For a set with no edges to the outside except marked exits, its size has the parity of the number of exits. This also detects an unknown symmetry parameter.

**PROVED** source inputs. Restriction from order nine to three must keep the integral transfer kernels. In §5 the unit hit is forced at 313 by the [finite bound](euler-deadline.md) and the list of allowable sources. Through that page cycle units and their inverses realize translations by
\(\mathcal L=\ker[(t,u)\mapsto t+3\kappa u\bmod9]\).
After the prescribed pairings are removed each of three rows has six slots plus optional pairs. One extra slot has row \((0,2)\), and the only unpaired exit to a unit has row \((-21,-122)\).

**CHECKED** deduction from those data. Parity makes those rows equal, so \(-21-372\kappa=0\bmod9\) gives \(\kappa=-1\bmod3\). The key is now \(t-3u\bmod9\). The exceptional row has key 3. The known surviving \(b_2\) has detector key 5 with offset key 8, hence sits in row 6. Its only possible hit there is \(y\to p_2\) at 93. Thus \(y\) cannot also hit \(p_0\) at 309. The other potential source at 273 belongs to row 3. So \(p_0\) leaves at 85 or 157. Its offset key is 3, making its total key zero, shared by every \(b_j\) detector for \(j\ge4\) since \(-40\cdot3^{j-2}=0\bmod9\). No choice between 85 and 157 is needed.

## Limits

A protected class may become an incoming boundary after localization. At higher rank or when a same-page map branches, one must first justify formation of a matching. Applied to a guessed list, a missing edge can reverse the conclusion. For example, one more free source hitting \(p_0\) would defeat the two-vertex deduction. A formal degree shift without surviving inverse units does not identify copies.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** A sequence of gauge sectors has no demonstrated square-zero differential or finite disappearance theorem. Even a perfect matching of states need not lower the trace.
- **ARGUED — stable homotopy computations (2026-12-22), worked for the paper's tail.** To screen another proposed permanent class, forbid all its outgoing arrows and search for an unmatched subset. A surviving matching gives no existence theorem.
