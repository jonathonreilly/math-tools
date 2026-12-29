---
name: Predictable covers for adaptive matroid flats
does: Control post-selected signed visit counts by the rank and the number of visits.
use_when: The labels depend on past signs but the target flat may depend on the entire path.
kind: concentration
field: Online selection and matroids
status: claimed
checked: CHECKED by Codex with a counterexample to the stated miss bound and an expectation repair below.
source: https://hexagonmath.org/2612.07479v1 Discrepancy for adaptively visited flats, cover and local lemmas
found: 2026-12-27
---

## Statement

ARGUED in the source. CHECKED with the local repair below. Let $X_t$ be labels in a finite matroid or a dummy in no set, chosen from an independent seed and past iid fair signs before $\sigma_t$ is revealed, $1\le t\le N$. For nested flats $D\subseteq C$ write $F=C\setminus D$, $m(F)=\sum_t1_F(X_t)$. For integers $h\ge1,1\le m\le N$,
$$
\left\|\sup_{\operatorname{rank} C\le h,\ m(F)\le m}
\left|\sum_t \sigma_t1_F(X_t)\right|\right\|_{16}
\le C_0\sqrt{mh\log(eN/m)}
$$
with universal $C_0$. The supremum ranges over both flats.

## Why it works

PROVED construction. At scale $0<q\le N$ independently mark slots with probability $p=\min(1,8h/q)$, then choose uniformly a subset of at most $h$ marked slots. Store labels at chosen slots **before** predicting the current label from the closure of stored labels. This is predictable. On a fixed path and target flat, one allowed subset stores precisely the marked members increasing stored rank.

CHECKED correction. The number of unmarked misses need not be at most $h$. Repeat one nonloop in a rank-one flat and leave the first two slots unmarked with $p<1$. Instead let $I_t$ indicate membership outside the previously stored closure but inside the target. Conditional on the fixed sign path and seed it depends on earlier marks only. With mark $M_t$,
$$p\,\mathbb E\sum I_t=\mathbb E\sum I_t M_t\le h.$$
Thus expected misses are at most $h/p=q/8$ if $p<1$, and zero if $p=1$. Markov at $q/2$ misses and $4pN$ marks leaves probability at least half. Counting possible subsets gives mass at least $\exp[-O(h\log(eN/q))]$ within $q/2$ mistakes. Use independent rules for the two flats and subtract by masking.

PROVED continuation. At scale $q_i=m2^{-i}$ integrate the predictable exponential inequality for adjacent rules $v,w$ with variance cost $\sum(v_t-w_t)^2$ before restricting to the good pathwise balls. Jensen costs their negative log masses. Starting with zero, the adjacent conditional means telescope to the target when $q_i<1$. The tail at probability $O(e^{-x})$ costs a sum of order $\sum_{i\ge1}\sqrt{m2^{-i}(x+h\log(eN/m)+hi)}$, giving the stated moment.

## Limits

The source's two-sign union estimate can absorb a factor two in the tail constant. Current-sign-dependent labels break predictability. No audit of the separate rare-item rule or full online guarantee.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct use seen. A post-selected flat of constraints could fit only if one can expose independent signs before the next label. Coupled loop orientations do not supply these automatically.
