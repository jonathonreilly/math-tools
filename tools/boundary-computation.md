---
name: Reading computation time from a free boundary
does: Encodes a machine's output at time n in the unique minimizing spin pair of a free square of radius n.
use_when: The local interactions must be fixed while the box size supplies an unbounded input.
kind: logic
field: Computability and statistical mechanics
status: proved
checked: CHECKED boundary cancellation, reference spin alignment and time available by hand.
source: https://hexagonmath.org/2612.05735v1 §4, centered computation lemma
found: 2026-12-22
---

## Statement

PROVED. For a deterministic one-tape machine with two-way blank tape, one-step head moves of distance at most one, an output bit in every state and a stationary halted state, there is an effective periodic finite cell of pairwise Ising interactions with integer coefficients within cells and between adjacent cells. On every centered free square of whole cells $[-n,n]^2$ the minimum is a unique pair modulo simultaneous sign reversal, separated by at least one energy unit from any other configuration. In every cell a fixed product $rt$ reads the bit after $n$ steps as $(1+rt)/2$. On each fixed window the minimizing pair eventually depends on the radius only through that bit.

## Why it works

PROVED. To impose any unary side penalty $h$, add it at every cell and subtract it on the outgoing edge in that direction. Free truncation leaves it on the intended side. Flags for missing neighbors now locate the corners. Relay two diagonal signals through horizontal and vertical edges. Their unique intersection starts the head. Store a tape row with neighboring symbols copied horizontally so vertical constraints enforce radius-one transitions. Below the center all rows are blank. There are exactly $n$ transitions to the top, and a head at step $j<n$ cannot leave the square in the next step. A bit forced equal across every edge reads the final head at the top. Local finite-time data stabilize.

CHECKED. Use one-hot binary indicators $x=(1+rs)/2$ relative to a reference spin per cell with squared one-hot penalties. For an edge table $P$ including the side subtraction replace it by $r_i r_j(P-D)$ with integer $D>\max |P|$ over **all** binary vectors. Multiplying by four expands every edge term into integer pair interactions across that edge. At fixed relative bits, aligning references strictly improves each mismatched edge. The connected square has only the two common orientations. After alignment the subtractions cancel exactly and legal labelings have zero penalty.

## Limits

ARGUED. Requires free truncation of whole cells and counts every bookkeeping step. The cell depends on the machine. I did not audit the complexity classifications. The [strict copy grid](strict-copy-grid.md) supplies a bounded-coupling implementation.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. The boundary subtraction cancels everywhere on a torus, so there is no start signal.
- Spectral gap undecidability (2026-12-22). ARGUED. The integer classical energy separation is itself uniform. A different map from the output to excitations is needed before this could address a restricted quantum gap problem.
