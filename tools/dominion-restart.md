---
name: Uniform prefix losses for dominion extraction
does: Force an opponent winning region to retain a winning piece after deleting a priority attractor.
use_when: A recurrent qualitative target interrupts strategies with only asymptotic payoff guarantees.
kind: local-to-global
field: Mean-payoff parity games
status: proved
checked: CHECKED by Codex for interrupted rounds, the closure direction and a missing-hypothesis example
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mean-payoff-parity-games-in-quasipolynomial-time-October-5-2026/mean-payoff-parity.pdf §§3–4, strategy combination, dominion extraction and reduced recursion
found: 2026-12-22
---

## Statement

PROVED · In a finite total turn-based perfect-information arena with signed integer rewards, Max requires both nonnegative liminf mean reward and even least priority recurring infinitely often. Min wants the complement. A $J$-dominion is a set where $J$ can stay and win from each start. Fix a nonnegative integer lower bound $d$ for priorities. Put $P=$ Max for even $d$, Min otherwise, and $Q$ the other player. Remove the vertices from which $P$ can force a visit to priority $d$, leaving $R$. If $d$ is even require Max to win ordinary mean payoff everywhere. Every nonempty $Q$-dominion $D$ contains a nonempty $Q$-dominion of the game restricted to $R$.

## Why it works

PROVED · Within $D$ remove the same attractor computed internally. The remainder is closed under all $P$ moves and avoids the target, so lies in $R$. If it has no $Q$-win, determinacy in §3 gives $P$-wins throughout it. For odd $d$, restart there after each visit, forcing another target on exit. For even $d$, play an ordinary mean strategy for $j$ edges in round $j$, then the residual conjunction strategy until exit, then force the target. Infinite completion settles parity, and a last infinite residual play also wins.

CHECKED · The inductive invariant is one fixed strategy with every prefix of length $t$ paying at worst $\delta t+C_\delta$ for each $\delta>0$. A positional mean strategy costs at most $B$ on any prefix by erasing nonnegative cycles. With reward magnitudes at most $W$, each interrupted round adds at most $K=B+C_\delta+(1+|D|)W$ beyond its linear loss. By time $T$ at most $1+\sqrt{2T}$ rounds contribute. Taking $\delta=\epsilon/2$ yields loss $\epsilon T+K+K^2/\epsilon$ uniformly. Thus $P$ would win in $D$, impossible. A residual $Q$-winning set lifts by closure.

## Limits

CHECKED · At even priority zero a single loop paying $-1$ is a Min dominion with empty remainder. This kills omission of the ordinary payoff test. Mere pathwise asymptotics give no common restart constant. I checked the extraction given the paper's determinacy invariant, not the entire determinacy induction.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. A sublinear number of restarts controls average loss, while even a bounded positive loss per physical block can swamp the absolute pressure tolerance.
- Polynomial-time parity games, ARGUED · The residual piece lets one halve the opponent size bound before and after one full-bound call. The number of positions for those calls remains a barrier.
