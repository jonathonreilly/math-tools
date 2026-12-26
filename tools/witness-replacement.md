---
name: Undecidability by bounded replacement
does: Turn a decider for finite objects into a uniform small-solution algorithm without computing the object attached to an unknown solution.
use_when: One can encode a solution into a small table whose witnesses all force some solution.
kind: logic
field: Universal algebra and computability
status: proved
checked: CHECKED by Codex by a finite maximum argument and expansion of the circuit gadget, without verifying the classification input.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Congruence-Lattices-Characterization-and-Undecidability-September-24-2026/paper.pdf — §§2, 14–16, circuit encoding and undecidability proof (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Congruence-Lattices-Characterization-and-Undecidability-September-24-2026/build/sections/diophantine.tex#L29-L241)
found: 2026-12-26
---

## Statement

PROVED in the lattice application. CHECKED abstract form. Let an undecidable existence problem have decidable finite candidate tests and effectively enumerable finite boxes of candidates up to height $h$. Let objects up to size $n$ form an effectively listable finite set, with a terminating listing. Positive objects are exactly those having a witness in an effectively searchable list with decidable test and computable witness size. Suppose there are total computable $N(x)$ and $B(x,m)$ such that whenever input $x$ has a solution, some positive object of size at most $N(x)$ has this property for every $m$:

$$
 \text{a witness of size }\le m\quad\Longrightarrow\quad
 x\text{ has a solution of height }\le B(x,m).
$$

Then positivity of objects is undecidable and there is no total computable uniform bound on minimum positive witness size in terms of object size.

## Why it works

With a decider, list all positive objects through size $N(x)$ and find one witness per object in finite time. Take the maximum size $M$, or zero for an empty list. Test every candidate through height $B(x,M)$. A yes instance cannot escape this box. A uniform size bound would give the same contradiction directly, taking a maximum over smaller sizes. Neither construction ever identifies the object associated to the solution.

CITED input in the paper is Diophantine undecidability. PROVED in §§14–16, weighted permutation intervals have bounded table size as a function of the number of units. A representation on $m$ points recovers cell sizes at most $60^m m!$ in one partition. Addition is equality of totals. To encode $c=ab$, take $d=a+b$, sides $E_v=16v$ and squares $Q_v=E_v^2$. Require $Q_d=Q_a+Q_b+32E_c$. CHECKED by expansion, the residual is $512(ab-c)$. One square versus two squares and 32 copies costs 35 units in this comparison, regardless of the values.

## Limits

Independent readings of different gates can satisfy incompatible equations. All readings must use the same variables. The bound on table size must ignore the unknown weights. A single absolute but unspecified integer can be hardwired in an existence proof of computability. A different unknown constant for each input cannot. I did not verify the paper's long group-theoretic alignment and counting arguments in full.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no direct use. The desired uniform estimate is on a prescribed family. There is no undecidable existence problem here to supply the contradiction.
