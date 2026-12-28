#!/bin/bash
# TurboVM parity test for name-value-list quoted values and "unescape".
# Same cases as field_name_value_unescape.sh, run in strict mode
# (-oturbostrict) so a TurboVM defect cannot hide behind the fallback to the
# standard parser.
# This file is part of the liblognorm project, released under ASL 2.0
srcdir="${srcdir:-.}"
# shellcheck disable=SC1091
. "$srcdir"/exec.sh

export ln_opts='-oturbostrict'

test_def "$0" "name/value parser (TurboVM, quoted values, unescape)"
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

# each alternative keeps its unescaped copy in the arena, the last one does
# not fit: the message falls back to the standard parser (-oturbo) instead
# of losing the pair
reset_rules
add_rule 'version=2'
add_rule 'rule=:%{"name":"f", "type":"name-value-list", "unescape":true}% A'
add_rule 'rule=:%{"name":"g", "type":"name-value-list", "unescape":true}% B'
add_rule 'rule=:%{"name":"h", "type":"name-value-list", "unescape":true}%'

export ln_opts='-oturbo'
printf -v val '%10000s' ''
val=${val// /x}
execute "k=1 a=\"${val}\\\\\""
assert_output_json_eq "{ \"h\": { \"k\": \"1\", \"a\": \"${val}\\\\\" } }"

cleanup_tmp_files
