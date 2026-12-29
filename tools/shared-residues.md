---
name: Condition on shared prime powers and transfer only differences
does: Computes tiny biases in iterated modular updates without enumerating the full joint period.
use_when: All inputs are reductions of one integer and the output is almost exactly uniform.
kind: counting
field: Combinatorial probability
status: proved
checked: Codex derived the lift and boundary cancellations and separately computed isolation chains and one exact bias for multiplier one. The all-unit classification was not replayed.
source: https://doi.org/10.5281/zenodo.25648236 §§2–5, pp. 2–6, Lemmas 2–3 and (4.1)–(4.3)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(c\) be uniform modulo a common multiple of a list of positive moduli. Apply \(Z\gets[bZ+c]_j\) in order, for integer \(b\), writing brackets for least nonnegative residues. Suppose the state entering a suffix is independent of the joint input residues on it. Any modulus coprime to every other modulus there gives a uniform output independent of all later inputs. Resume immediately after it.

For a remaining block \(j_0,\ldots,j_m\) with independent uniform entering state on \([0,a)\cap\mathbb Z\), put
\[
 d_i=\operatorname{lcm}_{l\ne i}\gcd(j_i,j_l),\quad h_i=j_i/d_i,\quad M=\operatorname{lcm}_i d_i .
\]
Use empty lcm one. Set \(j_{-1}=a,d_{-1}=1,V_{-1}(0)=1\). For each \(0\le y<M\) iterate
\[
 V_i(r)=\sum_{0\le x<j_{i-1},\ bx+y\equiv r\bmod d_i} V_{i-1}([x]_{d_{i-1}}),\qquad 0\le r<d_i .
\]
The final probability of label \(t\) equals \(\sum_y V_m^{(y)}([t]_{d_m})/(aM\prod_i h_i)\).

For a zero-sum vector at step \(i-1\ge0\), if \(p=d_{i-1}, q=d_i,\ (p,q)=(b,q)=1\), the same transfer needs only \(0\le x<p[h_{i-1}]_q\). A final difference between labels \(r,r-bp\bmod q\) needs only the signed ends of the input interval and its translate by \(p\), even for uncentered vectors.

## Why it works

**CHECKED.** The isolated input is uniform even after fixing the entering state and every other input. For each prime, the second largest exponent among the moduli is its exponent in \(M\) (pad by zero). Thus the \(h_i\) are pairwise coprime and \((M/d_i,h_i)=1\). Conditional on \(c=y\bmod M\), the lifts are independent uniform choices by the Chinese remainder theorem. Each admissible predecessor gives exactly one lift to a specified output. A complete length \(pq\) contributes the sum of the previous vector once per residue. For the difference, shifting \(x\) by \(p\) preserves weights and aligns the congruences.

**CHECKED · application.** With moduli \(1,\ldots,n\) starting at zero, isolation suffices for all \(n<2200\). At 2200 it reaches 2183. For 2184 through 2200, \(M=360360\), final \(p=3,q=440\). For \(b=1\) I computed the final difference functional on each of the 440 shared classes, then propagated positive prefix counts for its four nonzero classes. This gives
\[
 \Pr(0)-\Pr(437)=1739/\big(2183\operatorname{lcm}(2184,\ldots,2200)\big).
\]
The four parities in increasing class order are \(0,0,1,0\). See work/residues.py and work/residues.log. **CITED** the separate enumeration of 69120 units in §4.3.

## Limits

No isolated index does not imply a bias. Dropping a constant before propagating differences requires that its contribution be uniform **after averaging over** \(y\). Here the omitted uniform state at 2184 is independent of subsequent inputs, so isolation at 2197, 2199 and 2200 proves this. Centering anew at each conditional step without that proof can change the answer. The method can still cost order \(M\).

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open only as a finite model check.** For a center-flux sum, translate by a sector period and check that the weights match on the common domain. One changed plaquette action there kills the endpoint-only calculation. The independent lifts have no direct analogue for generic Wilson links.
- **ARGUED · Josephus survivor bias (2026-12-26), worked.** A block translation preserving every pairwise gcd and the shortened transfer lengths preserves the centered numerators when the entering state is again uniform and the first centered vector agrees. Section 5 uses this to propagate the counterexample.
