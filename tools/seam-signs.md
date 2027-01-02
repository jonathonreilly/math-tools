---
name: An independent sign test against reweighting periodic boxes
does: Separate a rewired Wilson law in total variation from every reweighting that forgets individual link signs.
use_when: A proposed density ratio sees the full collection of commutators or adjoint links but misses a symmetry broken by the new wiring.
kind: counterexample
field: Probability and lattice gauge theory
status: claimed
checked: CHECKED by hand using disjoint transverse edges and a binary entropy calculation. No claim about the pressure from this separation alone.
source: Local test from https://arxiv.org/pdf/2612.36291v1#page=21 pp. 21–23 on sign records and https://arxiv.org/pdf/2612.36337v1#page=18 pp. 18–19 on entropy. Compare LIBRARY/tools/seam-frames.md.
found: 2026-12-28
---

## Statement

**CHECKED by hand.** Let $P$ be the product of sixteen independent side-$D$ periodic SU(2) Wilson laws and $Q$ the side-$2D$ law, $D\ge3$. Use the same $\beta>0$, positive links indexed by starting vertex and direction, Haar probability and plaquette weight $\exp(\beta\operatorname{Re}U_p)$ in quaternion notation. For $P$ the sixteen cells close periodically within themselves. For $Q$ the grid closes only at $2D$.

Let $R=wP$ be any probability law where $w\ge0$ is unchanged by multiplying **any one link** by $-1$. It suffices that $w$ be invariant under the specific vertex gauge flips below. Write $m=D^2\lfloor D/2\rfloor$, $e=E_Q(1-\operatorname{Re}U_p)$ for one ordinary plaquette, and $\mathcal H(t)=-t\log t-(1-t)\log(1-t)$ with $0\log0=0$. Then
$$\|Q-R\|_{\rm TV}\ge1-4e-4/m,\qquad
D_{\rm KL}(Q\|R)\ge m[\log2-\mathcal H(\min(e,1/2))].$$
Here total variation is the supremum over events. The first bound tends to one when $D,\beta\to\infty$. No regularity, norm bound or independence of the weighting factors is assumed.

## Why it works

**CHECKED.** Use the $Q$ plaquettes in the $(1,2)$ plane starting at
$$(D-1,2j,k,l),\qquad 0\le j<\lfloor D/2\rfloor,\qquad 0\le k,l<D.$$
The transverse edge on the far side starts at $(D,2j,k,l)$. Under the **old** wiring this is the only link in that plaquette belonging to the neighboring cell. The transverse edges form a matching there. A gauge flip by $-1$ at this starting vertex in that cell reverses just the chosen trace among the $m$ traces. It preserves both $P$ and $w$. All signs are therefore jointly uniform under $R$, by transitivity of these flips on sign patterns. Zero traces are Haar null, hence null under all three laws.

Let $N$ count negative traces. Under $Q$ Markov's inequality gives $E_QN\le me$, even with full dependence. Thus $Q(N\le m/4)\ge1-4e$. Under $R$, $N$ has mean $m/2$ and variance $m/4$, so $R(N\le m/4)\le4/m$. This proves the first claim. Project relative entropy onto the sign vector by conditional Jensen, obtaining at least $m\log2$ minus its entropy under $Q$. Subadditivity bounds the latter by the sum of the marginal binary entropies, giving the second claim. Uniform $e\to0$ is shown in [center-spectrum](center-spectrum.md).

## Limits

The argument tests the **law**, whereas a pressure comparison may retain an exact signed correction while estimating only a scalar. An observable involving an unpaired fundamental loop can break the symmetry. The library's seam-frames test bounds free-energy losses of two specific procedures based on old gauge-invariant records. This test allows a weight that is not gauge invariant and measures its best possible agreement with the new law under the stated sign symmetry.

## Tried on

- Yang–Mills (2026-12-28). CHECKED · Every ordered product in [loop-trace](loop-trace.md) survives the flip of any single link unchanged, since each commutator and each conjugation cancels central factors. Even arbitrary joint weights of those returns on the smaller tori fail this law comparison. The proof also works for U(1) using its order-two element. ARGUED · To test a repair, inspect the far edge above. If the entire proposed change of law is invariant under its old vertex flip, the obstruction remains. A bound on the signed residual pressure is open.
