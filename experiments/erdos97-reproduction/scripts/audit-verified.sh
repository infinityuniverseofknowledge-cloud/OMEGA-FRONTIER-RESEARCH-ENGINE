#!/usr/bin/env bash
set -euo pipefail
f="${1:?usage: audit-verified.sh LOG}"
[[ -f "$f" ]] || { echo 'FAIL: audit log missing'; exit 2; }

# This list is the exact 33 assert_standard_axioms declarations in the pinned source.
expected=(
  Proof.main_theorem
  Proof.main_quantitative
  Proof.finite_construction_plane
  Proof.finite_construction_real
  Proof.threshold_configuration_plane
  Proof.threshold_configuration
  Proof.logarithmic_index
  Proof.threshold_growth
  Proof.degreeSizeBound_growth
  Proof.degreeSizeBound_double_exponential
  Proof.eventual_minimum_degree
  Proof.eventual_localized_density
  Proof.convex_unit_distances_omega
  Proof.bounded_size_minimum_degree
  Proof.degreeSizeBound_four
  Proof.explicit_erdos_97_counterexample
  Proof.erdos_96_false
  Proof.erdos_97_false
  Proof.erdos_97_general_false
  target
  Proof.unbounded_density_iff_unbounded_minimum_degree
  Proof.small_rotated_copies
  Proof.dense_subset_min_degree
  Proof.erase_low_degree_density
  Proof.boundedCopy_support
  Proof.boundedCopy_displacement
  Proof.boundedSet_card
  Proof.bounded_amplification_unitPairs_bound
  Proof.exists_injective_boundedProducts
  Proof.middleVertex_card
  Proof.middleEdgeCount_formula
  Proof.middlePattern
  Proof.twoDisks_horizontalBipartition
)

declare -A seen=()
verified_count=0
while IFS= read -r line || [[ -n "$line" ]]; do
  [[ "$line" == *Verified* ]] || continue
  # Lean's macro body is exactly:
  # Verified {name}: only propext, Classical.choice, and Quot.sound are permitted.
  # Lean's logger prefixes it with "info: "; source location prefixes are permitted.
  if [[ ! "$line" =~ (^|[[:space:]])info:[[:space:]]Verified[[:space:]]([A-Za-z_][A-Za-z0-9_.]*):[[:space:]]only\ propext,\ Classical\.choice,\ and\ Quot\.sound\ are\ permitted\.$ ]]; then
    echo "FAIL: malformed or unexpected Verified output: $line"
    exit 1
  fi
  name="${BASH_REMATCH[2]}"
  found=0
  for expected_name in "${expected[@]}"; do
    if [[ "$name" == "$expected_name" ]]; then found=1; break; fi
  done
  [[ $found -eq 1 ]] || { echo "FAIL: unexpected Verified declaration: $name"; exit 1; }
  [[ -z "${seen[$name]+x}" ]] || { echo "FAIL: duplicate Verified declaration: $name"; exit 1; }
  seen[$name]=1
  ((verified_count += 1))
done < "$f"

[[ $verified_count -eq ${#expected[@]} ]] || {
  echo "FAIL: expected ${#expected[@]} unique Verified outputs; found $verified_count"
  exit 1
}
for name in "${expected[@]}"; do
  [[ -n "${seen[$name]+x}" ]] || { echo "FAIL: missing Verified declaration: $name"; exit 1; }
done
if grep -Eiq 'sorryAx|new axiom|unexpected axiom|FAILED|error:' "$f"; then
  echo 'FAIL: suspicious axiom/error marker'
  exit 1
fi
echo 'PASS: all 33 expected declarations verified exactly once with the source macro message'
