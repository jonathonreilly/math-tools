---
name: Volume of repeated observations with sparse resets
does: Enclose a high-dimensional observation record in a union of controlled ellipsoids even when observations coincide.
use_when: Many readings of a contractive evolution share bounded input energy and only a few steps replace coordinates.
kind: bound
field: Kinetic theory
status: proved
checked: CHECKED by Codex through row norms, the support function and the trace bound including singular maps.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hard-sphere-fluctuations-on-the-regular-Boltzmann-lifespan-September-23-2026/paper.pdf §7.6, common enclosure of velocity records (05-cutoff.tex, lines 833–934)
found: 2026-12-22
---

## Statement

PROVED in the proof. Fix a velocity computation with input $u$ in a Euclidean ball of radius $\sqrt P$ about zero, $P\ge0$. Ordinary updates are fixed orthogonal maps or coordinate projections. At $s$ specified exceptions erase and replace at most two triples each, each replacement of norm $\le\sqrt P$. Read $q\ge1$ coordinate triples at prescribed stages, allowing repeats. The set of all concatenated records has a measurable enclosure of $3q$-volume at most
$$
 C_s[(1+P)(1+q)]^{Cs}\big(C\sqrt{(1+P)/q}\big)^{3q}.
$$
Here $C$ is absolute. The lemma states the weaker base $C\sqrt{1+P/q}$. The enclosure is common to all numerical event times giving the same maps and observation order.

## Why it works

For replacement vector $a$ of dimension at most $6s$, write the record $Au+d(a)$. Each row of $A$ has norm at most one by contraction. Net the replacement ball of radius $\sqrt{2sP}$ at mesh $c_s/\sqrt{1+q}$. Propagating each reset error by contraction gives a total record error at most $\sqrt{qs}$ times the mesh, hence at most 1. For $s=0$ use one center. Around each center the required set is inside $AB(\sqrt P)+B(1)$ where $B(r)$ denotes a centered ball of the appropriate dimension. Its support in direction $\xi$ is at most $\sqrt{2\xi^T(I+PAA^T)\xi}$. With $m=3q$, $\mathrm{tr}(AA^T)\le m$ gives $\det(I+PAA^T)\le(1+P)^m$. Multiplying by $2^{m/2}(C/\sqrt m)^m$ and the net size proves the estimate.

## Limits

The volume estimate gives no pushforward density bound. One repeated triple can make the pushforward singular. Fix scattering normals and the graph first. A union over unrelated maps or over many exceptional events can consume the entire gain.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Try with repeated linear observations of a gauge-fixed small-field block and a bounded number of exceptional links. Kill it by checking the squared row norms over refinement, including reconstruction. A divergent average or an extensive reset count defeats this estimate.
