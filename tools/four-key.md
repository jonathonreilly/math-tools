---
name: A chiral pixel replacement forcing a common lattice
does: Convert lattice tilings with quarter-turns to tilings with arbitrary plane isometries, retaining full periodicity.
use_when: The extra translations, rotations or local mirror images could invalidate a discrete reduction.
kind: rigidity
field: Geometric tiling
status: proved
checked: Codex checked the strip width, chamber size and cut-vertex recognition argument by hand. No replay of the formal overlap test.
source: https://arxiv.org/pdf/2612.35666v1 §3.4 and https://slef.github.io/one-tile-paper/slop.pdf §§8.1–8.4 Lemmas 13–15 and Theorems 16–17 pp. 29–32
found: 2026-12-26
---

## Statement

PROVED. For finite nonempty $F\subset\mathbb Z^2$, build $P=30F\oplus T$. Thicken pixels to closed centered unit squares. $F$ tiles the lattice with integer translations and quarter-turns iff thickened $P$ tiles the plane a.e. with motions from any set containing those lattice motions, even if all reflections are allowed. Equivalently $P$ tiles the lattice with grid isometries. Double periodicity transfers. Central symmetry of $F$ is inherited.

Write $Q=\{0,\ldots,29\}^2$, $J(x,y)=(-y,x)$, $R(x,y)=(29-y,x)$, $D_0=\{8\}\times\{0,\ldots,4\}\cup\{8,\ldots,11\}\times\{5,6,7\}$, $g_0=(8,0)$, $n_0=(0,1)$. For $0\le i<4$ take $D_i=R^iD_0,g_i=R^ig_0,n_i=J^in_0$. Use
$$B=Q\setminus\bigcup_iD_i,\qquad T=B\cup\bigcup_i(30n_i+D_i).$$
This moves the recesses by periods. $T$ is an $R$-invariant fundamental domain of size 900 for $30\mathbb Z^2$.

## Why it works

PROVED. Split every parent into copies of $T$. Normalize one host to the identity. In its open neck $|x-8|<1/2,\ 7/4<y<9/4$ pick an interior point of a covering square, avoiding all boundaries. The host walls at columns 6,7,9,10 through rows 0 to 4 force that whole square into width one by its diameter $\sqrt2$. CHECKED. A rotated or reflected unit square has transverse extent $|a|+|b|$ for a unit row $(a,b)$. Squaring forces $ab=0$, hence grid axes and transverse center 8.

PROVED. The square blocks the entire neck at the chosen height. Above it, another copy entering the chamber could never leave through its walls or the crosscut, by connected interior. Its diameter is at least 29, whereas the upper chamber fits inside a $4$ by $6$ rectangle. Thus the first occupant fills that chamber and contains $(8,7.5)$ by closure. The square there has integer horizontal center 8 and vertical center at least 7. The wall at $(8,8)$ forces exactly 7, fixing the second fractional offset. Connectivity to the outside now forces the remaining neck pixels and the gate.

CHECKED. Removing the gate cuts off exactly 16 pixels. To recognize them, cover $B$ by $[8,21]^2$, the four rotations of $[0,7]\times[0,17]$ and the four rotations of $[9,11]\times[0,4]$ in lattice coordinates. The rectangles survive a single deletion and share at least five joining edges with their neighbors. Removing a body attachment detaches 17 pixels. Removing a non-gate key pixel leaves at most 15 detached. Thus only a key gate works. In the detached chamber the $2$ by $2$ blocks fill precisely the $4$ by $3$ head. The unequal sides and the corner adjoining the neck determine both oriented axes. Consequently the neighbor is $T-30n_i$ with matching handedness. Propagate across the four directions. Those translates cover everything, so every parent decodes to an integer translate of a quarter-turn of $F$ after one global normalization and division by 30. Conversely the same substitution lifts a tiling.

## Limits

ARGUED. The argument rules out relative reflections. The absolute frame may itself be reflected. It requires a connected replacement cell, exact interiors and the asymmetric head. The parent may still be disconnected. The construction does not furnish a connected version of the undecidability theorem.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no use seen. Soft plaquette weights do not create forbidden wall crossings. Test a continuous single-link perturbation first.
- Connected monotile undecidability (2026-12-26). ARGUED, untested. This would handle extra motions after an appropriate connected discrete reduction. Check edge connectivity of the parent first. Widely separated clusters stay separated here.
