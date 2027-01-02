#!/bin/bash
# added 2015-07-22 by Rainer Gerhards
# This file is part of the liblognorm project, released under ASL 2.0

. $srcdir/exec.sh

test_def $0 "very simple repeat syntax"
add_rule 'version=2'
add_rule 'rule=:a %{"name":"numbers", "type":"repeat",
			"parser":
			  {"name":"n", "type":"number"},
			"while":
			  {"type":"literal", "text":", "}
       		   }% b %w:word%
'
execute 'a 1, 2, 3, 4 b test'
assert_output_json_eq '{ "w": "test", "numbers": [ { "n": "1" }, { "n": "2" }, { "n": "3" }, { "n": "4" } ] }'

# An unknown parameter must identify the parser and the parameter name.
reset_rules
add_rule 'version=2'
add_rule 'rule=:a %{"name":"numbers","type":"repeat","parser":{"name":"n","type":"number"},"while":{"type":"literal","text":", "},"bad.option":"lazy"}% b'
err_file="$test_tmpdir/test.err"
printf '%s\n' 'a 1, 2 b' | $cmd $ln_opts -r "$(rulebase_file_name)" -e json >"$test_out" 2>"$err_file"
cat "$err_file"
grep -F 'invalid param for repeat: bad.option' "$err_file"
assert_output_json_eq '{"numbers":[{"n":"1"},{"n":"2"}]}'

cleanup_tmp_files
