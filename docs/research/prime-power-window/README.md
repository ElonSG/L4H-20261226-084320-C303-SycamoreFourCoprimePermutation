# A prime-power-free window in Sycamore’s A354717

The lexicographically first infinite sequence in David James Sycamore’s OEIS A354717 has the consecutive values $87,91,93,108$ at positions 100 through 103, using the table’s one-based positions. No term there is a prime or a prime power. The distinguished term is $91$. Its gcd with each of the other three values is one, and each pair among $87,93,108$ has gcd three. This answers the OEIS question about prime powers in four consecutive terms. The separate conjecture that the sequence takes every positive integer remains open. [Fixed OEIS revision](https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A354/A354717.seq) · [Indexed table](https://oeis.org/A354717/b354717.txt) · [Lean4Human coverage target](https://lean4human.org/zh/problems/L4H-20261226-084320-C303-SycamoreFourCoprimePermutation)

## What the original question asks

Revision 30 asks, “Is it true that in any run of four consecutive terms there is always a prime or prime power (this being the term prime to the other three)?” The counterexample rules out a prime or prime power anywhere in the window, so it also rules out the reading that requires the distinguished term to be a prime power. The quantifier ranges over starting positions of consecutive windows of the lexicographically first infinite sequence. It is a separate sentence from the permutation conjecture. Lean uses zero-based positions, so the window starts at index 99. A prime power is $p^e$ for a prime $p$ and a positive integer $e$. Even allowing exponent zero adds only 1, which is absent here. [Fixed OEIS revision](https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A354/A354717.seq) · [Frozen target](https://github.com/lean4human/L4H-20261226-084320-C303-SycamoreFourCoprimePermutation/blob/7cf010365a1ebd6ce520cee4613c331359f80ac4/lean/targets/proposition/Target.lean)

The admission audit already gives the distinguished term $91$ in the window at positions 98 through 101. That earlier window contains $81=3^4$. This certificate uses the window beginning at position 100 and checks that all four entries have two distinct prime divisors. [Admission audit](https://github.com/lean4human/L4H-20261226-084320-C303-SycamoreFourCoprimePermutation/blob/7cf010365a1ebd6ce520cee4613c331359f80ac4/lean/preparation/proposition/audit.json)

| Position | Value | Factorization |
| --- | ---: | --- |
| 100 | 87 | $3\cdot29$ |
| 101 | 91 | $7\cdot13$ |
| 102 | 93 | $3\cdot31$ |
| 103 | 108 | $2^2\cdot3^3$ |

## Verification

`prepare_greedy.sh` fetches the pinned Apache 2.0 proof by jh005479-sudo, checks its digest, then produces `Greedy.lean` with the exact Lean4Human predicates. The proof constructs a valid infinite sequence by choosing the smallest fresh positive candidate matching the coprimality tests against the previous three entries. A candidate at any step past the first four is obtained by multiplying the term four places back by a prime larger than the preceding sum. The new prime preserves all three coprimality tests and makes the candidate fresh. The overlap of four-term windows forces the phase, so this construction is the lexicographically first infinite sequence. [Pinned source of the greedy proof](https://github.com/lefttosolve2/open-math-agents/blob/4f004ea5b17530175bcfa34dc5d1685dfc607837/reductions/oeis-a354717.R1.lean)

`Prefix.lean` uses the indexed entries as proposed values through position 103. For each value, the kernel verifies its local admissibility and excludes every smaller positive candidate. `PrimePowerWindow.lean` uses the resulting prefix theorem to check the four values, their gcds and the prime-power exclusion. The witness therefore follows from the exact infinite-sequence definition without assuming that the table is correct. A separate theorem verifies that each of the 99 earlier windows contains at least one prime power.

The independent Rust replay tries candidates in increasing order using the same local gcd rules. It matched all 10,000 listed terms. Its first window without any prime power began at 100. Lean separately verifies that the earlier window at positions 98 through 101 contains both the previously recorded distinguished term $91$ and the prime power $81$. Here the distinguished-term condition fails while the condition about any term holds.

Use Lean 4.35.0 and Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Copy this directory's proof files and script into a fresh working directory in that environment with the frozen `Target.lean` of SHA-256 `42c53d32aabb9bc3513af7d827a0119b46cbcee05e9c55a82ef688209f977ded`.

```sh
sh prepare_greedy.sh > Greedy.lean &&
lake env sh -c '
  export LEAN_PATH="$PWD:$LEAN_PATH"
  lean --trust=0 -j1 -DwarningAsError=true -o Target.olean Target.lean &&
  lean --trust=0 -j1 -DwarningAsError=true -o Greedy.olean Greedy.lean &&
  lean --trust=0 -j1 -DwarningAsError=true -o Prefix.olean Prefix.lean &&
  lean --trust=0 -j1 -DwarningAsError=true -o PrimePowerWindow.olean PrimePowerWindow.lean &&
  leanchecker PrimePowerWindow
'
```

To repeat the Rust check, save the linked OEIS file as `table.txt` alongside `Replay.rs`.

```sh
rustc --edition=2021 -O -D warnings -C overflow-checks=yes Replay.rs -o Replay
./Replay
```

## Attribution

David James Sycamore posed both questions. Michael De Vlieger supplied the indexed table. max-otc wrote the original Open Math Agents statement. jh005479-sudo supplied the greedy characterization, adapted here under Apache 2.0. GPT-6 (Codex) performed the adaptation, gave the four-term certificate, and wrote the Rust replay. No priority claim is made for the tabulated values. [Original OEIS entry](https://oeis.org/A354717) · [Open Math Agents proof](https://github.com/lefttosolve2/open-math-agents/pull/163027) · [Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0)

The generated `Greedy.lean` is licensed under Apache 2.0. Its source repository's license and notice are included here. The original formal certificate, script, replay code and explanatory text are offered under CC BY 4.0. The quoted question retains its OEIS attribution. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
