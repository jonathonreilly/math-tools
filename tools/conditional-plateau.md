---
name: A common interval of stable conditional laws
does: Choose widely separated resolutions on which every fixed coarse conditional statistic has vanishing change.
use_when: Exact disintegration of finite approximations is atomic and does not commute with the limit.
kind: multiscale
field: Ergodic theory
status: proved
checked: CHECKED by Codex by telescoping weighted martingale energies, testing calibration and bounding information per refinement. No verification of the dynamical product rule.
source: Intermediate resolutions, common plateau and sampling https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Sextic-Torus-Packets-October-5-2026/build/sections/conditioning.tex#L128-L292 | Product rule, transverse information https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Sextic-Torus-Packets-October-5-2026/build/sections/product.tex#L385-L440
found: 2026-12-26
---

## Statement

PROVED in local charts. The following probability version suffices. For each \(i\) take a countable list of pairs \((q,h)\) of random variables with \(q\) in a bounded Euclidean box, \(h\) in a compact metric space, and countably many fixed finite measurable bin partitions of \(h\). Laws may vary with \(i\). For each pair use a nested translated dyadic grid on \(q\) with one shift shared across depths. Let \(p_l\) be a bin-probability vector conditional on the depth \(l\) cell. Given \(1\le T_-\), \(T_+/T_-\to\infty\), one can choose integers
\(T_-\prec l_-\prec l_+\prec T_+\)
where each left quantity is little-oh of the next, so that for every fixed list entry
\[
 \sup_{l_-\le u\le v\le l_+}E\|p_v-p_u\|_1=o(1).
\]
This holds for fixed nested grids, or averaged over independent uniform shifts (shared shifts allowed across charts). In a joint weak limit of \(q,h,P_i\), where \(P_i\) is the full conditional law at a deterministic intervening depth for fixed or selected deterministic shifts, the conditional law of \(h\) given \((q,P)\) is \(P\).

A complementary refinement estimate for discrete nested labels \(K_0,\dots,K_T\), any conditioning \(Q\), and a finite label \(U\) is
\[
 \sum_{k=0}^{T-j}I(K_{k+j};U\mid Q,K_k)\le jH(U),\quad 1\le j\le T .
\]

## Why it works

For each entry \(E\|p_v-p_u\|_2^2=E\|p_v\|_2^2-E\|p_u\|_2^2\). Take positive summable weights of total one. Divide the log-depth interval into \(m\to\infty\) equal pieces with \(m=o(\log(T_+/T_-))\), round the common boundaries, discard both ends. An interior piece costs at most \(1/(m-2)\). Its length on the log scale diverges. For \(b\) bins and weight \(w\), the expected error is at most \(\sqrt{b/(w(m-2))}\). Uniform shifts give expected mass \(O(\rho)\) within relative cell distance \(\rho\) of walls at any prescribed depth. Markov and a diagonal selection handle countably many fixed requests.

For calibration replace \(q\) by a cell representative. Against any continuous test of the representative and \(P_i\), the sample and the recorded measure have equal integrals by conditioning. The cell diameters vanish. Pass to the limit. For the information estimate expand each jump into one-step increments, each counted at most \(j\) times. In nats, Pinsker gives mean conditional \(\ell^1\) change at most \(\sqrt{2jH(U)/N}\) averaged over any \(N\) such stages.

## Limits

The sup is outside the expectation. There is no uniform claim for growing bin families. Conditioning on all recorded laws together may break calibration. Stability alone gives no mixing. A fair bit constant across all scales can have zero increments and perfect persistence. Identifying a product law in the paper also uses contraction and a translation of tile estimates back to bounded tests.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, worth testing). Use transverse cells of a gauge-invariant boundary variable and fixed bins of an interior Wilson observable. Compare two subslabs with shared grids. Check whether a common boundary sector carries nonvanishing conditional variance on the whole chosen interval. If so, the small changes cannot bound propagation. The physical box must stay fixed while the interval is chosen.
- Furstenberg's multiplication-by-two and multiplication-by-three problem (2026-12-26, ARGUED, untested). Compare finite approximations at different transverse depths. The zero-entropy case lacks the positive segment estimate used here.
