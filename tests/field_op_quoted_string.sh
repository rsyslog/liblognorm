#!/bin/bash
# added 2026-12-14 to pin behaviour for the ASL 2.0 reimplementation
# This file is part of the liblognorm project, released under ASL 2.0
# shellcheck source=/dev/null
. "${srcdir:=.}/exec.sh"

test_def "$0" "op-quoted-string syntax"

reset_rules
add_rule 'version=2'
add_rule 'rule=:%f:op-quoted-string% %r:rest%'

# unquoted: up to the next space
execute 'word tail'
assert_output_json_eq '{"f": "word", "r": "tail"}'

# quoted: quotes are removed, spaces inside are kept
execute '"two words" tail'
assert_output_json_eq '{"f": "two words", "r": "tail"}'

# empty quoted string
execute '"" tail'
assert_output_json_eq '{"f": "", "r": "tail"}'

# without escape, a backslash is an ordinary character
execute '"a\b" tail'
assert_output_json_eq '{"f": "a\\b", "r": "tail"}'

# things that need to NOT match

# quote not closed
execute '"open tail'
assert_output_json_eq '{ "originalmsg": "\"open tail", "unparsed-data": "\"open tail" }'

reset_rules
add_rule 'version=2'
add_rule 'rule=:%f:op-quoted-string%'

# unquoted at end of message
execute 'last'
assert_output_json_eq '{"f": "last"}'

# empty unquoted value
execute ' x'
assert_output_json_eq '{ "originalmsg": " x", "unparsed-data": " x" }'

cleanup_tmp_files
