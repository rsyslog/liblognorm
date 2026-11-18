#!/bin/bash
# name-value-list quoted values and the "unescape" option.
# field_name_value_unescape_turbo.sh runs the same cases through TurboVM.
# This file is part of the liblognorm project, released under ASL 2.0
srcdir="${srcdir:-.}"
# shellcheck disable=SC1091
. "$srcdir"/exec.sh

test_def "$0" "name/value parser (quoted values, unescape)"
add_rule 'version=2'
add_rule 'rule=:%f:name-value-list%'

# quoted values, by default escapes are kept verbatim
execute 'a="x y=z" b=""'
assert_output_json_eq '{ "f": { "a": "x y=z", "b": "" } }'

execute 'a="x\"y" b="x\\"'
assert_output_json_eq '{ "f": { "a": "x\\\"y", "b": "x\\\\" } }'

reset_rules
add_rule 'version=2'
add_rule 'rule=:%{"name":"f", "type":"name-value-list", "unescape":true}%'

# escaped quote, double and single quoted
execute "a=\"x\\\"y\" b='x\\'y'"
assert_output_json_eq "{ \"f\": { \"a\": \"x\\\"y\", \"b\": \"x'y\" } }"

# escaped backslash, including right before the closing quote
execute 'a="x\\y" b="x\\"'
assert_output_json_eq '{ "f": { "a": "x\\y", "b": "x\\" } }'

# only the value's own quote is unescaped, other sequences are kept
execute "a=\"x\\'y\" b='x\\\"y' c=\"x\\ny\""
# shellcheck disable=SC1003 # the backslash is part of the value
assert_output_json_eq '{ "f": { "a": "x\\'"'"'y", "b": "x\\\"y", "c": "x\\ny" } }'

# unquoted values are kept verbatim
execute 'a=x\\y b=x\"y'
assert_output_json_eq '{ "f": { "a": "x\\\\y", "b": "x\\\"y" } }'

cleanup_tmp_files
