#!/bin/bash
# added 2015-05-05 by Rainer Gerhards
# This file is part of the liblognorm project, released under ASL 2.0
. $srcdir/exec.sh

test_def $0 "missing line ending"

reset_rules
add_rule 'version=2'
add_rule_no_LF 'rule=:%field:mac48%'

execute 'f0:f6:1c:5f:cc:a2'
assert_output_json_eq '{"field": "f0:f6:1c:5f:cc:a2"}'

execute 'f0-f6-1c-5f-cc-a2'
assert_output_json_eq '{"field": "f0-f6-1c-5f-cc-a2"}'

# things that need to NOT match

execute 'f0-f6:1c:5f:cc-a2'
assert_output_json_eq '{ "originalmsg": "f0-f6:1c:5f:cc-a2", "unparsed-data": "f0-f6:1c:5f:cc-a2" }'

execute 'f0:f6:1c:xf:cc:a2'
assert_output_json_eq '{ "originalmsg": "f0:f6:1c:xf:cc:a2", "unparsed-data": "f0:f6:1c:xf:cc:a2" }'


# A short, unindented closing line of a multiline rule at EOF is not
# the start of another rule. Check both with and without a final LF.
for final_line in ']%' $']%\n'; do
    reset_rules
    add_rule 'version=2'
    add_rule 'rule=:%[{"type":"word","name":"field"}'
    printf '%s' "$final_line" >> "$(rulebase_file_name)"
    execute 'data'
    assert_output_json_eq '{"field": "data"}'
done

cleanup_tmp_files
