/*
 * A turbo result snapshot owns a copy of every string it points to: field
 * names and values, tags and the rule id. It stays valid after the next
 * message resets or frees the context arena, and after ln_exitCtx() frees the
 * compiled rulebase. Each case reads a snapshot after one of those events.
 *
 * This file is part of the liblognorm project, released under ASL 2.0.
 */
#include "config.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "liblognorm.h"
#include "lognorm-turbo.h"

static int failures;

/* "<key>=" followed by n zeros. */
static char *
mkmsg(const char *key, size_t n)
{
	size_t klen = strlen(key);
	char *m = malloc(klen + n + 2);
	if(m == NULL)
		return NULL;
	memcpy(m, key, klen);
	m[klen] = '=';
	memset(m + klen + 1, '0', n);
	m[klen + 1 + n] = '\0';
	return m;
}

/* Snapshot the result of msg1, parse msg2, then read the snapshot. */
static void
check(const char *what, const char *msg1, const char *msg2)
{
	const ln_fast_result_t *r;
	ln_fast_result_snapshot_t *snap = NULL;
	const char *name, *val;
	size_t nlen, vlen;
	ln_ctx ctx = ln_initCtx();
	if(ctx == NULL) {
		printf("FAIL %s: ln_initCtx\n", what);
		++failures;
		return;
	}
	ln_setCtxOpts(ctx, LN_CTXOPT_TURBO | LN_CTXOPT_TURBO_STRICT);
	if(ln_loadSamplesFromString(ctx, "version=2\nrule=:%f:name-value-list%\n") != 0
	   || ln_turbo_normalize_raw(ctx, msg1, strlen(msg1), &r) != 0
	   || (snap = ln_turbo_snapshot_result(ctx)) == NULL
	   || ln_turbo_normalize_raw(ctx, msg2, strlen(msg2), &r) != 0
	   || ln_fast_result_get_field(ln_fast_result_snapshot_get(snap), 0,
				       &name, &nlen, &val, &vlen) != 0) {
		printf("FAIL %s: setup\n", what);
		++failures;
	} else if(nlen != 3 || memcmp(name, "f.a", 3) != 0) {
		printf("FAIL %s: snapshot name '%.*s', expected 'f.a'\n",
		       what, (int)nlen, name);
		++failures;
	}
	ln_fast_result_snapshot_free(snap);
	ln_exitCtx(ctx);
}

/* Snapshot, then destroy the context, as rsyslog does on HUP while snapshots
 * wait in queues. The name "w", the tag and the rule id come from the
 * rulebase, which ln_exitCtx() frees. */
static void
check_exit(void)
{
	const ln_fast_result_t *r;
	ln_fast_result_snapshot_t *snap = NULL;
	const char *name, *val, *tag, *id;
	size_t nlen, vlen;
	ln_ctx ctx = ln_initCtx();
	if(ctx == NULL) {
		printf("FAIL exit: ln_initCtx\n");
		++failures;
		return;
	}
	ln_setCtxOpts(ctx, LN_CTXOPT_TURBO | LN_CTXOPT_TURBO_STRICT);
	if(ln_loadSamplesFromString(ctx, "version=2\nrule=t1:%w:word%\n") != 0
	   || ln_turbo_normalize_raw(ctx, "hello", 5, &r) != 0
	   || (snap = ln_turbo_snapshot_result(ctx)) == NULL) {
		printf("FAIL exit: setup\n");
		++failures;
		ln_exitCtx(ctx);
		return;
	}
	ln_exitCtx(ctx);
	r = ln_fast_result_snapshot_get(snap);
	if(ln_fast_result_get_field(r, 0, &name, &nlen, &val, &vlen) != 0
	   || nlen != 1 || name[0] != 'w') {
		printf("FAIL exit: snapshot name, expected 'w'\n");
		++failures;
	}
	tag = ln_fast_result_get_tag(r, 0);
	if(tag == NULL || strcmp(tag, "t1") != 0) {
		printf("FAIL exit: snapshot tag, expected 't1'\n");
		++failures;
	}
	id = ln_fast_result_get_rule_id(r);
	if(id == NULL || strcmp(id, "%w:word%") != 0) {
		printf("FAIL exit: snapshot rule id, expected '%%w:word%%'\n");
		++failures;
	}
	ln_fast_result_snapshot_free(snap);
}

/* A name built while parsing lives in the context arena, which ln_exitCtx()
 * frees on every allocator, so this case does not depend on malloc reusing or
 * unmapping the arena as the "freed" case above does. */
static void
check_exit_arena(void)
{
	const ln_fast_result_t *r;
	ln_fast_result_snapshot_t *snap = NULL;
	const char *name, *val;
	size_t nlen, vlen;
	ln_ctx ctx = ln_initCtx();
	if(ctx == NULL) {
		printf("FAIL exit arena: ln_initCtx\n");
		++failures;
		return;
	}
	ln_setCtxOpts(ctx, LN_CTXOPT_TURBO | LN_CTXOPT_TURBO_STRICT);
	if(ln_loadSamplesFromString(ctx, "version=2\nrule=:%f:name-value-list%\n") != 0
	   || ln_turbo_normalize_raw(ctx, "abc=1", 5, &r) != 0
	   || (snap = ln_turbo_snapshot_result(ctx)) == NULL) {
		printf("FAIL exit arena: setup\n");
		++failures;
		ln_exitCtx(ctx);
		return;
	}
	ln_exitCtx(ctx);
	r = ln_fast_result_snapshot_get(snap);
	if(ln_fast_result_get_field(r, 0, &name, &nlen, &val, &vlen) != 0
	   || nlen != 5 || memcmp(name, "f.abc", 5) != 0
	   || vlen != 1 || val[0] != '1') {
		printf("FAIL exit arena: snapshot field, expected f.abc=1\n");
		++failures;
	}
	ln_fast_result_snapshot_free(snap);
}

/* An annotation key and value longer than an opcode slot are interned in
 * the program string pool, which ln_exitCtx() frees with the rulebase. */
#define LONG_KEY "annotation_key_longer_than_the_inline_opcode_slot"
#define LONG_VAL "annotation value longer than the forty-eight byte inline slot"
static void
check_exit_annot(void)
{
	const ln_fast_result_t *r;
	ln_fast_result_snapshot_t *snap = NULL;
	const char *name, *val;
	size_t nlen, vlen;
	int found = 0;
	ln_ctx ctx = ln_initCtx();
	if(ctx == NULL) {
		printf("FAIL exit annot: ln_initCtx\n");
		++failures;
		return;
	}
	ln_setCtxOpts(ctx, LN_CTXOPT_TURBO | LN_CTXOPT_TURBO_STRICT);
	if(ln_loadSamplesFromString(ctx, "version=2\n"
			"annotate=t1:+" LONG_KEY "=\"" LONG_VAL "\"\n"
			"rule=t1:%w:word%\n") != 0
	   || ln_turbo_normalize_raw(ctx, "hello", 5, &r) != 0
	   || (snap = ln_turbo_snapshot_result(ctx)) == NULL) {
		printf("FAIL exit annot: setup\n");
		++failures;
		ln_exitCtx(ctx);
		return;
	}
	ln_exitCtx(ctx);
	r = ln_fast_result_snapshot_get(snap);
	for(int i = 0; i < ln_fast_result_field_count(r); i++) {
		if(ln_fast_result_get_field(r, i, &name, &nlen, &val, &vlen) != 0)
			continue;
		if(nlen == strlen(LONG_KEY) && memcmp(name, LONG_KEY, nlen) == 0
		   && vlen == strlen(LONG_VAL) && memcmp(val, LONG_VAL, vlen) == 0)
			found = 1;
	}
	if(!found) {
		printf("FAIL exit annot: long annotation missing from snapshot\n");
		++failures;
	}
	ln_fast_result_snapshot_free(snap);
}

int
main(void)
{
	char *big1 = mkmsg("a", 70000), *big2 = mkmsg("bb", 100000);
	if(big1 == NULL || big2 == NULL)
		return 1;
	/* Keep the output of a failed case if a later one crashes. */
	setvbuf(stdout, NULL, _IONBF, 0);
	/* Arena reused by the next message. */
	check("reused", "a=1", "bb=2");
	/* Arena freed: from 64 KiB, the arena (twice the message) is above
	 * the glibc mmap threshold, and the longer next message unmaps it. */
	check("freed", big1, big2);
	check_exit();
	check_exit_arena();
	check_exit_annot();
	free(big1);
	free(big2);
	printf("%d failure(s)\n", failures);
	return failures == 0 ? 0 : 1;
}
