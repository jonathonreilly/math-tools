---
name: Exponential forgetting by a choice of cut
does: Turns coercive energy gain and a decaying interpolation error into a competitor losing exponentially little in the collar width.
use_when: Pasting two candidates costs mismatch near the cut but removes mismatch on the far side.
kind: multiscale
field: Constructive quantum field theory
status: proved
checked: Codex derived the scalar lemma below by hand from the displayed cut estimate. Field estimates and Lean unchecked.
source: https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov, Goldstein and Guevara, Lemma 6.2, pp. 43–44, especially (6.8).
found: 2026-12-28
---

## Statement

Let $a_0\ge\cdots\ge a_m\ge0$, $m\ge1$, $b_i=a_{i-1}-a_i$. Suppose the gain $g_j$ for each admissible cut $1\le j\le m$ satisfies, with $c,C,\nu>0$,
\[
 g_j\ge c a_j-C\left(\sum_{i=1}^m e^{-\nu|i-j|} b_i+
                 e^{-\nu j}a_0+e^{-\nu(m-j)}a_m\right).
\]
Then $\max_j g_j\ge -C'e^{-\eta m}a_0$ for $C',\eta>0$ depending only on $c,C,\nu$.

## Why it works

If all gains are negative, multiply by $e^{sj}$ and sum for $0<s<\nu/2$. With $A=\sum_{j=1}^m e^{sj}a_j$, the summable kernel gives $cA\le C_1(a_0+\sum e^{si}b_i+e^{sm}a_m)$ uniformly for such $s$. Summation by parts gives $\sum e^{si}b_i=e^s a_0+(e^s-1)\sum_{i<m,\ i\ge1}e^{si}a_i-e^{sm}a_m$. Absorb the middle term by taking $s$ small. Hence $a_j\le C_2 e^{-sj}a_0$. Use the cut at $j=m$ and sum the geometric kernel once more.

## Limits

The original field argument must first construct competitors and prove the gain estimate with the same energy normalization at every scale. An uncontrolled noise mismatch destroys that input. The statement here isolates the scalar step.

## Tried on

- A Wilson trace defect (2026-12-28). Lemmas 5–6 of astra63-polyakov.md give a geometric version. Choose one inward and one outward cut, paying each from its half of the annuli erased between them. The error is exponentially small in the number of available annuli. This gives a power saving in the log cost in (42).
- Four-dimensional Wilson blocking (2026-12-28). One would need the coercive comparison at fixed averages through the intermediate couplings. Open. A bound at only one weak scale cannot be iterated there.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
