---
name: Descending bit tests for affine Gray permutations
does: Converts bijectivity at one width to a congruence by propagating a carry identity backwards.
use_when: Low output bits determine all input bits except the initial one and an end condition chooses a partner.
kind: rigidity
field: Combinatorics of binary words
status: proved
checked: CHECKED by Codex by hand for the two-bit carry and descending induction. Source Lean project not replayed.
source: https://doi.org/10.5281/zenodo.25644905 §§3–5 pp. 3–5, Lemmas 7, 9, 15 and Theorems 10, 14, 16
found: 2026-12-28
---

## Statement

**PROVED.** On $0\le h<2^k$ for $k\ge1$, $a,c\in\mathbb N$, put $A(h)=(ah+c)\bmod 2^k$ and $F(h)=A(h)\oplus\lfloor h/2\rfloor$ (bitwise XOR). For odd $a$, $F$ permutes the words iff $2^k\mid a-2c-1$. For any $a$, if $\delta=a-2c-1\ne0$, width $1+v_2(\delta)$ has precisely two inputs per attained output.

## Why it works

**CHECKED.** Fix bit zero. Each output bit $i<k-1$ forces the next input bit from bits already known. Pair the two choices for bit zero with equal low outputs. For partners $h,h^*$ write $e_0=1$ and $e_{i+1}=A_i(h)\oplus A_i(h^*)$. For $i<k$, $e_i=h_i\oplus h_i^*$, and bijectivity says $e_k\equiv1$.

Flip input bit $j=m-2$, $2\le m\le k$. For odd $a$ both partners flip that bit and their affine images both toggle bit $j$, preserving every $e_i$ through $m-1$. The change in affine bit $j+1$ is $A_j\oplus h_j\oplus ((a-1)/2\bmod 2)$ since the increment in two-bit units is $a(1-2h_j)$ modulo four. XOR cancels the last term, so $e_m$ changes by $e_{m-1}\oplus e_{m-2}$. Starting with constant $e_k$, then using $e_m=e_{m-1}$, descend to force every $e_i=1$. Thus partners are complements and so are their affine images. Since $A(\bar h)=\overline{A(h)}-\delta$ modulo $2^k$, this is precisely the congruence. Conversely complements then have identical low outputs and opposite last bits. At the first failed width the extra top-bit toggle cancels that difference.

## Limits

**CHECKED.** The descending implication needs oddness. Even $a=2,c=0,k=2$ gives a bit swap.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No direct use seen. Transfer multiplicities do not come with a two-choice triangular recurrence.
