
#!/bin/bash

COMPILER="./build/cminorcc"
PASSED=0
FAILED=0

echo "================================"
echo " C Minor Compiler Test Suite"
echo "================================"

run_positive() {
    FILE="$1"
    echo -n "Positive: $FILE ... "

    if $COMPILER --check "$FILE" > /dev/null 2>&1; then
        echo "PASS"
        PASSED=$((PASSED + 1))
    else
        echo "FAIL"
        FAILED=$((FAILED + 1))
    fi
}

run_negative() {
    FILE="$1"
    echo -n "Negative: $FILE ... "

    if $COMPILER --check "$FILE" > /dev/null 2>&1; then
        echo "FAIL"
        FAILED=$((FAILED + 1))
    else
        echo "PASS"
        PASSED=$((PASSED + 1))
    fi
}

echo ""
echo "--- Existing Tests ---"

run_positive tests/positive/basic.cm

run_negative tests/negative/undeclared.cm
run_negative tests/negative/duplicate.cm
run_negative tests/negative/break.cm

echo ""
echo "--- New Parser Tests ---"

run_positive tests/parser/positive/control_flow.cm
run_positive tests/parser/positive/for_loop.cm

run_negative tests/parser/negative/missing_semicolon.cm
run_negative tests/parser/negative/missing_parenthesis.cm
run_negative tests/parser/negative/missing_brace.cm
run_negative tests/parser/negative/invalid_expression.cm

echo ""
echo "================================"
echo "Passed: $PASSED"
echo "Failed: $FAILED"
echo "Total:  $((PASSED + FAILED))"
echo "================================"

if [ "$FAILED" -eq 0 ]; then
    exit 0
else
    exit 1
fi
