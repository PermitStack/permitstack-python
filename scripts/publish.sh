#!/usr/bin/env bash

# Refuse to publish a README that would not install or compile (audit 2026-12-01 ISS-232):
# unfilled generator placeholders, or a ```python block that is not valid Python.
if grep -nE 'git\+<UNSET>|<UNSET>|run your first generation action' README.md; then
  echo "README.md still carries generator placeholders; fix .speakeasy/workflow.yaml publish target" >&2
  exit 1
fi
python3 - <<'PY' || exit 1
import ast, re, sys
src = open("README.md").read()
bad = 0
for i, block in enumerate(re.findall(r"```python\n(.*?)```", src, re.S), 1):
    try:
        ast.parse(block)
    except SyntaxError as exc:
        bad += 1
        print(f"README python block {i}: {exc}", file=sys.stderr)
sys.exit(1 if bad else 0)
PY

uv build
uv publish --token $PYPI_TOKEN
