---
name: Destroying existential tests by matched finite observations
does: Proves generic failure using stable finite separation and overlap of witness sets without requiring a closed test.
use_when: A witness may choose its own charts or exceptional parameters and persists only on most of a family.
kind: local-to-global
field: Geometric evolution equations
status: proved
checked: CHECKED by Codex for the quantifiers, two exceptional losses and strict contradiction. No audit of the global spacetime comparison.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generic-Future-Inextendibility-with-Square-Integrable-Connection-Near-a-Fixed-Kerr-Spacetime-September-23-2026/paper.pdf §3, §6 matched seeds, §7 nowhere denseness | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantitative-Near-Kerr-Evolution-and-Generic-C2-Future-Inextendibility-September-23-2026/paper.pdf §2 finite-observation criterion and §9 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Generic-C1-Future-Inextendibility-Near-Rotating-Subextremal-Kerr-Spacetimes-September-23-2026/paper.pdf §§3, 8–9
found: 2026-12-28
---

## Statement

PROVED in these applications. Abstract form of the argument. Let \(X\) be Baire, with a bad set covered by countably many \(E_i\). Fix \(i\) and \(d\in E_i\). Assume arbitrarily late finite experiments give \(d_T\to d\) (or can be put in any chosen neighborhood at sufficiently late times), an open neighborhood \(U_T\) of \(d_T\), a finite measure space \(P_T\), a signal set \(I_T\subset P_T\) of measure \(>m>0\), and observations \(D_T(d'),D_T(d)\) on the same parameters. Require

1. For every \(d'\in U_T\), \(\|D_T(d')-D_T(d)\|>a_T>0\) on \(I_T\).
2. For the base and for each \(d'\in U_T\cap E_i\), witnesses imply \(\|D_T\|\le b_T\) except on sets whose **combined** measures on \(I_T\) are less than \(m\). Require \(2b_T\le a_T\).

Then every \(E_i\) is nowhere dense and the complement of the bad set contains a dense countable intersection of open sets.

## Why it works

If the closure had interior, take \(d\) in the piece inside that interior. Place a finite experiment there, then shrink \(U_T\) inside it. Density supplies a second member of the same piece in \(U_T\). The two good sets intersect on the signal set, contradicting the triangle inequality. The size of the neighborhood is allowed to depend on the finished experiment.

In the weak-exit proof the same numerical terminal states are pulled back by two injective Hamiltonian section maps. Both preserve canonical section volume since the shell flow annihilates the restricted symplectic form. The common starting tube has more than \(0.95\) of the reference seed volume. Each witness misses less than \(0.01\) of its own volume and the volume ratio tends to one. CHECKED. Even charging \(0.04\) in total leaves \(0.91\) per slice. A phase set occupying over half the time interval leaves more than \(0.455\) times the reference product volume, before two vanishing transport exceptions. The witnesses need no common chart.

The simpler \(C^2\) case uses a countable bound on lifetime and parallel-frame curvature. Strict failure is witnessed on a compact segment. With finite order fixed first, a returning beam of frequency \(\lambda\) and amplitude proportional to \((Y\lambda)^{-2}\) produces an order-one tidal change at boost \(Y\) while its initial seminorm tends to zero. The constraint repair protects early data. The \(C^1\) case uses signed transport violations.

## Limits

Without common parameter maps or a positive margin in measure the witnesses could miss each other. The finite-segment construction must work for every neighborhood in one fixed Baire space. Residuality gives no probability estimate.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. A generic action or a dense set of bare couplings can miss the prescribed refining sequence. Failed as a selection principle without quantitative control along that same sequence.
- Strong cosmic censorship for other black hole backgrounds — ARGUED, untested. First establish positive-measure exit families and volume control of both observation maps.
