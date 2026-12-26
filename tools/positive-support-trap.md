---
name: Trapping positive continuations in a proper support
does: Force a common omitted generator and conjugate a height stabilizer into a proper subgroup.
use_when: Positive extensions are directed inside a height bound but repeated use of every generator forces escape.
kind: rigidity
field: Artin monoids and stabilizers
status: proved
checked: CHECKED by Codex by cancelling the terminal factor and solving for a stabilizer element.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Parabolic-intersections-in-Artin-groups-September-23-2026/paper.pdf — §7.3, common extension and proper support (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Parabolic-intersections-in-Artin-groups-September-23-2026/build/sections/07_spherical.tex#L478-L638)
found: 2026-12-26
---

## Statement

PROVED for the spherical argument. CHECKED abstract form. Let $P$ be a submonoid of a group $G$ generated as a monoid by a finite nonempty set $Y$, with well-defined word support (set of occurring generators). Let $h:G\to L$ with $L$ totally ordered satisfy $h(pa)\ge h(a)$ for $p\in P$. Suppose each $a,b\in G$ has $u=pa=qb$ for $p,q\in P$ with $h(u)\le\max(h(a),h(b))$. Suppose no infinite sequence $a_0=1$, $a_{n+1}=w_na_n$, $w_n\in P$ of full support, stays at height $\le h(1)$. Then some $p\in P$ of height $h(1)$ and one $J\subsetneq Y$ satisfy
$$
 h(bp)\le h(1),\ b\in P\quad\Longrightarrow\quad\operatorname{supp}b\subseteq J.
$$
Any subgroup $H$ preserving $h$ by right multiplication lies in $p^{-1}\langle J\rangle p$.

## Why it works

Otherwise at every permitted $p$ choose, for each generator $i$, one permitted continuation $b_i$ using it. Take a common left extension of all $b_ip$ by iterating the pair hypothesis. Cancel $p$ on the right. The resulting positive multiplier contains every $b_i$ as a right divisor, so has full support. Iterate to contradict escape. For $s\in H$ take a common extension $cp=dps$. Both $cp$ and $dp$ have permitted height. Thus $s=p^{-1}d^{-1}cp$ with $c,d$ supported in $J$.

The manuscript obtains directedness by cancelling common left atoms until a new highest cohomology class would detect a forbidden common divisor. For escape it lowers the cochain ceiling once per full support word. A uniform bound on nonzero arrow paths empties one generator layer per bounded interval of vanishing tests.

## Limits

A different missing generator for each word does not suffice. Without height control on the common extension the forced full-support multiplier can leave the sublevel. I did not reprove the spherical coefficient-path bound or the full faithfulness result.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no evident use. Blocking in different orders has no established common positive extension preserving the pressure threshold.
