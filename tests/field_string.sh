#!/bin/bash
# added 2015-09-02 by Rainer Gerhards
# This file is part of the liblognorm project, released under ASL 2.0
. $srcdir/exec.sh
no_solaris10

test_def $0 "string syntax"

reset_rules
add_rule 'version=2'
add_rule 'rule=:a %f:string% b'

execute 'a test b'
assert_output_json_eq '{"f": "test"}'

execute 'a "test" b'
assert_output_json_eq '{"f": "test"}'

execute 'a "test with space" b'
assert_output_json_eq '{"f": "test with space"}'

execute 'a "test with "" double escape" b'
assert_output_json_eq '{ "f": "test with \" double escape" }'

execute 'a "test with \" backslash escape" b'
assert_output_json_eq '{ "f": "test with \" backslash escape" }'

echo test quoting.mode
reset_rules
add_rule 'version=2'
add_rule 'rule=:a %f:string{"quoting.mode":"none"}% b'

execute 'a test b'
assert_output_json_eq '{"f": "test"}'

execute 'a "test" b'
assert_output_json_eq '{"f": "\"test\""}'

echo "test quoting.char.*"
reset_rules
add_rule 'version=2'
add_rule 'rule=:a %f:string{"quoting.char.begin":"[", "quoting.char.end":"]"}% b'

execute 'a test b'
assert_output_json_eq '{"f": "test"}'

execute 'a [test] b'
assert_output_json_eq '{"f": "test"}'

execute 'a [test test2] b'
assert_output_json_eq '{"f": "test test2"}'

# things that need to NOT match

# An unknown parameter must identify the parser and the parameter name.
reset_rules
add_rule 'version=2'
add_rule 'rule=:a %f:string{"bad.option":"lazy"}% b'
err_file="$test_tmpdir/test.err"
printf '%s\n' 'a test b' | $cmd $ln_opts -r "$(rulebase_file_name)" -e json >"$test_out" 2>"$err_file"
cat "$err_file"
grep -F 'invalid param for string: bad.option' "$err_file"
assert_output_json_eq '{"f":"test"}'

cleanup_tmp_files
