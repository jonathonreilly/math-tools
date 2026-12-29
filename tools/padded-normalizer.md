---
name: Self-referential normal forms with a strict length budget
does: Builds a total contextual normalizer from equality tests that can call the normalizer at smaller budgets.
use_when: A presentation must encode its own operations and shortening a word may increase its computational cost.
kind: logic
field: Combinatorial algebra and computability
status: proved
checked: Codex checked the bounded induction, erasing overlaps, selector spacing and the last compiler comparison by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-algebraic-envelopes-and-the-Boone-Higman-conjecture-September-23-2026/paper.pdf §§6.1–6.2, 7 and Appendix A.3–A.5 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Simple-F-infinity-overgroups-of-groups-with-decidable-word-problem-September-23-2026/paper.pdf §§3.4–3.6
found: 2026-12-28
---

## Statement

**PROVED** in two realizations. Here is the code-table lemma with the parameters of the simple-overgroup version. On a fixed finite ordered alphabet reserve an absorbing zero letter. From any program index $e$ effectively specify finitely many disjoint code families, each using its own alphabet, with unique start and end markers absent internally. Allow countably many symbols with nonnegative integral cost $c$, computable codes of length at least $10c+2$, and effective recognition and enumeration through any length. Costs add. Assume the following conditional tests, specified uniformly without running the indexed program during their construction.

If the word function $f_e$ is total, length nonincreasing and satisfies $f_e(xf_e(w)y)=f_e(xwy)$ through input length $3d$, then within each family one can classify strings of cost at most $d$ up to equality and recognize zero (if present). The empty string denotes the identity, distinct from zero. Equality is an equivalence compatible with substitution when **each** entire string fits the bound, zero absorbs in contexts, and tests agree across valid budgets. Only calls through $3d$ are needed. Then some index gives a total contextual $f_e$ on all words, with stable confluent reduction on every length ball. In each family equality of normal forms of codes agrees with tested equality.

## Why it works

**PROVED.** At input length $n$ enumerate every nonempty whole code string of length $\le n$ within one family. Replace by zero or its shortlex minimum among equal strings no longer than itself (include empty, omit trivial rules). Add zero absorption on both sides. Fix a deterministic reduction order. CITED Kleene recursion supplies equality of partial programs, without first claiming termination.

**CHECKED.** At $n=0$ do nothing. Otherwise $3\lfloor n/10\rfloor<n$ supplies all tests including candidate comparisons. Each rule depends only on its own length. Any two overlapping code rules have an aligned union within a family. The original and either rewritten union fit the cost budget separately. If nonzero, the original minimum is still available to each branch since the branch itself was a candidate. Join inside the union before using any adjacency exposed by deletion. Zero propagates. Disjoint moves commute, shortlex descends, and confluence follows (CITED Newman). Normalizing inside a context now proves the contextual law needed at the next length.

**PROVED** finite-envelope variant. Use fixed blocks of length $D_0>2$ with a unique start marker and grades at most two. The smaller budget is $2\lfloor n/D_0\rfloor$. To isolate any one of finitely many distinct nonzero normal words, enumerate ordered tuples of distinct zero-free words. For each tuple choose $N$ larger than all its body lengths, the stage index and every earlier potential envelope length. If all bodies are still irreducible, add
\[
 d\,l^N w_i r^N h \to
 \begin{cases}\text{empty}&i=1,\\\text{zero}&i>1.\end{cases}
\]
Use fresh markers outside codes. No shorter old envelope can cross either guard, and containment in the body was tested. Two same-stage starts cannot overlap since a second start inside the body lacks room for the left run. Thus every final tuple of normal words is selected when reached. In the contracted monoid algebra a sandwich by the guards isolates one coefficient, proving simplicity.

## Limits

The conditional tests are substantial. In Appendix A the presentation compiler treats a single raw sector literally but combines two by normalizing concatenated payloads. In a fixed tape sector search a finite weak component **excluding** quota insertion (workspace cells have grade zero). Prefer undoing an entry over terminal cleanup. When both exist, the two outputs agree inside neighbors by the contextual law. I did not verify every validator transition or the companion's full bounded matrix calculus. No practical complexity bound follows.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** A recursive certificate for blocking would need calls on strictly smaller data and stability under every boundary insertion. Padding an encoding changes neither the cutoff nor a numerical error. Kill the analogy if a replacement needs the original scale again.
- **ARGUED · Embedding questions with algorithmic constraints (2026-12-28), untested.** Start by bounding the cost of testing products after substitution, including zero-cost generators of arbitrarily long description.
