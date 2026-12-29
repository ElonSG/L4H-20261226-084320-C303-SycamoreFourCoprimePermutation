#!/bin/sh
set -eu

revision=4f004ea5b17530175bcfa34dc5d1685dfc607837
source_url="https://raw.githubusercontent.com/lefttosolve2/open-math-agents/$revision/reductions/oeis-a354717.R1.lean"
source_sha=23be4f621fc20e6948ab6ff68bb94bd6c8094c1d04caf3de9775fcce8811e42f
greedy_sha=fdc89a9f93fafd25405ef97dbc07f614491422c7f9f25203feb5f6ed611c72ee

scratch=$(mktemp -d)
trap 'rm -f "$scratch/source.lean" "$scratch/Greedy.lean"; rmdir "$scratch"' 0

check_digest() {
    if command -v sha256sum >/dev/null 2>&1; then
        digest_line=$(sha256sum "$1")
    else
        digest_line=$(LC_ALL=C LANG=C shasum -a 256 "$1")
    fi
    if [ "${digest_line%% *}" != "$2" ]; then
        printf '%s\n' "Unexpected SHA-256 for $1" >&2
        return 1
    fi
}

curl -qfsS --proto '=https' --max-time 30 -o "$scratch/source.lean" "$source_url"
check_digest "$scratch/source.lean" "$source_sha"

{
    cat <<'LEAN'
import Mathlib
import Target

/-!
Adapted from the first part of jh005479-sudo's Open Math Agents
reduction for A354717 at 4f004ea5b17530175bcfa34dc5d1685dfc607837.
Original source: https://github.com/lefttosolve2/open-math-agents/blob/4f004ea5b17530175bcfa34dc5d1685dfc607837/reductions/oeis-a354717.R1.lean
Apache-2.0, see LICENSE-Apache-2.0.txt and NOTICE-Open-Math-Agents.txt.
The statements below use the exact Lean4Human target's window and validity.
The order of positivity and injectivity in the frozen conjunction differs.
Three definitions have public names for the independent finite certificate.
-/

namespace FourCoprime

abbrev WindowOK := sycamoreWindow
abbrev Valid := sycamoreValid
abbrev LexLeast := sycamoreFirst

end FourCoprime

LEAN
    sed -n '37,279p' "$scratch/source.lean" |
      sed -e '/^open OMA\.S_oeis_a354717/d' \
          -e 's/^private def Compatible/def Compatible/' \
          -e 's/^private def Candidate/def Candidate/' \
          -e 's/^private noncomputable def seq/noncomputable def seq/' \
          -e 's/refine ⟨?_,fun n => (selected n).1,?_⟩/refine ⟨fun n => (selected n).1,?_,?_⟩/' \
          -e 's/hb\.2\.1 0/hb.1 0/' \
          -e 's/hb\.2\.1 n/hb.1 n/' \
          -e 's/hb\.1 e/hb.2.1 e/' \
          -e 's/if_pos/ite_eq_left/g' \
          -e 's/if_neg/ite_eq_right/g'
} > "$scratch/Greedy.lean"

check_digest "$scratch/Greedy.lean" "$greedy_sha"
cat "$scratch/Greedy.lean"
