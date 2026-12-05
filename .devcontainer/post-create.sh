#!/usr/bin/env bash
# Runs once after the container is created. Prints each tool's version so you
# can confirm the environment is complete. Never fails the container build.
set -u

missing=0
check() {
  local name="$1"; shift
  local out
  # Use the command's own exit status, so "command not found" counts as missing.
  if out="$("$@" 2>&1)" && [ -n "$out" ]; then
    printf '  %-10s %s\n' "$name" "${out%%$'\n'*}"
  else
    printf '  %-10s MISSING (%s)\n' "$name" "$*"
    missing=1
  fi
}

echo "Toolchain check:"
check rustc     rustc --version
check cargo     cargo --version
check rustfmt   rustfmt --version
check clippy    cargo clippy --version
check verilator verilator --version
check git       git --version
check python    python --version
check stim      python -c "import stim; print('stim', stim.__version__)"
check stim-cli  sh -c 'command -v stim'

echo
echo "Running as: $(id -un) (uid $(id -u), gid $(id -g))"

if [ "$missing" -ne 0 ]; then
  echo "Some tools are missing. See above."
fi
exit 0
