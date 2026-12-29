check_PROGRAMS = json_eq err_callback_cookie unparsed_data_binary literal_embedded_nul \
	rewrite_test rewrite_fuzz
TESTS_TURBO_SHELLS = \
	turbo_smoke.sh \
	field_name_value_whitespace_turbo.sh \
	field_json_turbo.sh \
	field_json_turbo_depth.sh \
	field_json_turbo_fieldcap.sh \
	field_turbo_long_name.sh \
	field_turbo_types.sh \
	turbo_parity.sh

# re-enable if we really need the c program check check_PROGRAMS = json_eq user_test
json_eq_self_sources = json_eq.c
json_eq_SOURCES = $(json_eq_self_sources)
json_eq_CPPFLAGS =  $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
json_eq_LDADD = $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
json_eq_LDFLAGS = -no-install

err_callback_cookie_SOURCES = err_callback_cookie.c
err_callback_cookie_CPPFLAGS = $(JSON_C_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
err_callback_cookie_LDADD = $(LIBLOGNORM_LIBS)
err_callback_cookie_LDFLAGS = -no-install

unparsed_data_binary_SOURCES = unparsed_data_binary.c
unparsed_data_binary_CPPFLAGS = $(JSON_C_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
unparsed_data_binary_LDADD = $(LIBLOGNORM_LIBS) $(JSON_C_LIBS)
unparsed_data_binary_LDFLAGS = -no-install

literal_embedded_nul_SOURCES = literal_embedded_nul.c
literal_embedded_nul_CPPFLAGS = $(JSON_C_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
literal_embedded_nul_LDADD = $(top_builddir)/src/.libs/liblognorm.a $(JSON_C_LIBS) $(LIBESTR_LIBS)
literal_embedded_nul_LDFLAGS = -no-install

#user_test_SOURCES = user_test.c
#user_test_CPPFLAGS = $(LIBLOGNORM_CFLAGS) $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS)
#user_test_LDADD = $(JSON_C_LIBS) $(LIBLOGNORM_LIBS) $(LIBESTR_LIBS) ../compat/compat.la 
#user_test_LDFLAGS = -no-install

# The following tests are for the new pdag-based engine (v2+).
#
# There are some notes due:
#
# removed field_float_with_invalid_ruledef.sh because test is not valid.
# more info: https://github.com/rsyslog/liblognorm/issues/98
# note that probably the other currently disable *_invalid_*.sh
# tests are also affected.
#
# there seems to be a problem with some format in cisco-interface-spec
# Probably this was just not seen in v1, because of some impreciseness
# in the ptree normalizer. Pushing equivalent v2 test back until v2
# implementation is further developed.
TESTS_SHELLSCRIPTS = \
	usrdef_simple.sh \
	usrdef_two.sh \
	usrdef_twotypes.sh \
	usrdef_actual1.sh \
	usrdef_ipaddr.sh \
	usrdef_ipaddr_dotdot.sh \
	usrdef_ipaddr_dotdot2.sh \
	usrdef_ipaddr_dotdot3.sh \
	usrdef_nested_segfault.sh \
	rule_empty_tag_segfault.sh \
	missing_line_ending.sh \
	lognormalizer-invld-call.sh \
	string_rb_simple.sh \
	string_rb_simple_2_lines.sh \
	names.sh \
	literal.sh \
	include.sh \
	include_RULEBASES.sh \
	seq_simple.sh \
	runaway_rule.sh \
	runaway_rule_comment.sh \
	annotate.sh \
	alternative_simple.sh \
	alternative_three.sh \
	alternative_nested.sh \
	alternative_segfault.sh \
	repeat_very_simple.sh \
	repeat_simple.sh \
	repeat_fail_on_duplicate.sh \
	repeat_mismatch_in_while.sh \
	repeat_while_alternative.sh \
	repeat_alternative_nested.sh \
	repeat_named_while_segfault.sh \
	repeat_name_dot.sh \
	parser_eof_hardening.sh \
	parser_prios.sh \
	parser_whitespace.sh \
	parser_whitespace_jsoncnf.sh \
	parser_LF.sh \
	parser_LF_jsoncnf.sh \
	strict_prefix_actual_sample1.sh \
	strict_prefix_matching_1.sh \
	strict_prefix_matching_2.sh \
	field_string.sh \
	field_quoted_string.sh \
	field_op_quoted_string_escape.sh \
	field_op_quoted_string_escape_invalid.sh \
	field_string_perm_chars.sh \
	field_string_lazy_matching.sh \
	field_string_doc_sample_lazy.sh \
	field_string_dashIsEmpty.sh \
	field_number.sh \
	field_number-fmt_number.sh \
	field_number_maxval.sh \
	field_hexnumber.sh \
	field_hexnumber-fmt_number.sh \
	field_hexnumber_jsoncnf.sh \
	field_hexnumber_range.sh \
	field_hexnumber_range_jsoncnf.sh \
	rule_last_str_short.sh \
	field_mac48.sh \
	field_mac48_jsoncnf.sh \
	field_name_value.sh \
	field_name_value_jsoncnf.sh \
	field_name_value_whitespace.sh \
	field_kernel_timestamp.sh \
	field_kernel_timestamp_jsoncnf.sh \
	field_whitespace.sh \
	field_string_to.sh \
	field_op_quoted_string.sh \
	rule_last_str_long.sh \
	field_whitespace_jsoncnf.sh \
	field_rest.sh \
	field_rest_jsoncnf.sh \
	field_json.sh \
	field_json_jsoncnf.sh \
	field_json_skipempty.sh \
	field_cee-syslog.sh \
	field_cee-syslog_jsoncnf.sh \
	field_ipv6.sh \
	field_ipv6_jsoncnf.sh \
	field_v2-iptables.sh \
	field_v2-iptables_jsoncnf.sh \
	field_cef.sh \
	field_cef_jsoncnf.sh \
	field_checkpoint-lea.sh \
	field_checkpoint-lea_jsoncnf.sh \
	field_checkpoint-lea-terminator.sh \
	field_duration.sh \
	field_duration_jsoncnf.sh \
	field_float.sh \
	field_float-fmt_number.sh \
	field_float_jsoncnf.sh \
	field_rfc3164timestamp-format-null.sh \
	field_rfc5424timestamp-fmt_timestamp-unix.sh \
	field_rfc5424timestamp-fmt_timestamp-unix-ms.sh \
	very_long_logline_jsoncnf.sh

# now come tests for the legacy (v1) engine
TESTS_SHELLSCRIPTS += \
	missing_line_ending_v1.sh \
	runaway_rule_v1.sh \
	runaway_rule_comment_v1.sh \
	field_hexnumber_v1.sh \
	field_mac48_v1.sh \
	field_name_value_v1.sh \
	field_kernel_timestamp_v1.sh \
	field_whitespace_v1.sh \
	field_string_to_v1.sh \
	field_op_quoted_string_v1.sh \
	field_rest_v1.sh \
	field_json_v1.sh \
	field_cee-syslog_v1.sh \
	field_ipv6_v1.sh \
	field_v2-iptables_v1.sh \
	field_cef_v1.sh \
	field_checkpoint-lea_v1.sh \
	field_duration_v1.sh \
	field_float_v1.sh \
	field_cee-syslog_v1.sh \
	field_tokenized.sh \
	field_tokenized_with_invalid_ruledef.sh \
	field_recursive.sh \
	field_tokenized_recursive.sh \
	field_interpret.sh \
	field_interpret_with_invalid_ruledef.sh \
	field_descent.sh \
	field_descent_with_invalid_ruledef.sh \
	field_suffixed.sh \
	field_suffixed_with_invalid_ruledef.sh \
	field_cisco-interface-spec.sh \
	field_cisco-interface-spec-at-EOL.sh \
	field_float_with_invalid_ruledef.sh \
	very_long_logline.sh

TESTS_SHELLSCRIPTS += \
	parser_eof_hardening_v1.sh


#re-add to TESTS if needed: user_test
TESTS = \
        $(TESTS_SHELLSCRIPTS) \
        err_callback_cookie.sh \
        unparsed_data_binary.sh \
        literal_embedded_nul \
        rewrite_test rewrite_fuzz

rewrite_test_SOURCES = rewrite_test.c
rewrite_test_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
rewrite_test_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS)
# -static links the uninstalled archive. -no-install still loads a system liblognorm.so.5.
rewrite_test_LDFLAGS = -static

rewrite_fuzz_SOURCES = rewrite_fuzz.c
rewrite_fuzz_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
rewrite_fuzz_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS)
rewrite_fuzz_LDFLAGS = -static

REGEXP_TESTS = \
	field_regex_default_group_parse_and_return.sh \
	field_regex_invalid_args.sh \
	field_regex_with_consume_group.sh \
	field_regex_with_consume_group_and_return_group.sh \
	field_regex_with_negation.sh \
	field_tokenized_with_regex.sh \
	field_regex_while_regex_support_is_disabled.sh

EXTRA_DIST = exec.sh \
	$(TESTS_SHELLSCRIPTS) \
	$(TESTS_TURBO_SHELLS) \
	turbo_parity.py \
	$(REGEXP_TESTS) \
	err_callback_cookie.sh \
	unparsed_data_binary.c \
	unparsed_data_binary.sh \
	$(json_eq_self_sources) \
	literal_embedded_nul.c \
	rewrite_test.c \
	rewrite_fuzz.c \
	$(user_test_SOURCES)

if ENABLE_REGEXP
TESTS += $(REGEXP_TESTS)
endif

if ENABLE_TURBO
TESTS += $(TESTS_TURBO_SHELLS)

check_PROGRAMS += turbo_test_arena turbo_test_result turbo_test_simd turbo_test_vm turbo_test_json turbo_test_compile turbo_test_date turbo_test_dupfield turbo_test_cef turbo_test_annot turbo_test_maxval turbo_test_time turbo_test_charset turbo_test_word turbo_test_leadws turbo_test_checkpoint

turbo_test_arena_SOURCES = turbo_test_arena.c
turbo_test_arena_CPPFLAGS = -I$(top_srcdir)/src $(WARN_CFLAGS)
turbo_test_arena_LDADD = ../src/liblognorm.la
turbo_test_arena_LDFLAGS = -no-install

turbo_test_result_SOURCES = turbo_test_result.c
turbo_test_result_CPPFLAGS = -I$(top_srcdir)/src $(WARN_CFLAGS)
turbo_test_result_LDADD = ../src/liblognorm.la
turbo_test_result_LDFLAGS = -no-install

turbo_test_simd_SOURCES = turbo_test_simd.c
turbo_test_simd_CPPFLAGS = -I$(top_srcdir)/src $(WARN_CFLAGS) $(TURBO_CFLAGS)
turbo_test_simd_LDADD = ../src/liblognorm.la
turbo_test_simd_LDFLAGS = -no-install

turbo_test_date_SOURCES = turbo_test_date.c
turbo_test_date_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_date_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_date_LDFLAGS = -no-install

turbo_test_dupfield_SOURCES = turbo_test_dupfield.c
turbo_test_dupfield_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_dupfield_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_dupfield_LDFLAGS = -no-install

turbo_test_cef_SOURCES = turbo_test_cef.c
turbo_test_cef_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_cef_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_cef_LDFLAGS = -no-install

turbo_test_checkpoint_SOURCES = turbo_test_checkpoint.c
turbo_test_checkpoint_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_checkpoint_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_checkpoint_LDFLAGS = -no-install

turbo_test_annot_SOURCES = turbo_test_annot.c
turbo_test_annot_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_annot_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_annot_LDFLAGS = -no-install

turbo_test_maxval_SOURCES = turbo_test_maxval.c
turbo_test_maxval_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_maxval_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_maxval_LDFLAGS = -no-install

turbo_test_time_SOURCES = turbo_test_time.c
turbo_test_time_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_time_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_time_LDFLAGS = -no-install

turbo_test_charset_SOURCES = turbo_test_charset.c
turbo_test_charset_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_charset_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_charset_LDFLAGS = -no-install

turbo_test_word_SOURCES = turbo_test_word.c
turbo_test_word_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_word_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_word_LDFLAGS = -no-install

turbo_test_leadws_SOURCES = turbo_test_leadws.c
turbo_test_leadws_CPPFLAGS = $(JSON_C_CFLAGS) $(LIBESTR_CFLAGS) $(WARN_CFLAGS) -I$(top_srcdir)/src
turbo_test_leadws_LDADD = ../src/liblognorm.la $(JSON_C_LIBS) $(LIBESTR_LIBS) -lm
turbo_test_leadws_LDFLAGS = -no-install

turbo_test_vm_SOURCES = turbo_test_vm.c
turbo_test_vm_CPPFLAGS = -I$(top_srcdir)/src $(WARN_CFLAGS)
turbo_test_vm_LDADD = ../src/liblognorm.la
turbo_test_vm_LDFLAGS = -no-install

turbo_test_compile_SOURCES = turbo_test_compile.c
turbo_test_compile_CPPFLAGS = $(JSON_C_CFLAGS) -I$(top_srcdir)/src $(WARN_CFLAGS)
turbo_test_compile_LDADD = ../src/liblognorm.la $(JSON_C_LIBS)
turbo_test_compile_LDFLAGS = -no-install

turbo_test_json_SOURCES = turbo_test_json.c
turbo_test_json_CPPFLAGS = -I$(top_srcdir)/src $(WARN_CFLAGS)
turbo_test_json_LDADD = ../src/liblognorm.la -lm
turbo_test_json_LDFLAGS = -no-install

TESTS += turbo_test_arena turbo_test_result turbo_test_simd turbo_test_vm turbo_test_json turbo_test_compile turbo_test_date turbo_test_dupfield turbo_test_cef turbo_test_annot turbo_test_maxval turbo_test_time turbo_test_charset turbo_test_word turbo_test_leadws turbo_test_checkpoint
endif
