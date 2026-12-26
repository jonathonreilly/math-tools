---
name: Coherent index erasure for a row-sparse near-isometry
does: Implement a near-isometry with dense columns by erasing a retained input index from a short row list.
use_when: Column preparation and controlled row lists are available but columns cannot be enumerated sparsely.
kind: construction
field: Quantum algorithms
status: proved
checked: Codex checked the block amplitude and singular-plane error by hand. Fixed-gate compilation was not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-Time-Unitary-Synthesis-from-a-Boolean-Oracle-October-5-2026/paper.pdf §4.3, §§5.1–5.2 and §6, encoder construction
found: 2026-12-22
---

## Statement

**PROVED.** Take \(T:\mathbb C^d\to\mathbb C^{\mathcal U}\) with \(d\le2^n\), rows indexed by \(w\) bits, at most \(L\ge1\) nonzeros per row and \((1-\epsilon)I\le T^*T\le I,\ 0\le\epsilon<1\). In the model permitting a one-qubit gate with arbitrary unitary table indexed by other bits, put \(h=\lceil\log_2(L+1)\rceil\). There is a unitary circuit \(U\) with \(O(L(n+w+h))\) such gates and \(w+h+2\) fresh qubits satisfying
\(\|U\iota-\jmath T\|\le5\epsilon\). Here \(\iota\) embeds the input with fresh zeros and \(\jmath\) embeds output rows with extended input index zero and two flags one. Uniform dimensions and bounds allow coherent external labels.

## Why it works

**CHECKED.** Retain input \(i\), prepare column \(i\) with flag one and put leftover norm in flag zero. At each row unprepare a uniform superposition on \(L\) distinct extended indices covering its support. Padding uses the extra \(h\) bits. The zero index amplitude is \(1/\sqrt L\) on each active column. Set the second flag amplitude to \(\sqrt L\sin\theta,\ \theta=\pi/(4L+2)\). This makes the good block of the preparation \(B\) equal to \(T\sin\theta\). Arbitrary controlled preparation uses successive prefix conditional rotations and controlled final phases.

For \(P=\iota\iota^*,Q=\jmath\jmath^*\), apply \((2BPB^*-I)(I-2Q)\) for \(L\) rounds after \(B\). For singular value \(\sigma\) the final angle is \((2L+1)\arcsin(\sigma\sin\theta)\). Its error from a unit good vector plus \(1-\sigma\) is bounded by \((\pi+1)(1-\sigma)\le5\epsilon\) using \(\sin\theta\le1/2\). Orthogonal singular planes give an operator-norm estimate. Amplification is internal to this encoding, so the [feedback recursion](fourier-feedback.md) calls the smaller controlled unitary just once.

## Limits

**ARGUED.** Counts table gates, not the size of the tables. The nearly flat singular spectrum is essential to using the same stopping time for all inputs. The paper's Boolean function depends on the target. Its advertised diamond-norm error is \(1/2\), not exact synthesis.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use. The small singular values of a thermal transfer map violate near-isometry, and access to arbitrary tables supplies no trace estimate.
- **ARGUED · Quantum state conversion (2026-12-22), untested.** Check whether the inverse row superposition can be prepared uniformly when only column access is given.
