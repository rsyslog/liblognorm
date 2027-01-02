#!/bin/bash
# added 2026-12-14 to pin behaviour for the ASL 2.0 reimplementation
# This file is part of the liblognorm project, released under ASL 2.0
# shellcheck source=/dev/null
. "${srcdir:=.}/exec.sh"

test_def "$0" "alpha syntax"

reset_rules
add_rule 'version=2'
add_rule 'rule=:%f:alpha%%r:rest%'

execute 'abc def'
assert_output_json_eq '{"f": "abc", "r": " def"}'

# the field ends at the first non-alphabetic character
execute 'abC1x'
assert_output_json_eq '{"f": "abC", "r": "1x"}'

# things that need to NOT match

# at least one alphabetic character is required
execute '1abc'
assert_output_json_eq '{ "originalmsg": "1abc", "unparsed-data": "1abc" }'

reset_rules
add_rule 'version=2'
add_rule 'rule=:%f:alpha%'

# alphabetic up to the end of the message
execute 'word'
assert_output_json_eq '{"f": "word"}'

cleanup_tmp_files
