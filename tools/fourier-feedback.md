---
name: Fourier encoding of unitary feedback
does: Replace a unitary by a controlled smaller unitary between two nearly isometric maps with sparse Fourier rows.
use_when: A principal block is strictly contractive and an implementation can handle tables indexed by a coherent control.
kind: construction
field: Quantum information
status: proved
checked: Codex checked the feedback relation, both Gram telescopes and the multiset recovery by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-Time-Unitary-Synthesis-from-a-Boolean-Oracle-October-5-2026/paper.pdf §§3–4 and §6, closing the recursion
found: 2026-12-22
---

## Statement

**PROVED.** Let \(V=(A,B;C,D)\) be unitary of order \(k+s\le2^n\) with diagonal blocks of orders \(k,s\ge1\) and \(\|D\|\le r<1\). Choose \(L\ge1\) integral, \(b=nL+\lceil\log_2(L+1)\rceil,\ G=(\mathbb Z/2^b)^{L+1}\). For \(z\in G\) use the diagonal \(Z\) with entries \(\exp(2\pi i\,z\cdot(1,i,\ldots,i^L)/2^b)\) at internal indices \(i=1,\ldots,s\). Put
\[
 F=A+BZ(I-DZ)^{-1}C,\quad
 E_L=\binom I{\sum_{j=0}^{L-1}Z(DZ)^jC},\quad
 R_L=\binom I{\sum_{j=0}^{L-1}(Z^*D^*)^j Z^* B^*}.
\]
Define \((\mathcal E x)_z=|G|^{-1/2}E_L(z)^*x\) and \(\mathcal R\) analogously. Each \(F(z)\) is unitary and for \(\widetilde F=\bigoplus_z F(z)\),
\[
 \|\widetilde F\mathcal E-\mathcal R V\|\le2r^L/(1-r),\qquad
 (1-r^{2L})I\le T^*T\le I\quad(T=\mathcal E,\mathcal R).
\]
In the Fourier basis on \(G\) each row of either map has at most \(L\) nonzeros.

## Why it works

**CHECKED.** Solve \(V(u,Zv)=(Fu,v)\). The internal norm cancels, giving unitarity. In the infinite series \(VE_\infty=R_\infty F\), with the lower block of \(R_\infty\) obtained by applying \(V^*\). Taking adjoints after rearranging gives \(FE_\infty^*=R_\infty^* V\). Two geometric tails give the error.

Write \(Z=\omega Z'\) and average over the first phase. Degrees zero through \(L\) are orthogonal, also with reversed signs. For \(W=DZ'\) the remaining forward Gram uses \(CC^*=I-WW^*\), so the sum is \(I-W^L(W^*)^L\) up to conjugation by \(Z'\). For the reverse use \(W=(Z')^*D^*\) and \((Z')^*B^*BZ'=I-WW^*\).

A nonconstant monomial contains its input index from the rightmost phase. Up to the fixed sign of the map, frequency records the length and power sums of at most \(L\) indices, each sum at most \(L2^{nL}<2^b\). Recover the multiset over the integers by Newton identities. Thus at most \(L\) input columns occur. Frequency zero has one port column.

## Limits

**ARGUED.** A single phase erases unequal lengths but cannot recover the set of indices. The register has \(b(L+1)\) bits. The smaller operation depends on \(z\). No efficient classical construction of the target-specific oracle is promised. I did not audit all compilation and random-sign constants.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Probe a unitary dilation of a finite transfer contraction. Kill the proposal if its discarded block has norm one from a spectator direction or tends to one as the cutoff is removed. Changing basis to make it small may destroy locality, and the averaged isometries are not a partition-function identity.
- **ARGUED · Query complexity of unitary synthesis (2026-12-22), open for sharper bounds.** Test shorter phase labels that separate only multisets occurring in the actual support graph.
