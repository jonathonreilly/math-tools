---
name: Ramanujan covers by avoiding forbidden signings
does: Construct all acceptable binary voltage spaces from a short list of bad character masks and test maximality in the quotient.
use_when: The deck group is elementary abelian and the base has few switching classes violating the spectral bound.
kind: construction
field: Spectral graph theory
status: proved
checked: CHECKED by Codex on the three-plus-one spectrum and the quotient obstruction.
source: https://github.com/SalienceCassandra/palomar-binary-covers/blob/91d7925e6c017c4670df21fba011316ad1f3e56b/paper/BinaryCovers.pdf §§2–4 and 6, pp. 2–4 and 6–7
found: 2026-12-28
---

## Statement

PROVED. For $K_{4,4}$ normalize binary voltages to zero on the first row and column. Connected regular covers with deck group $\mathbb F_2^r$ up to projection equivalence correspond to $r$-spaces $U\subset\mathbb F_2^9$ of character evaluations on the remaining edges. All new eigenvalues have magnitude at most $2\sqrt3$ iff $U$ avoids the nine unit masks, three row masks, three column masks and the all-ones mask in the three-by-three interior. The unique largest space has dimension eight and even parity. For any admissible $U$, inclusion maximality is equivalent to the sixteen masks covering every nonzero coset modulo $U$.

## Why it works

The voltages span the deck group iff the dual is injective. Fourier decomposition gives one sign matrix $B$ per character with spectral test $BB^t\preceq12I$. With normalized first column, different row types have inner product zero or $\pm2$. Multiplicity at most two gives absolute Gram row sum at most twelve. Four copies fail. CHECKED for three copies and a singleton the nonzero sector is $\left(\begin{smallmatrix}12&\sqrt3 c\\\sqrt3 c&4\end{smallmatrix}\right)$ with top eigenvalue $8+\sqrt{16+3c^2}$, exceeding twelve exactly for $|c|=2$. This means a single flip up to switching. Normalizing those flips gives precisely the listed masks. All are odd and avoiding every unit forces a hyperplane's functional to be all ones.
 
Over $\mathbb F_2$ extending by one vector adds precisely its coset. Even codimension four cannot be maximal here. Covering fifteen classes with sixteen nonzero images would duplicate one, contradicting the zero sum of the masks since each bit occurs four times.

## Limits

The list is base specific. The single-coset argument changes over larger fields. No census tables were replayed.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED one can organize binary twists, but avoiding bad sectors by choosing a subspace changes the full trace. Test the omitted sector contribution first. No pressure gain.
- Ramanujan lifts (2026-12-28) — ARGUED screen other small bases for low-weight forbidden masks before trying to maximize the dimension of an admissible voltage space.
