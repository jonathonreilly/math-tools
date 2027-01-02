---
name: Independent binary corrections by shared midpoint pairs
does: Realizes arbitrary one-bit losses in pinned distance counts on many translated grids with a single line of auxiliary points.
use_when: The counts at many observers are nearly right and must be corrected without disturbing the other observers.
kind: construction
field: Discrete geometry
status: proved
checked: CHECKED by Codex — midpoint uniqueness, point count and avoidance of prior distances
source: https://github.com/Javilop/erdos-653-shifted-grids/blob/b4ae8615c5c56c3b163c68c46d69aeb0a3565444/paper.pdf §4 pp. 9–10
found: 2026-12-26
---

## Statement

PROVED. Take $b$ translated $L\times L$ unit grids with distinct row heights across all grids, shift coordinates in $[0,1)$, and assign one bit $\epsilon_x$ to each observer. For any integer $d\ge1$, $g=\lceil L/d\rceil$, there is a set of $M\le bLg+d2^d$ new collinear points contributing exactly $M-\epsilon_x$ new distinct distances at each observer $x$. Any finite old point set containing the observers is allowed.

## Why it works

Project onto $(1,N)$ in units giving $x+Ny$. In each row group columns by residue modulo $g$. Projections in a group are $p_0+gt$, $0\le t<d$. Index all subsets $J$ of these $d$ indices by distinct consecutive offsets $m_J=0,d,\ldots,d(2^d-1)$. On the projected line include the common list $C+2g(m_{J'}+t')$ for every $t'\in J'$, and per group one point $2p_0-C-2gm_J$ using its own one-bit set $J$. Choose $N$ to separate different rows by more than $10(L+gd2^d)$ and then $C$ to put the lists on opposite sides of all projections.

CHECKED. A mixed midpoint is $p_0+g(m_{J'}-m_J+t')$. Row separation forces the row and reduction modulo $g$ after removing its offset forces the group. The index range forces $J'=J$. Equal distances thus cost precisely the prescribed bit. Translate the line perpendicularly, excluding finitely many positions where any new distance equals an old one or any points coincide.

## Limits

No control of counts at the added points. Repeat on fresh parallel lines for larger corrections. With $d=\lfloor(\log_2 L)/2\rfloor$ the shared list is inexpensive. I checked the construction separately from the random spreading of counts.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Individual distances can be altered at will, unlike coupled gauge observables.
- Erdős 653 (2026-12-26) · PROVED use. Cap a bin at its length and assign the retained observers different scores in the preceding bin. Repeated bit corrections implement the decreases.
