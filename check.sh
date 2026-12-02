#!/bin/sh
# Runs original tests plus executable-course checks. Writes temporary lint output and simulation traces only.
set -e
cd "$(dirname "$0")/project"
echo "== unit tests (correct controller) =="
python3 -m unittest discover -s tests
echo "== the flawed controller must FAIL its tests (that is the point) =="
if APD_TEST_FLAWED=1 python3 -m unittest discover -s tests -p test_sim.py >/dev/null 2>&1; then
  echo "ERROR: flawed controller passed; the tests are too weak" ; exit 1
else
  echo "ok: flawed controller fails as designed"
fi
echo "== generated LISP passes the safety lint =="
TMP="$(mktemp)"
python3 tools/lisp_gen.py variants/a-baseline.toml --swap "7.5 HP=10 HP" > "$TMP"
python3 tools/lisp_lint.py lisp/apd-lib.lsp "$TMP"
rm -f "$TMP"

cd ..
echo "== course links, manifest and native protocol =="
python3 scripts/check_course.py
if [ -x build/reference/plc-sim ]; then
  echo "== actual compiled ST and deterministic plant =="
  python3 scripts/lab.py test
  if [ -x build/objects/plc-sim ]; then
    echo "== Lab 10: pump-object rebuild, same tests, then compared with the original =="
    python3 scripts/lab.py station --build-dir build/objects
    python3 scripts/lab.py equivalence --other build/objects
  else
    echo "NOT VERIFIED: Lab 10; run python3 scripts/lab.py build --source labs/plc/station_objects.st --build-dir build/objects --apply"
    if [ "${REQUIRE_COMPILED:-0}" = "1" ]; then exit 1; fi
  fi
else
  echo "NOT VERIFIED: compiled labs; run python3 scripts/lab.py build --apply after setup"
  if [ "${REQUIRE_COMPILED:-0}" = "1" ]; then exit 1; fi
fi

echo "== feedback ledger =="
python3 scripts/feedback.py check
if [ -x .toolchain/venv-dxf/bin/python ]; then
  echo "== DXF drawing-edit tests (ezdxf) =="
  .toolchain/venv-dxf/bin/python -m unittest discover -s project/tests -p test_dxf.py
else
  echo "NOT VERIFIED: DXF lab; run python3 scripts/dxf_setup.py --apply"
  if [ "${REQUIRE_COMPILED:-0}" = "1" ]; then exit 1; fi
fi
