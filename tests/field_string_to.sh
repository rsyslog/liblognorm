#!/bin/bash
# added 2026-12-14 to pin behaviour for the ASL 2.0 reimplementation
# This file is part of the liblognorm project, released under ASL 2.0
# shellcheck source=/dev/null
. "${srcdir:=.}/exec.sh"

test_def "$0" "string-to syntax"

reset_rules
add_rule 'version=2'
add_rule 'rule=:%f:string-to:XY%%r:rest%'

execute 'a bXYc'
assert_output_json_eq '{"f": "a b", "r": "XYc"}'

# the first occurrence of the delimiter ends the field
execute 'aXYbXYc'
assert_output_json_eq '{"f": "a", "r": "XYbXYc"}'

# things that need to NOT match

# delimiter missing
execute 'abc'
assert_output_json_eq '{ "originalmsg": "abc", "unparsed-data": "abc" }'

# delimiter only partially present at end of message
execute 'abcX'
assert_output_json_eq '{ "originalmsg": "abcX", "unparsed-data": "abcX" }'

# the field must not be empty, so a delimiter at the start does not count
execute 'XYtail'
assert_output_json_eq '{ "originalmsg": "XYtail", "unparsed-data": "XYtail" }'

reset_rules
add_rule 'version=2'
add_rule 'rule=:%f:string-to:XY%XY'

# delimiter at the very end of the message
execute 'abcXY'
assert_output_json_eq '{"f": "abc"}'

reset_rules
add_rule 'version=2'
add_rule 'rule=:%f:string-to:X%%r:rest%'

# current behaviour: a single-character delimiter never matches
# (turbo mode behaves the same, see parse_string_to() in turbo_vm.c)
execute 'aXb'
assert_output_json_eq '{ "originalmsg": "aXb", "unparsed-data": "aXb" }'

cleanup_tmp_files
