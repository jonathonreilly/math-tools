---
name: "Two parameters for a countable elementary submodel"
does: "Make every old element individually definable in an elementary extension using one initial point and a path code."
use_when: "A countable language allows finite-set coding and parameters may be moved to an extension."
kind: "logic"
field: "Model theory"
status: "proved"
checked: "Scan author checked finite satisfiability and decoding of directed edges with nonunique set codes."
source: "ChatGPT manuscript in Glazer's release, https://github.com/elliotglazer/astra-6-3-math/blob/b9573a37ff06921524e682c0bf228411b8c83d29/sequential-tightness/manuscript/sequential-tightness.tex#L191-L222, first lemma of §2."
found: 2026-12-23
---

## Statement

Let $B$ be a countably infinite structure in a countable first-order language. Suppose a parameter-free definable relation $R(x,u)$ admits an empty column and, for each column and point, a column obtained by adjoining that point. There is a countable elementary extension $D$ with $b_0,c$ such that $B\subseteq\operatorname{dcl}_{(D,R)}(b_0,c)$.

## Why it works

Represent directed edges by ordered pairs coded using finite columns, then finite graphs by columns of edge codes. Enumerate $B$ without repetition. Require $b_i$ to be the unique endpoint of a walk of length $i$ from $b_0$ in the graph of $c$. Each finite set of requirements is satisfied by a long enough initial path. Use countable compactness on the elementary diagram. Each endpoint is definable with its own finite formula.

## Limits

The code can be new. There is no uniform bound on formula length and no assertion that the whole old domain is one definable set.

## Tried on

- Yang–Mills mass gap (2026-12-23). Failed as a way of obtaining uniform constants for countably many fields. An elementary extension has no automatic return map controlling a Hilbert norm. Check topological continuity first.
