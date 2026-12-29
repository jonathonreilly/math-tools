---
name: Amplification by dimension-weighted tensor sectors
does: Turn a single strict saving in a matrix word into a power saving in the number of tensor axes.
use_when: A fixed implementation improves only one finite power, with arbitrary diagonal scalings between calls.
kind: multiscale
field: Linear circuits
status: proved
checked: CHECKED by Codex by counting active coordinates and closing the concave recurrence. No coefficient complexity claim.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §2, tensor amplification and §3, Fourier transfer.
found: 2026-12-26
---

## Statement

PROVED · Fix a nonmonomial \(A\in GL_q(\mathbb C)\), \(b\ge2\) and a word on exactly \(Q=q^b\) coordinates for \(A^{\otimes b}\) using \(g<bq^{b-1}\) embedded calls to \(A\), interleaved with permutations and invertible diagonal maps. A call acts on an ordered \(q\)-tuple and fixes the rest. For any \(0<\alpha<1\) with \(g(q/(bQ))^\alpha<1\), every \(A^{\otimes k}\) has an exact nonuniform scalar circuit of size \(O(q^k(k+1)^\alpha)\). Count each addition, subtraction and prechosen complex scalar multiplication.

## Why it works

CHECKED · Synchronize the word on \(j=\lfloor k/b\rfloor\) groups. After moving permutations out, a call slot is \((A\oplus I_{Q-q})^{\otimes j}\). There are \(\binom jr(Q-q)^{j-r}\) blocks \(A^{\otimes r}\). Choosing a uniform **coordinate** gives \(K\sim\mathrm{Bin}(j,q/Q)\) active axes, since each such block has \(q^r\) coordinates.

Normalized gate count \(f(k)\), divided by \(q^k\), satisfies \(f(k)\le C_0+g\mathbb E f(K)\). Monomial slots and the fewer than \(b\) extra axes are included in \(C_0\). Jensen gives \(\mathbb E(K+1)^\alpha\le(1+kq/(bQ))^\alpha\). The strict coefficient inequality absorbs \(C_0\) beyond a fixed threshold and a larger inductive constant covers small \(k\). Such \(\alpha\) exists by strict saving at one.

## Limits

No free extra register is allowed in the finite word. A width factor would compound on tensoring. The argument gives no gate printer by itself. For Fourier transfer take distinct primes exceeding \(2q\), split disjoint pairs on each axis into at most \(q\) batches fitting \(q\)-tuples and restore spectators by [forward generation](forward-word.md). Apply [sector packing](sector-address.md) on the resulting common slots. This gives an unbounded sequence with gate count \(o(n\log n)\) in the paper.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct transfer. A strict per-block saving can only be amplified this way after exhibiting an exact tensor decomposition. Coupled plaquettes across the boundary already violate independent coordinate sampling in the naive split.
