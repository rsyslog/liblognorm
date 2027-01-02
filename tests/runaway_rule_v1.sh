#!/bin/bash
# added 2015-05-05 by Rainer Gerhards
# This file is part of the liblognorm project, released under ASL 2.0
# Note that this test produces an error message, as it encounters the
# runaway rule. This is OK and actually must happen. The prime point
# of the test is that it correctly loads the second rule, which
# would otherwise be consumed by the runaway rule.
. $srcdir/exec.sh

test_def $0 "runaway rule (unmatched percent signs) v1 version"

reset_rules
add_rule 'rule=:test %f1:word unmatched percent'
add_rule 'rule=:%field:word%'

execute 'data'
assert_output_json_eq '{"field": "data"}'

# The v1 loader shares the runaway-rule check with v2. A short final
# line closing a parser must not cause it to discard the rule.
for final_line in '%' $'%\n'; do
    reset_rules
    add_rule 'rule=:%field:word'
    printf '%s' "$final_line" >> "$(rulebase_file_name)"
    execute 'data'
    assert_output_json_eq '{"field": "data"}'
done

cleanup_tmp_files
