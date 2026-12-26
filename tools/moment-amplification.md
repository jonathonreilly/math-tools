---
name: Trace amplification by spectral multiplicity
does: Absorb an exponentially large rough trace loss at a bounded increase in moment order.
use_when: Large singular values in the unresolved band must occur in many copies and scales split by halving log size.
kind: multiscale
field: Spectral theory and random walks
status: proved
checked: Derived the two-band estimate, the rounded-scale product and the missing base requirement (Codex, by hand)
source: OpenAI 238 [§4, balanced split amplification lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Compatibility-entropy-and-the-spectrum-of-a-Thorp-sweep-September-26-2026/paper.pdf) and OpenAI 238 [§5, moment induction](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Random-subspace-tests-and-trace-smoothing-for-coordinate-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED in the regular representation. CHECKED numerical form. Let $Z_d(p)=1+\sum_j s_{dj}^p$ with finite lists $0\le s_{dj}\le1$ counting every copy. Fix $0<\epsilon<1$, $P>0$, integer $d_0\ge3$. Assume a common $P_0\ge P$ gives $Z_d(P_0)\le1+\epsilon$ for $1\le d\le d_0$. For each $d>d_0$ split the list into two classes and suppose for every $p\ge P$

- the first contributes at most $\epsilon/2$,
- every value in the second occurs at least $e^{H_d}$ times in the full list,
- $Z_{\lfloor d/2\rfloor}(p),Z_{\lceil d/2\rceil}(p)\le1+\epsilon$ imply $Z_d(\alpha_dp)\le e^{E_d}$.

If $\alpha_d\ge1,\ \delta_d>0,\ (1+\delta_d)E_d-\delta_d H_d\le\log(\epsilon/2)$ and $\alpha_d(1+\delta_d)\le1+C d^{-\gamma}$ for fixed $C,\gamma>0$, then one finite $p_*$ gives $Z_d(p_*)\le1+\epsilon$ for every $d$. One can also apply the single-step bound to countable lists with finite rough trace.

## Why it works

CHECKED. Write $t=\alpha_dp$. Every second-class $s$ satisfies $s^t\le e^{E_d-H_d}$. Keep this bound on the extra power alone and sum the rest. The entire class at $t(1+\delta_d)$ costs at most $e^{(1+\delta_d)E_d-\delta_dH_d}$. Take the larger child order and repeat. Reading a branch backwards, each parent is at least twice the child minus one. The sum of inverse powers is bounded geometrically, hence so is the product of order increases.

## Limits

CHECKED. The manuscript supplies base cases via a separate strict finite-size contraction. Omitting them lets a persistent unit mode through at a base size. A large *number of distinct* eigenvalues does not certify repetition of each one. Artificially tensoring by an identity also raises the rough trace. I did not verify all representation ranges used in either application.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. For physical transfer divide by the top eigenvalue and list the excited ratios with actual multiplicity. First isolate the trivial symmetry sectors, including scalar states and zero momentum. A single unestimated, nondegenerate excitation kills the high-multiplicity shortcut. The desired charge is for a whole band. A fixed change of exponent also changes the Euclidean length, which must be allowed by the target geometry. See the [slab test](../coverage/openai.md).
- [Cutoff for bounded-degree transitive expanders](https://math.huji.ac.il/~parzan/exp_notes.pdf#page=76) (2026-12-22). ARGUED, open here. On a Cayley family, split the regular trace at a proposed cutoff time by irreducible dimension. A vanishing fractional increase of time could pay for a rough estimate on a high-multiplicity band. First check for slowly decaying low-dimensional representations. A matching TV lower bound would still be needed.
