---
name: Exterior fidelity test for relative momentum
does: Derive a log heat trace density bound from an exterior test on momentum differences.
use_when: Absolute momenta can move together in a sector invisible to local transitions.
kind: decay-and-gaps
field: Mathematical physics
status: conditional
checked: none
source: [Relative thermal spectrum](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/relative-thermal.tex) §§1–2, main theorem [2026-12-19 L463](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L463)
found: 2026-12-19
---

## Statement

Take periodic four-dimensional Wilson links for a compact connected matrix group in a fixed faithful unitary representation, Haar probability, normalized real trace action, same positive coupling for comparison boxes at each side $L\in4\mathbb N$ and mesh $h$ with integral inverse. Assume pressure per four-volume $p_h(r)-p_h(L)\le C_r$ eventually on each fixed cube sequence $r\downarrow0$, uniformly in large $L$ after mesh removal. Normalize the time transfer to norm one. For a joint energy and momentum basis $u_i$ on its positive space require at each large $L$ and each $\eta>0$ that $\sup|\langle u_j,(I\otimes D)u_i\rangle|\to0$ as $h\to0$ over contractions outside the transverse slab $|y|<d/4$, fixed $d\in8\mathbb N$, and pairs $E_i,E_j\le aL^3$, $|[k_i-k_j]_h|\ge E_i+E_j+b_L+\eta$ for some $a>0,b_L\ge0$ subextensive. Here $k$ is the $x$ momentum reduced to the mesh Brillouin zone. Then $\limsup_L\limsup_h L^{-3}\log\sum e^{-tE_i}=O(t^{-1/24})$ as $t\to\infty$.

## Why it works

The supremum over exterior contractions is the root fidelity of slab reductions. A transverse cut costs only area in the log trace. Reflection controls the dimension needed to approximate the reductions. A weighted Gram matrix and shifted period exchange keep the pressure.

## Limits

The contraction may depend on the pair and mesh. An area cost is harmless in density and potentially fatal in a single-box estimate.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. No physical trajectory estimate of the exterior supremum is supplied. A density bound can hide isolated soft states.
