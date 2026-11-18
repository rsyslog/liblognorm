/*
 * A turbo result snapshot must outlive the next message, which resets the
 * context arena, or frees it when it needs a bigger one. Field names built
 * while parsing (here the name-value-list name "f.a") live in that arena,
 * and snapshots kept pointers to them: they showed the name of the next
 * message, or crashed once the arena was freed.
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
	free(big1);
	free(big2);
	printf("%d failure(s)\n", failures);
	return failures == 0 ? 0 : 1;
}
