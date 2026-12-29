---
name: Testing an integral orbit by one intersection coordinate
does: Certifies saturation from partial intersection data even when those data fail to determine the new class.
use_when: A known invariant sublattice has elementary prime index quotient and the remaining candidates have a stabilizer.
kind: algebraic
field: Algebraic geometry and modular representations
status: proved
checked: Codex checked the factorization through the table image and the nilpotent lifting argument. No geometric data or deposited Lean projects replayed.
source: https://doi.org/10.5281/zenodo.25649134 §§9.4–9.7, Lemma 23, Proposition 24 and Theorem 25, pp. 17–19
found: 2026-12-26
---

## Statement

**PROVED** in the degree-14 application subject to the computed module data. **CHECKED** abstract form. Let a finite group \(G\) act on a lattice \(M\), with stable \(N\) and \(V=M/N\) killed by a prime \(p\). Let \(P\triangleleft G\) be a \(p\)-group and \(I\) its augmentation ideal over \(\mathbb F_p\). Suppose \(V/IV\) is a direct sum of lines permuted transitively by \(G\), and the fixed space there of \(K\le G\) is just one of these lines. On \(M^K\) let \(\lambda\) read that coordinate after projection. If a homomorphism \(F:M^K\to\mathbb Z^s\) has \(\ker F\subseteq\ker\lambda\), then for \(x\in M^K\) the table \(Fx\) determines whether \(N+\mathbb Z[G]x=M\). This holds precisely when the induced coordinate on \(Fx\) is nonzero.

## Why it works

**CHECKED.** Solve over the integer image of \(F\), then evaluate \(\lambda\) modulo \(p\). Two lifts differ in its kernel. A nonzero coordinate supplies all lines by transport. For \(W=\mathbb F_p[G]\bar x\) this says \(V/W=I(V/W)\), so iteration kills the quotient. Indeed a central element of order \(p\) gives \((z-1)^p=0\), and induction on \(P/\langle z\rangle\) puts some power of \(I\) in \((z-1)\). A zero coordinate has zero orbit in the top quotient.

**CITED** numerical inputs in §9. The paper reduces a 144-dimensional quotient to six permuted lines at \(p=7\). A rank-31 table on a rank-43 fixed lattice suffices because the 12-dimensional kernel is invisible to the coordinate. The deposited finite spanning check uses words in action matrices, separately from the argument above.

## Limits

Do not replace the integral image by its ambient space modulo \(p\). For \(F(x)=px\), the integral table determines \(x\bmod p\) but its reduction loses everything. A higher-exponent quotient needs another lifting argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no direct use.** Finite symmetry generation would not bound spectral weights or transfer norms. A direct sum of identical representations with arbitrary energies tests the failure.
- **ARGUED · Integral generation of Fermat surface divisor classes (2026-12-26), open in other degrees.** Compute the fixed lines and test the kernel of the line-intersection map before searching for further curves.
