#!/bin/bash
# TurboVM: an escaped separator does not end a name-value-list unquoted
# value, as in the standard parser. Run in strict mode (-oturbostrict) so a
# TurboVM defect cannot hide behind the fallback to the standard parser.
# This file is part of the liblognorm project, released under ASL 2.0
srcdir="${srcdir:-.}"
# shellcheck disable=SC1091
. "$srcdir"/exec.sh

export ln_opts='-oturbostrict'

test_def "$0" "name/value parser (TurboVM, escaped separator)"
add_rule 'version=2'
add_rule 'rule=:%f:name-value-list%'

execute 'a=x\ y b=z'
assert_output_json_eq '{ "f": { "a": "x\\ y", "b": "z" } }'

execute 'a=x\\ b=z'
assert_output_json_eq '{ "f": { "a": "x\\\\", "b": "z" } }'

reset_rules
add_rule 'version=2'
add_rule 'rule=:%{"name":"f", "type":"name-value-list", "separator":","}%'

execute 'a=x\,y,b=z'
assert_output_json_eq '{ "f": { "a": "x\\,y", "b": "z" } }'

execute 'a=x\\,b=z'
assert_output_json_eq '{ "f": { "a": "x\\\\", "b": "z" } }'

cleanup_tmp_files
