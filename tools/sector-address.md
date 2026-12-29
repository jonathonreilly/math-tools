---
name: Packing simultaneous tensor layers in linear work
does: Compress a product of disjoint local calls into contiguous tensor powers without a scan of every axis at every address.
use_when: A faster algorithm for tensor powers is masked by index work or inactive sites.
kind: construction
field: Exact Fourier transforms
status: proved
checked: CHECKED by Codex by counting preceding leaves and multiplying the two by two shear factors. No full scheduling implementation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-power-saving-for-the-exact-discrete-Fourier-transform-September-25-2026/main.pdf §§3–5, kernel word, sector traversal and working lengths. Also https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §3.
found: 2026-12-26
---

## Statement

PROVED · For \(r_j\ge2,\ R=\prod_{j=1}^\ell r_j\), suppose each local map has an exact-width word with common slot types, \(s\) slots altogether. A slot is monomial on each axis, or on each axis is a disjoint union of an ordered fixed pair map \(C\) and singleton identities. Given the local tables, if \(C^{\otimes k}\) costs \(O(2^k(k+1)^\theta)\), \(\theta\ge0\), the product transform costs \(O(sR(\ell+1)^\theta)\) including permutations and sector enumeration. Use unit-cost exact scalars and random access on \(O(\log(R+2))\)-bit words, with tables indexed by local digit. Local compilation is additional.

## Why it works

CHECKED · In a call slot order the blocks on each axis. For digit \(a_j\) let \(q_j\) be its block width, \(p_j\) the total earlier width, \(t_j\) its zero-based position there, and \(\tau_j=\prod_{i>j}r_i\). The contiguous start of a block tuple is
\[
 S=\sum_j(\prod_{i<j}q_i)p_j\tau_j .
\]
Partition earlier tuples by their first differing block. The three factors count the chosen prefix, earlier alternatives and unrestricted suffix. During digit traversal extend the start by this summand and update prefix width, internal offset \(o\gets oq_j+t_j\) and original address \(I\gets Ir_j+a_j\). Move \(I\) to \(S+o\). The prefix tree has fewer than \(2R\) nodes. Traversing block choices to enumerate calls has at most as many nodes even with unary levels. Widths sum to \(R\). A similar traversal multiplies local monomial coefficients. Tensor multiplication keeps each local word valid on arbitrary intermediate inputs. The address argument also works for common width \(q\) in place of two.

PROVED · For \(C=\tfrac12\left(\begin{smallmatrix}1+i&1-i\\1-i&1+i\end{smallmatrix}\right)\), \(H=\left(\begin{smallmatrix}1&1\\1&-1\end{smallmatrix}\right)\) is \(C\) scaled on both sides by \(\operatorname{diag}(1,i)\) and divided by \((1+i)/2\). Then \(H\operatorname{diag}(2,1)H\operatorname{diag}(-3,1)H=\left(\begin{smallmatrix}-8&-10\\0&-6\end{smallmatrix}\right)\). Normalize rows and conjugate by \(\operatorname{diag}(4t/5,1)\) for shear \(t\ne0\). For any coefficient \(\mu\), split it as \(1+|\mu|^2\) and the remainder. Both are nonzero since \(1+x^2>x\) for \(x\ge0\). Conjugate the prepared root constants by inverting them. This makes [local Fourier words](toeplitz-space.md) synchronizable without testing for zero.

## Limits

For the all-length application take the longest initial odd-prime product \(\le2n\) and multiply by the smallest power of two reaching \(2n\), giving \(2n\le L<4n\). Coprime CRT axes give \(\ell=\Theta(\log n/\log\log n)\), each of polylogarithmic size by the central binomial estimate. The chirp identity \(2jk=j^2+k^2-(k-j)^2\) reduces the desired transform to three length-\(L\) transforms including preparation. One canonical root of order \(2nL\,2^{\lceil\log_2(16L)\rceil}<1024n^3\) suffices. Cost is \(O(n(\log n)^\theta(\log\log n)^{4-\theta})\) for the paper's local depth. Width padding on every axis could invalidate this bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Test whether a finite representation cutoff leaves disjoint independent sectors. Shared link constraints which mix sectors invalidate this schedule.
