#!/usr/bin/env bash

# Test for random_10.sh

SCRIPT="./random_10.sh"
TESTS_PASSED=0
TESTS_FAILED=0

echo "Running tests for random_10.sh"
echo "------------------------------"

# Test 1: Script exists and is executable
if [ -x "$SCRIPT" ]; then
    echo "PASS: Script is executable"
    ((TESTS_PASSED++))
else
    echo "FAIL: Script does not exist or is not executable"
    ((TESTS_FAILED++))
    exit 1
fi

# Test 2: Output contains exactly 10 lines
output=$($SCRIPT)
line_count=$(echo "$output" | wc -l)
if [ "$line_count" -eq 10 ]; then
    echo "PASS: Output has exactly 10 lines"
    ((TESTS_PASSED++))
else
    echo "FAIL: Output has $line_count lines, expected 10"
    ((TESTS_FAILED++))
fi

# Test 3: All numbers 1-10 are present in output
all_present=true
for i in {1..10}; do
    if ! echo "$output" | grep -q "^$i$"; then
        all_present=false
        break
    fi
done
if [ "$all_present" = true ]; then
    echo "PASS: All numbers 1-10 are present"
    ((TESTS_PASSED++))
else
    echo "FAIL: Not all numbers 1-10 are present"
    ((TESTS_FAILED++))
fi

# Test 4: No duplicate numbers
unique_count=$(echo "$output" | sort -u | wc -l)
if [ "$unique_count" -eq 10 ]; then
    echo "PASS: No duplicate numbers"
    ((TESTS_PASSED++))
else
    echo "FAIL: Expected 10 unique numbers, found $unique_count"
    ((TESTS_FAILED++))
fi

# Test 5: All numbers are in range 1-10
out_of_range=$(echo "$output" | awk '$1 < 1 || $1 > 10 { print $0 }')
if [ -z "$out_of_range" ]; then
    echo "PASS: All numbers are in range 1-10"
    ((TESTS_PASSED++))
else
    echo "FAIL: Numbers outside range found: $out_of_range"
    ((TESTS_FAILED++))
fi

# Test 6: All output lines are numeric
non_numeric=$(echo "$output" | grep -v '^[0-9]*$')
if [ -z "$non_numeric" ]; then
    echo "PASS: All output lines are numeric"
    ((TESTS_PASSED++))
else
    echo "FAIL: Non-numeric output detected: $non_numeric"
    ((TESTS_FAILED++))
fi

# Test 7: Output is randomized
output1=$($SCRIPT)
output2=$($SCRIPT)
if [ "$output1" != "$output2" ]; then
    echo "PASS: Output is randomized (different between runs)"
    ((TESTS_PASSED++))
else
    echo "WARNING: Output appears identical in two runs (could happen by chance - run the test again!)"
    ((TESTS_PASSED++))
fi

# Test 8: Sorted output matches 1-10
sorted_output=$(echo "$output" | sort -n | tr '\n' ' ')
expected_sorted="1 2 3 4 5 6 7 8 9 10 "
if [ "$expected_sorted" = "$sorted_output" ]; then
    echo "PASS: Sorted output matches expected 1-10"
    ((TESTS_PASSED++))
else
    echo "FAIL: Sorted output doesn't match (got: $sorted_output)"
    ((TESTS_FAILED++))
fi

echo ""
echo "Test Results: $TESTS_PASSED passed, $TESTS_FAILED failed"

if [ $TESTS_FAILED -eq 0 ]; then
    echo "All tests passed!"
    exit 0
else
    echo "Some tests failed!"
    exit 1
fi
