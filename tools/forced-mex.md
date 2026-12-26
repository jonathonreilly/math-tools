---
name: A forced move core for periodic mex sequences
does: Construct subtraction games with identical nim values but unbounded separation between minimal and minimum table sizes.
use_when: A forbidden difference set can protect every value class and a few moves can supply every nonzero lower option.
kind: construction
field: Combinatorial game theory
status: proved
checked: CHECKED by scan author by recomputing allowed differences, residual covers and the lower-option table.
source: https://arxiv.org/pdf/2612.40476v1 Theorem 1 and §§2–3 pp. 2–3
found: 2026-12-26
---

## Statement

PROVED. A heap of size $n\ge0$ permits subtraction of any $d\le n$ from a fixed set $S$ of positive integers. Its value is the least nonnegative integer missing from its option values. Fix integer $a\ge2$, $p=5a+1$, $Z=[0,a-1]\cup\{3a\}$, $F=\{a,2a,3a+1\}$. The zero positions are precisely $Z$ modulo $p$ iff all moves reduce into $[a,2a]\cup[3a+1,4a+1]$ and $S$ contains at least one of
\[
 F\cup[a+1,2a-1],\quad
 F\cup\{3a+1+j\}\cup[a+j+1,2a-1]\quad(1\le j\le a).
\]
Intervals are integral and may be empty. These are exactly the inclusion-minimal sets, of sizes ranging from 4 to $a+2$. All realizations give the periodic word $0^a1^a2^a0\,3^{a-1}1\,4^{a-1}2$ (exponents count repeats).

## Why it works

CHECKED. Remove $Z-Z$ modulo $p$ to prevent zero-to-zero options. First-period heaps $a,3a-1,3a+1$ force the core. It misses precisely $4a+i$, $1\le i<a$, among positive-value heaps. These require individual moves $a+i$ or a high move $3a+1+j$ with $j\ge i$. The largest such $j$ determines the compulsory suffix. For mex, every value fiber lies in a translate of $Z$, so equal-value options are excluded. The moves to lower positive values in increasing target order are $(a)$ from value 2, $(2a,a)$ from 3, $(3a+1,2a,a)$ from 4. All first-period witnesses persist by translation.

## Limits

A residue representative larger than the heap cannot witness a first-period option. A zero pattern need not determine the other values in general. The enumeration polynomial was not checked.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen for the gap. The example cautions against taking an irredundant list of certificates as a size lower bound.
