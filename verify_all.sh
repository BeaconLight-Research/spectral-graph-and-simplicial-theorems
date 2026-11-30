#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ -n "${PYTHON:-}" ]]; then
    PY="$PYTHON"
elif [[ -x /opt/homebrew/bin/python3 ]]; then
    PY="/opt/homebrew/bin/python3"
else
    PY="$(command -v python3)"
fi

echo "Using Python: $PY ($("$PY" --version))"
echo "Running all 7 exact stdlib verifiers with -I -S (isolated, no site-packages)..."
echo

run_step() {
    local label="$1"
    local dir="$2"
    local script="$3"
    local flags="${4:--I -S}"
    echo "========================================================================"
    echo "[$label] $dir/$script ($flags)"
    echo "========================================================================"
    # shellcheck disable=SC2086
    (cd "$ROOT/$dir" && "$PY" $flags "$script")
    echo "-> PASS: $label"
    echo
}

run_step "01" "01-cazenave-643/verification" "verify.py"
run_step "02" "02-lew-signless-disproof/verification" "verify.py" "-S -B"
run_step "03" "03-nikiforov-aalpha-variance" "verify_net.py"
run_step "04" "04-distance-laplacian-brouwer" "verify_spectral.py"
run_step "05" "05-distance-signless-laplacian" "verify_fusion_spectral.py"
run_step "06" "06-duval-reiner-min-vertices" "verify_duval_reiner.py"
run_step "07" "07-steklov-annulus-eighth-order" "verify_pde.py"
run_step "08" "08-distance-aalpha-universality" "verify_distance_aalpha.py"
echo "========================================================================"
echo "[08-mutate] 08-distance-aalpha-universality/verify_distance_aalpha.py --mutate (expect exit 1)"
echo "========================================================================"
if (cd "$ROOT/08-distance-aalpha-universality" && "$PY" -I -S verify_distance_aalpha.py --mutate); then
    echo "FAIL: negative control exited 0 unexpectedly!" >&2
    exit 1
fi
echo "-> PASS: 08-mutate (negative control exited 1 as expected)"
echo

if command -v lean >/dev/null 2>&1; then
    echo "========================================================================"
    echo "[07-lean] 07-steklov-annulus-eighth-order/AnnulusGap.lean"
    echo "========================================================================"
    (cd "$ROOT/07-steklov-annulus-eighth-order" && lean -j2 -DwarningAsError=true AnnulusGap.lean)
    echo "-> PASS: 07-lean"
    echo
else
    echo "Note: lean not found on PATH; skipped optional Lean 4 check for 07-steklov-annulus-eighth-order/AnnulusGap.lean."
fi

echo "ALL 8 PYTHON VERIFIERS PASSED."
