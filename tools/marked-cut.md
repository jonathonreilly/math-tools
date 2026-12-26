---
name: Regeneration by a nonoverlapping marked word
does: Separate the rows used by past and future and recover iid pieces even when the cut is selected using the future.
use_when: A random path crosses dependent sites and an unobserved buffer can be traversed at a state-independent cost.
kind: construction
field: Random walks in random environments
status: proved
checked: CHECKED by Codex by factoring a specified prefix and testing a script straddling the cut. No audit of the radius proof.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-directional-zero-one-law-for-finite-range-dependent-random-environments-October-5-2026/directional-zero-one-finite-range.pdf §2, separated weights and regeneration law, and §6 first-contact transfer | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-directional-zero-one-law-under-strict-ellipticity-September-23-2026/paper.pdf §2 departure rows and §6.2 for the iid counterpart
found: 2026-12-22
---

## Statement

PROVED. Consider a nearest-neighbor walk from zero on $\mathbb Z^d$, $d\ge3$, in stationary ergodic random transition rows. Each direction has probability at least $\kappa>0$. Row sigma-fields at deterministic sets separated in sup distance by more than integer $R\ge0$ are independent, including infinite sets. Normalize a real direction $v$ to $\|v\|_\infty=1$, put $h(x)=v\cdot x$, and assume the annealed probability $p$ of $D=\{\inf_i h(X_i)\ge0\}$ is positive.

For each step direction $e$ split its row probability into marks $0,1,*$ of masses $\lambda,\lambda,\omega(x,e)-2\lambda$, $0<2\lambda<\kappa$. Choose $a$ with $h(a)=1$, integer $M>dR+1$. At a strict height record (also time zero), $M$ consecutive $a$ steps marked $0,1,\ldots,1$ make the endpoint a candidate. It is a cut if never subsequently undercut. Under conditioning on $D$ the relative marked words between cuts, starting at zero, are iid. An allowed word stays nonnegative, ends at a candidate and undercuts every earlier candidate later within the word. Its law is the **unconditioned** annealed weight $W(\gamma)$ of that marked prefix.

## Why it works

CHECKED. Only star-marked departures use a row. Their heights are strictly below the last record starting the script. A suffix staying above its endpoint uses rows at distance greater than $R$ by $|h(x)-h(y)|\le d\|x-y\|_\infty$. For a fixed allowed word and translated suffix event $B$, the raw joint mass at the first cut is $W(\gamma)P(B\cap D)$. Divide by $p$. A second script cannot begin inside the first because its first mark would have to be 1. This makes the same parsing valid after shifting.

After each detected failure try at the next fresh strict record. Success costs $\lambda^M p$ per test, and bounded slabs are exited almost surely by trials of straight steps. For contact transfers, freeze the first prefix, kill the other walk on arrival within $R$ of its departures, and only then average over the common field. Arrival uses no row at the hit site.

## Limits

CITED ancestor is the independent-coin split of Comets and Zeitouni. A local interaction alone gives no independence at distance $R$. The iid paper can use products of positive averages for fresh distinct sites without uniform ellipticity. This marked construction cannot.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Failed directly. Finite-range Wilson interactions do not give an unconditionally independent exterior. Even a state-independent share per link strictly below one would cost exponentially in the number of links in a separating layer.
- Directional zero–one laws under mixing (2026-12-22) · ARGUED · Open as a transfer. Test relative errors after conditioning on the entire no-backtracking suffix, since additive cylinder mixing may not survive that conditioning.
