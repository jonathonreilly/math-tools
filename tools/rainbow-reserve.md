---
name: A one-edge deficit reserve for rainbow path rotations
does: Maintain two free colors while preserving a flexible completion under path rotations.
use_when: A path uses all but one color and a closing switch needs two new colors at once.
kind: construction
field: Extremal graph theory
status: proved
checked: Codex checked the color count and both omission cases of the exchange.
source: https://arxiv.org/pdf/2612.37283 §4.1, (7), (8) and Claim V, PDF pp. 15–17, with use in Claim VIII
found: 2026-12-29
---

## Statement

PROVED local exchange. In a complete graph on $n\ge3$ vertices each pair $e$ has an arbitrary list $C(e)\subseteq[n-1]$. On a Hamilton path $P$ keep one distinguished edge $e_0$ uncolored. Reserve a nonempty set $F$ of other edges. Color all remaining ordinary edges injectively from their lists. Set aside $|F|-1$ other colors $L$ such that for **each** $e\in F$, $F\setminus\{e\}$ can be colored injectively from $L$. Put $S=\bigcup_{e\in F}C(e)$. Exactly two colors are free, meaning neither ordinary nor in $L$.

Maximize $(|S|-|F|+1,|S|)$ lexicographically over these configurations with fixed $e_0$. Direct the path from $a$ to $b$. If $h$ is free in $S$ and $q\notin S$, then for any ordinary $u\to v$, none of $uv,av,bu$ admits **both** $h$ and $q$.

## Why it works

CHECKED. There are $n-2-|F|$ ordinary edges. Any $h\in S\setminus L$ completes $F$ by giving it to an edge admitting it. If a listed replacement $z$ admits both colors, erase $uv$ and insert $z$, which is a path rotation or is the same edge. Add $z$ to $F$ and $h$ to $L$. Omit $z$ and the old reserve is completable by $h$. Omit an old edge and give $h$ to $z$. The union gains at least $q$ while the reserve size increases by one. The first objective cannot fall and the second strictly rises.

## Limits

No Ore condition is needed locally. Existence of a suitable configuration, a free color in $S$ and the later degree-sum rigidity require other arguments. I did not check every exceptional graph. Maximizing over a restricted path family requires closure under the proposed rotations.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct use seen. A proposed routing of plaquette corrections would first need distinct interchangeable resources with the stated one-omission matching property. A repeated representation label carries no such capacity by itself.
