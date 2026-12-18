Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623695;
	b=YkFfIfIBag7N+Bn+Rzs4hCHQMOIvT58cbIC/fn3A0cj/78xVTBoQ3iInyFYF60RLbQ0Y
	 KIyF7be/HV/ZN9S0Pkp8NAf74HlLo+ZZ0Hi3KXOLJYiqr4DuxNYpwfEkDhYCNHLKG0anJ
	 HyMlfPHdxy9mR6atOBQvH/ZIX4O5koBkbL4ILDOJyktlIZ1XBn5l+hf1ImONj7vZiuQaF
	 4Nx+crEVcND74wFvnm0Gpwo2UJ7LwVh7iktHqSKz/dwafHXa6wjq3bOsCEybWIiGJKhXI
	 e3BOb9MwoaRM3YqiIavwG6RNHijiHocKP1n1GZBxfyQ4VB/as3HwWlx9zXSJa03yg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623695;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=7GNGwRu6NOacGr0FoxmYe58j6tR0tJM1HQ5JuJ+yfks=;
	b=Ek5q6TelzZtoic6YkU/oKqcrMPHcvrFJRntTeNP16ns31GSsnNR7jE5IBOK1tfzLbz/i
	 bVaX/85VkSfBSWWmweILISngCXBj1RDei+zdeignNRwavk0rgTGWCaFMLDD+jh3qDAZOS
	 fPWk8ACUGF/VE6cMjJohrsLvLoIOMxfNPvaZvKpZIScEtHoYxr6kiq4SMtQY+sE++TqUs
	 SZ+LgH0+JZkMbgcFe0ZjGXUpjXhqc0QkKrGO4qnoMXP976O6NWSXjgm4Ba8zEb4IJVlGx
	 lbnHZOeHEW89QAuRbQDhbgm0GoJgznn8X14HQCliiRW6mI3GAC3FM71w4I7o3DpYJCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pbl4kKa7;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1574C606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1574C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=pbl4kKa7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797623694; x=1829159694;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7GNGwRu6NOacGr0FoxmYe58j6tR0tJM1HQ5JuJ+yfks=;
  b=pbl4kKa7AH7eVHY/RAr0SjBctvSRmhWKc/ht+xGlBYofZCxIuh/lxOfs
   G7ZxorFzJT+mSoPvpLCRjKA/EaVrSfdDs9+GAQZaG68j19fG7WeaR9Vjh
   +6kBNmu+i5gYplE4QBWSQrQ5JXqcmhfs9h4si32J3GK35wocoj8B4N6QP
   yi9ffXJ4I7EI/88rWrA9eMnlKGshKVQsu+/fnqkRgkkKmcNkD++rvxOlp
   Kj7Z98BdR9ajAsjlE8seGptZ4QH8vt0ghy0gJQ8OUnAlz3ohMXEazJeMT
   v2ZBFMbo6gan+D8NZJfKYmVgPGdHKk0iEvZVTwBnjeNOKC1DWLX5d2BgA
   g==;
X-CSE-ConnectionGUID: apRk+Y+QSZ2CczYuUTKk6Q==
X-CSE-MsgGUID: IchB5a2WSeSGNPvS8e+cog==
X-IronPort-AV: E=Sophos;i="6.29,114,1794873600"; 
   d="scan'208";a="37365892"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:54:53 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:8007]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 88871e2d-ec5e-4ceb-ad54-49fa97a74f48; Fri, 18 Dec 2026 19:54:53 +0000 (UTC)
X-Farcaster-Flow-ID: 88871e2d-ec5e-4ceb-ad54-49fa97a74f48
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:54:52 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:54:51 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Luis Henriques
	<luis@igalia.com>
Subject: [PATCH 2/4] selftests/fuse: use fuse_raw_server in atomic_open_test
Date: Fri, 18 Dec 2026 19:51:37 +0000
Message-ID: <20261218195139.3074303-3-jamz@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218195139.3074303-1-jamz@amazon.com>
References: <20261218195139.3074303-1-jamz@amazon.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Use fuse_raw_server.c for the server of atomic_open_test. The test
cases and assertions stay the same.

Also, as Bernd suggested, move the test's LDLIBS line next to the
others and make name_too_long open a name of PATH_MAX - 1 bytes.

Signed-off-by: Jimmy Zuber <jamz@amazon.com>
---
 .../selftests/filesystems/fuse/Makefile       |   4 +-
 .../filesystems/fuse/atomic_open_test.c       | 673 +++++++-----------
 2 files changed, 242 insertions(+), 435 deletions(-)

diff --git a/tools/testing/selftests/filesystems/fuse/Makefile b/tools/testing/selftests/filesystems/fuse/Makefile
index 66690a32e24c1..8e369e15e4a7b 100644
--- a/tools/testing/selftests/filesystems/fuse/Makefile
+++ b/tools/testing/selftests/filesystems/fuse/Makefile
@@ -13,9 +13,9 @@ TEST_GEN_PROGS += fuse_readdir_long_name_test
 TEST_GEN_FILES := fuse_mnt
 
 include ../../lib.mk
-$(OUTPUT)/atomic_open_test: LDLIBS += -lpthread
 
 $(OUTPUT)/write_extend_eof_test: LDLIBS += -lpthread
+$(OUTPUT)/atomic_open_test: LDLIBS += -lpthread
 $(OUTPUT)/writeback_short_write_test: LDLIBS += -lpthread
 
 VAR_CFLAGS := $(shell pkg-config fuse3 --cflags 2>/dev/null)
@@ -39,4 +39,6 @@ $(OUTPUT)/fuse_symlink_cache_test: fuse_common.c fuse_symlink_cache_test.c
 $(OUTPUT)/fuse_readdir_cache_test: fuse_common.c fuse_readdir_cache_test.c
 $(OUTPUT)/fuse_readdir_long_name_test: fuse_common.c fuse_readdir_long_name_test.c
 
+$(OUTPUT)/atomic_open_test: fuse_raw_server.c atomic_open_test.c
+
 EXTRA_CLEAN := fuse_common.o
diff --git a/tools/testing/selftests/filesystems/fuse/atomic_open_test.c b/tools/testing/selftests/filesystems/fuse/atomic_open_test.c
index 51cdf685bf678..3bdb327cdcb75 100644
--- a/tools/testing/selftests/filesystems/fuse/atomic_open_test.c
+++ b/tools/testing/selftests/filesystems/fuse/atomic_open_test.c
@@ -9,39 +9,26 @@
 #include <errno.h>
 #include <fcntl.h>
 #include <grp.h>
-#include <poll.h>
-#include <pthread.h>
-#include <sched.h>
+#include <limits.h>
 #include <stddef.h>
 #include <stdint.h>
 #include <stdio.h>
 #include <string.h>
 #include <unistd.h>
-#include <sys/mman.h>
 #include <sys/mount.h>
 #include <sys/stat.h>
 #include <sys/syscall.h>
-#include <sys/uio.h>
 #include <sys/wait.h>
 #include <linux/errno.h>
 #include <linux/fuse.h>
 #include <linux/openat2.h>
 
 #include "../../kselftest_harness.h"
+#include "fuse_raw_server.h"
 
-#define MAX_WRITE	(128 * 1024)
-#define MAX_ENTRIES	16
 #define NOBODY		65534
 #define MNT		"/tmp/mnt"
 
-struct entry {
-	uint64_t parent;
-	char name[64];
-	uint64_t nodeid;
-	uint32_t mode;
-	uint64_t size;
-};
-
 /* Malformed FUSE_OPEN_ATOMIC replies for an existing regular file */
 enum bad_reply {
 	BAD_NONE,
@@ -56,18 +43,10 @@ enum bad_reply {
 	BAD_HONORED,		/* an atomic_flags bit not requested */
 };
 
-/* Server state, shared with the server thread */
+/* Test state, shared with the handlers */
 struct server {
-	int fd;
-	/* Written with a struct event for each FORGET and RELEASE */
-	int event_pipe[2];
-	int atomic, atomic_o_trunc;
-	/* Protocol minor version of the kernel, from FUSE_INIT */
-	uint32_t minor;
-	struct entry ent[MAX_ENTRIES];
-	int nent;
-	int nr_lookup, nr_create, nr_open, nr_open_atomic, nr_setattr;
-	int nr_release, nr_read, nr_enosys, nr_root_getattr;
+	int atomic;
+	int nr_open_atomic, nr_enosys, nr_root_getattr;
 	/* Requests that carried O_TRUNC */
 	int nr_trunc;
 	/* flags of the last FUSE_OPEN_ATOMIC */
@@ -85,140 +64,85 @@ struct server {
 	enum bad_reply bad;
 };
 
-struct event {
-	uint32_t opcode;
-	uint64_t nodeid;
-};
-
-static void reply(int fd, uint64_t unique, int error, void *data, size_t len)
+static struct server *server_of(struct fuse_raw_req *req)
 {
-	struct fuse_out_header oh = {
-		.len = sizeof(oh) + (data ? len : 0),
-		.error = error,
-		.unique = unique,
-	};
-	struct iovec iov[2] = { { &oh, sizeof(oh) }, { data, len } };
-
-	/* Errors here are teardown races (device closed on unmount) */
-	if (writev(fd, iov, data ? 2 : 1) < 0)
-		return;
+	return req->srv->priv;
 }
 
-static void post_event(struct server *s, uint32_t opcode, uint64_t nodeid)
+/* A NULL node is a negative entry */
+static void fill_entry(struct fuse_entry_out *out, struct fuse_raw_node *n)
 {
-	struct event ev = { opcode, nodeid };
-
-	/* The test reads the pipe; a full pipe means nobody waits */
-	if (write(s->event_pipe[1], &ev, sizeof(ev)) < 0)
-		return;
-}
-
-static struct entry *find_in(struct server *s, uint64_t parent,
-			     const char *name)
-{
-	int i;
-
-	for (i = 0; i < s->nent; i++)
-		if (s->ent[i].parent == parent && !strcmp(s->ent[i].name, name))
-			return &s->ent[i];
-	return NULL;
-}
-
-static struct entry *find_node(struct server *s, uint64_t nodeid)
-{
-	int i;
-
-	for (i = 0; i < s->nent; i++)
-		if (s->ent[i].nodeid == nodeid)
-			return &s->ent[i];
-	return NULL;
-}
-
-static struct entry *add_in(struct server *s, uint64_t parent,
-			    const char *name, uint32_t mode)
-{
-	struct entry *e = &s->ent[s->nent];
-
-	if (s->nent >= MAX_ENTRIES)
-		return NULL;
-	e->parent = parent;
-	snprintf(e->name, sizeof(e->name), "%.63s", name);
-	e->nodeid = FUSE_ROOT_ID + 1 + s->nent++;
-	e->mode = mode;
-	return e;
-}
-
-static void fill_attr(struct fuse_attr *attr, struct entry *e)
-{
-	attr->ino = e->nodeid;
-	attr->mode = e->mode;
-	attr->nlink = S_ISDIR(e->mode) ? 2 : 1;
-	attr->size = e->size;
-	attr->blksize = 4096;
-}
-
-/* A NULL entry is a negative entry, cached like a found one */
-static void fill_entry(struct fuse_entry_out *out, struct entry *e)
-{
-	memset(out, 0, sizeof(*out));
-	out->entry_valid = 3600;
-	if (!e)
-		return;
-	out->nodeid = e->nodeid;
-	out->attr_valid = 3600;
-	fill_attr(&out->attr, e);
+	if (n)
+		fuse_raw_fill_entry(out, n->nodeid, n->mode, n->size);
+	else
+		fuse_raw_fill_entry(out, 0, 0, 0);
 }
 
 static void fill_open_atomic(struct fuse_open_atomic_out *out,
-			     struct entry *e)
+			     struct fuse_raw_node *n)
 {
 	memset(out, 0, sizeof(*out));
-	out->entry_valid = 3600;
-	if (!e)
+	out->entry_valid = FUSE_RAW_VALID;
+	if (!n)
 		return;
-	out->nodeid = e->nodeid;
-	out->attr_valid = 3600;
+	out->nodeid = n->nodeid;
+	out->attr_valid = FUSE_RAW_VALID;
 	out->stat.mask = STATX_BASIC_STATS;
-	out->stat.ino = e->nodeid;
-	out->stat.mode = e->mode;
-	out->stat.nlink = S_ISDIR(e->mode) ? 2 : 1;
-	out->stat.size = e->size;
+	out->stat.ino = n->nodeid;
+	out->stat.mode = n->mode;
+	out->stat.nlink = S_ISDIR(n->mode) ? 2 : 1;
+	out->stat.size = n->size;
 	out->stat.blksize = 4096;
 }
 
-static void do_create(struct server *s, struct fuse_in_header *ih)
+static void do_lookup(struct fuse_raw_req *req)
+{
+	struct fuse_raw_node *n = fuse_raw_node_find(req->srv, req->ih->nodeid,
+						     req->in);
+	struct fuse_entry_out out;
+
+	if (!n && server_of(req)->enoent)
+		return fuse_raw_reply_err(req, -ENOENT);
+	fill_entry(&out, n);
+	fuse_raw_reply(req, &out, sizeof(out));
+}
+
+static void do_create(struct fuse_raw_req *req)
 {
-	struct fuse_create_in *in = (void *)(ih + 1);
-	const char *name = (char *)(in + 1);
-	struct entry *e = find_in(s, ih->nodeid, name);
+	const struct fuse_create_in *in = req->in;
+	const char *name = (const char *)(in + 1);
+	uint64_t parent = req->ih->nodeid;
+	struct fuse_raw_node *n = fuse_raw_node_find(req->srv, parent, name);
 	struct {
 		struct fuse_entry_out entry;
 		struct fuse_open_out open;
 	} out = {0};
 
-	s->nr_create++;
-	if (e && (in->flags & O_EXCL))
-		return reply(s->fd, ih->unique, -EEXIST, NULL, 0);
-	if (!e)
-		e = add_in(s, ih->nodeid, name, S_IFREG | in->mode);
-	if (!e)
-		return reply(s->fd, ih->unique, -ENOSPC, NULL, 0);
-	fill_entry(&out.entry, e);
-	reply(s->fd, ih->unique, 0, &out, sizeof(out));
+	if (n && (in->flags & O_EXCL))
+		return fuse_raw_reply_err(req, -EEXIST);
+	if (!n)
+		n = fuse_raw_node_add(req->srv, parent, name,
+				      S_IFREG | in->mode);
+	if (!n)
+		return fuse_raw_reply_err(req, -ENOSPC);
+	fill_entry(&out.entry, n);
+	fuse_raw_reply(req, &out, sizeof(out));
 }
 
-static void do_open_atomic(struct server *s, struct fuse_in_header *ih)
+static void do_open_atomic(struct fuse_raw_req *req)
 {
-	struct fuse_open_atomic_in *in = (void *)(ih + 1);
-	const char *name = (char *)(in + 1);
-	struct entry *e = find_in(s, ih->nodeid, name);
+	const struct fuse_open_atomic_in *in = req->in;
+	const char *name = (const char *)(in + 1);
+	uint64_t parent = req->ih->nodeid;
+	struct fuse_raw_node *n = fuse_raw_node_find(req->srv, parent, name);
+	struct server *s = server_of(req);
 	struct fuse_open_atomic_out out;
 	size_t len = sizeof(out);
 	int excl = (in->flags & O_CREAT) && (in->flags & O_EXCL);
 
 	if (!s->atomic) {
 		s->nr_enosys++;
-		return reply(s->fd, ih->unique, -ENOSYS, NULL, 0);
+		return fuse_raw_reply_err(req, -ENOSYS);
 	}
 	s->nr_open_atomic++;
 	s->open_flags = in->flags;
@@ -227,20 +151,21 @@ static void do_open_atomic(struct server *s, struct fuse_in_header *ih)
 			     in->sx_mask != STATX_BASIC_STATS;
 	if (in->flags & O_TRUNC)
 		s->nr_trunc++;
-	if (e && excl && s->bad != BAD_EXCL)
-		return reply(s->fd, ih->unique, -EEXIST, NULL, 0);
-	if (!e && (in->flags & O_CREAT)) {
-		e = add_in(s, ih->nodeid, name, S_IFREG | in->mode);
-		if (!e)
-			return reply(s->fd, ih->unique, -ENOSPC, NULL, 0);
-		fill_open_atomic(&out, e);
+	if (n && excl && s->bad != BAD_EXCL)
+		return fuse_raw_reply_err(req, -EEXIST);
+	if (!n && (in->flags & O_CREAT)) {
+		n = fuse_raw_node_add(req->srv, parent, name,
+				      S_IFREG | in->mode);
+		if (!n)
+			return fuse_raw_reply_err(req, -ENOSPC);
+		fill_open_atomic(&out, n);
 		out.flags = FUSE_OPEN_ATOMIC_OPENED | FUSE_OPEN_ATOMIC_CREATED;
 	} else {
-		fill_open_atomic(&out, e);
-		if (!e && s->enoent)
-			return reply(s->fd, ih->unique, -ENOENT, NULL, 0);
-		if (!e || !S_ISREG(e->mode) || s->entry_only)
-			return reply(s->fd, ih->unique, 0, &out, len);
+		fill_open_atomic(&out, n);
+		if (!n && s->enoent)
+			return fuse_raw_reply_err(req, -ENOENT);
+		if (!n || !S_ISREG(n->mode) || s->entry_only)
+			return fuse_raw_reply(req, &out, len);
 		out.flags = FUSE_OPEN_ATOMIC_OPENED;
 		if (s->created_existing || s->bad == BAD_CREATED)
 			out.flags |= FUSE_OPEN_ATOMIC_CREATED;
@@ -259,143 +184,76 @@ static void do_open_atomic(struct server *s, struct fuse_in_header *ih)
 		out.flags |= 1u << 31;
 	if (s->bad == BAD_PARTIAL_MASK)
 		out.stat.mask = STATX_TYPE | STATX_MODE;
-	reply(s->fd, ih->unique, 0, &out, len);
+	fuse_raw_reply(req, &out, len);
 }
 
-static void do_init(struct server *s, struct fuse_in_header *ih)
+/* GETATTR and SETATTR; a size in SETATTR truncates */
+static void do_attr(struct fuse_raw_req *req)
 {
-	struct fuse_init_in *in = (void *)(ih + 1);
-	struct fuse_init_out out = {0};
+	const struct fuse_setattr_in *in = req->in;
+	uint32_t opcode = req->ih->opcode;
+	struct fuse_raw_node *n = fuse_raw_node_get(req->srv, req->ih->nodeid);
 
-	s->minor = in->minor;
-	out.major = FUSE_KERNEL_VERSION;
-	out.minor = in->minor < FUSE_KERNEL_MINOR_VERSION ?
-		    in->minor : FUSE_KERNEL_MINOR_VERSION;
-	out.max_readahead = in->max_readahead;
-	out.max_write = MAX_WRITE;
-	out.max_background = 16;
-	out.congestion_threshold = 12;
-	if (s->atomic_o_trunc)
-		out.flags = FUSE_ATOMIC_O_TRUNC;
-	reply(s->fd, ih->unique, 0, &out, sizeof(out));
+	if (opcode == FUSE_GETATTR && req->ih->nodeid == FUSE_ROOT_ID)
+		server_of(req)->nr_root_getattr++;
+	if (opcode == FUSE_SETATTR && n && (in->valid & FATTR_SIZE))
+		n->size = in->size;
+	if (n)
+		fuse_raw_reply_attr(req, n->nodeid, n->mode, n->size);
+	else
+		fuse_raw_reply_attr(req, FUSE_ROOT_ID, S_IFDIR | 0777, 0);
 }
 
-/* GETATTR and SETATTR; a size in SETATTR truncates */
-static void do_attr(struct server *s, struct fuse_in_header *ih)
-{
-	struct fuse_setattr_in *in = (void *)(ih + 1);
-	struct entry *e = find_node(s, ih->nodeid);
-	struct fuse_attr_out out = {
-		.attr_valid = 3600,
-		.attr = { .ino = FUSE_ROOT_ID, .mode = S_IFDIR | 0777,
-			  .nlink = 2 },
-	};
+static void do_open(struct fuse_raw_req *req)
+{
+	const struct fuse_open_in *in = req->in;
 
-	if (ih->opcode == FUSE_GETATTR && ih->nodeid == FUSE_ROOT_ID)
-		s->nr_root_getattr++;
-	if (ih->opcode == FUSE_SETATTR) {
-		s->nr_setattr++;
-		if (e && (in->valid & FATTR_SIZE))
-			e->size = in->size;
-	}
-	if (e) {
-		memset(&out.attr, 0, sizeof(out.attr));
-		fill_attr(&out.attr, e);
+	if (server_of(req)->no_open)
+		return fuse_raw_reply_err(req, -ENOSYS);
+	if (in->flags & O_TRUNC) {
+		server_of(req)->nr_trunc++;
+		fuse_raw_node_get(req->srv, req->ih->nodeid)->size = 0;
 	}
-	reply(s->fd, ih->unique, 0, &out, sizeof(out));
+	fuse_raw_reply_open(req, 0);
 }
 
-static void do_read(struct server *s, struct fuse_in_header *ih)
+static void do_opendir(struct fuse_raw_req *req)
 {
-	struct fuse_read_in *in = (void *)(ih + 1);
-	struct entry *e = find_node(s, ih->nodeid);
-	static char data[MAX_WRITE];
-	size_t len = 0;
-
-	s->nr_read++;
-	if (e && in->offset < e->size)
-		len = e->size - in->offset;
-	if (len > in->size)
-		len = in->size;
-	reply(s->fd, ih->unique, 0, data, len);
-}
-
-static void handle(struct server *s, struct fuse_in_header *ih)
-{
-	struct fuse_open_in *open_in = (void *)(ih + 1);
-	struct fuse_batch_forget_in *forget_in = (void *)(ih + 1);
-	struct fuse_forget_one *one = (void *)(forget_in + 1);
-	struct fuse_entry_out entry;
-	struct fuse_open_out open = {0};
-	uint32_t i;
-
-	switch (ih->opcode) {
-	case FUSE_INIT:
-		return do_init(s, ih);
-	case FUSE_GETATTR:
-	case FUSE_SETATTR:
-		return do_attr(s, ih);
-	case FUSE_LOOKUP:
-		s->nr_lookup++;
-		if (s->enoent && !find_in(s, ih->nodeid, (char *)(ih + 1)))
-			return reply(s->fd, ih->unique, -ENOENT, NULL, 0);
-		fill_entry(&entry, find_in(s, ih->nodeid, (char *)(ih + 1)));
-		return reply(s->fd, ih->unique, 0, &entry, sizeof(entry));
-	case FUSE_CREATE:
-		return do_create(s, ih);
-	case FUSE_OPEN_ATOMIC:
-		return do_open_atomic(s, ih);
-	case FUSE_OPEN:
-		s->nr_open++;
-		if (s->no_open)
-			return reply(s->fd, ih->unique, -ENOSYS, NULL, 0);
-		if (open_in->flags & O_TRUNC) {
-			s->nr_trunc++;
-			find_node(s, ih->nodeid)->size = 0;
-		}
-		return reply(s->fd, ih->unique, 0, &open, sizeof(open));
-	case FUSE_OPENDIR:
-		return reply(s->fd, ih->unique, 0, &open, sizeof(open));
-	case FUSE_READ:
-		return do_read(s, ih);
-	case FUSE_RELEASE:
-		s->nr_release++;
-		post_event(s, FUSE_RELEASE, ih->nodeid);
-		return reply(s->fd, ih->unique, 0, NULL, 0);
-	case FUSE_FLUSH:
-	case FUSE_RELEASEDIR:
-		return reply(s->fd, ih->unique, 0, NULL, 0);
-	case FUSE_FORGET:
-		return post_event(s, FUSE_FORGET, ih->nodeid);
-	case FUSE_BATCH_FORGET:
-		for (i = 0; i < forget_in->count; i++)
-			post_event(s, FUSE_FORGET, one[i].nodeid);
-		return;
-	default:
-		return reply(s->fd, ih->unique, -ENOSYS, NULL, 0);
-	}
+	fuse_raw_reply_open(req, 0);
 }
 
-static void *server_thread(void *arg)
+static void do_read(struct fuse_raw_req *req)
 {
-	struct server *s = arg;
-	static char buf[MAX_WRITE + 4096];
-
-	for (;;) {
-		ssize_t n = read(s->fd, buf, sizeof(buf));
+	const struct fuse_read_in *in = req->in;
+	struct fuse_raw_node *n = fuse_raw_node_get(req->srv, req->ih->nodeid);
+	static char data[FUSE_RAW_MAX_WRITE];
+	size_t len = 0;
 
-		if (n < 0 && (errno == EINTR || errno == EAGAIN))
-			continue;
-		if (n < 0)
-			return NULL;	/* device closed on unmount */
-		if (n >= (ssize_t)sizeof(struct fuse_in_header))
-			handle(s, (struct fuse_in_header *)buf);
-	}
-}
+	if (n && in->offset < n->size)
+		len = n->size - in->offset;
+	if (len > in->size)
+		len = in->size;
+	fuse_raw_reply(req, data, len);
+}
+
+static const fuse_raw_handler ops[FUSE_RAW_NR_OPCODES] = {
+	[FUSE_LOOKUP]		= do_lookup,
+	[FUSE_GETATTR]		= do_attr,
+	[FUSE_SETATTR]		= do_attr,
+	[FUSE_OPEN]		= do_open,
+	[FUSE_READ]		= do_read,
+	[FUSE_RELEASE]		= fuse_raw_reply_ok,
+	[FUSE_FLUSH]		= fuse_raw_reply_ok,
+	[FUSE_OPENDIR]		= do_opendir,
+	[FUSE_RELEASEDIR]	= fuse_raw_reply_ok,
+	[FUSE_CREATE]		= do_create,
+	[FUSE_OPEN_ATOMIC]	= do_open_atomic,
+};
 
 FIXTURE(fuse)
 {
-	struct server *srv;
+	struct fuse_raw_server srv;
+	struct server s;
 	int nobody;
 };
 
@@ -443,62 +301,44 @@ static bool can_become_nobody(void)
  */
 FIXTURE_SETUP(fuse)
 {
-	struct server *s;
-	char opts[128];
-	struct stat st;
-	pthread_t t;
+	struct fuse_raw_server *srv = &self->srv;
 	int err;
 
 	if (geteuid() != 0)
 		SKIP(return, "need root to mount fuse");
-	if (unshare(CLONE_NEWNS) ||
-	    mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL))
-		SKIP(return, "no private mount namespace: %s", strerror(errno));
-	if (mount("tmpfs", "/tmp", "tmpfs", 0, NULL))
-		SKIP(return, "cannot mount tmpfs: %s", strerror(errno));
+	err = fuse_raw_unshare();
+	if (err)
+		SKIP(return, "no private mount namespace: %s", strerror(-err));
 	self->nobody = can_become_nobody();
 
-	s = mmap(NULL, sizeof(*s), PROT_READ | PROT_WRITE,
-		 MAP_SHARED | MAP_ANONYMOUS, -1, 0);
-	ASSERT_NE(MAP_FAILED, s);
-	self->srv = s;
-	ASSERT_EQ(0, pipe(s->event_pipe));
-	ASSERT_EQ(0, fcntl(s->event_pipe[1], F_SETFL, O_NONBLOCK));
-	s->atomic = variant->atomic;
-	s->atomic_o_trunc = variant->atomic_o_trunc;
-	add_in(s, FUSE_ROOT_ID, "ro", S_IFREG | 0444);
-	add_in(s, FUSE_ROOT_ID, "rw", S_IFREG | 0644);
-	add_in(s, FUSE_ROOT_ID, "dir", S_IFDIR | 0755);
-
-	s->fd = open("/dev/fuse", O_RDWR);
-	err = errno;
-	if (s->fd < 0) {
-		ASSERT_TRUE(err == ENOENT || err == ENODEV || err == ENXIO ||
-			    err == EACCES || err == EPERM);
-		SKIP(return, "cannot open /dev/fuse: %s", strerror(err));
+	self->s.atomic = variant->atomic;
+	srv->ops = ops;
+	srv->priv = &self->s;
+	if (variant->atomic_o_trunc)
+		srv->init_flags = FUSE_ATOMIC_O_TRUNC;
+	fuse_raw_node_add(srv, FUSE_ROOT_ID, "ro", S_IFREG | 0444);
+	fuse_raw_node_add(srv, FUSE_ROOT_ID, "rw", S_IFREG | 0644);
+	fuse_raw_node_add(srv, FUSE_ROOT_ID, "dir", S_IFDIR | 0755);
+
+	err = fuse_raw_open(srv);
+	if (err) {
+		ASSERT_TRUE(err == -ENOENT || err == -ENODEV || err == -ENXIO ||
+			    err == -EACCES || err == -EPERM);
+		SKIP(return, "cannot open /dev/fuse: %s", strerror(-err));
 	}
-	ASSERT_EQ(0, mkdir(MNT, 0755));
-	snprintf(opts, sizeof(opts),
-		 "fd=%d,rootmode=40000,user_id=0,group_id=0,default_permissions,allow_other",
-		 s->fd);
-	if (mount("fuse", MNT, "fuse", 0, opts)) {
-		err = errno;
-		ASSERT_TRUE(err == EPERM || err == EACCES || err == ENODEV);
-		SKIP(return, "cannot mount fuse: %s", strerror(err));
+	err = fuse_raw_mount(srv, MNT, "default_permissions,allow_other");
+	if (err) {
+		ASSERT_TRUE(err == -EPERM || err == -EACCES || err == -ENODEV);
+		SKIP(return, "cannot mount fuse: %s", strerror(-err));
 	}
-	ASSERT_EQ(0, pthread_create(&t, NULL, server_thread, s));
-	pthread_detach(t);
-	/* Wait for FUSE_INIT: the root GETATTR is queued behind it */
-	ASSERT_EQ(0, stat(MNT, &st));
-	if (s->minor < 48)
+	if (srv->kernel_minor < 48)
 		SKIP(return, "kernel without FUSE_OPEN_ATOMIC (protocol 7.48)");
 }
 
 FIXTURE_TEARDOWN(fuse)
 {
-	EXPECT_EQ(0, self->srv->nr_bad_request);
-	/* MNT_FORCE aborts the connection, so open files close at exit */
-	umount2(MNT, MNT_FORCE);
+	EXPECT_EQ(0, self->s.nr_bad_request);
+	fuse_raw_umount(&self->srv);
 }
 
 /* Open @name as an unprivileged user and return the errno, or 0 */
@@ -541,71 +381,35 @@ static void open_close(struct __test_metadata *_metadata, const char *name,
 	close(fd);
 }
 
-static uint64_t nodeid(struct server *s, const char *name)
-{
-	return find_in(s, FUSE_ROOT_ID, name)->nodeid;
-}
-
-/* Wait up to ten seconds for the server to receive @opcode for @node */
-static void wait_event(struct __test_metadata *_metadata, struct server *s,
-		       uint32_t opcode, uint64_t node)
+static uint64_t nodeid(struct fuse_raw_server *srv, const char *name)
 {
-	struct pollfd pfd = { .fd = s->event_pipe[0], .events = POLLIN };
-	struct event ev;
-
-	do {
-		ASSERT_EQ(1, poll(&pfd, 1, 10000))
-			TH_LOG("no opcode %u for nodeid %llu", opcode,
-			       (unsigned long long)node);
-		ASSERT_EQ(sizeof(ev), read(s->event_pipe[0], &ev, sizeof(ev)));
-	} while (ev.opcode != opcode || ev.nodeid != node);
-}
-
-/* Drop the dentry of @name, as the server can at any time */
-static void inval_entry(struct __test_metadata *_metadata, struct server *s,
-			const char *name)
-{
-	struct fuse_notify_inval_entry_out out = {
-		.parent = FUSE_ROOT_ID,
-		.namelen = strlen(name),
-	};
-	struct fuse_out_header oh = {
-		.len = sizeof(oh) + sizeof(out) + out.namelen + 1,
-		.error = FUSE_NOTIFY_INVAL_ENTRY,
-	};
-	struct iovec iov[3] = {
-		{ &oh, sizeof(oh) },
-		{ &out, sizeof(out) },
-		{ (void *)name, out.namelen + 1 },
-	};
-
-	ASSERT_EQ(oh.len, writev(s->fd, iov, 3));
+	return fuse_raw_node_find(srv, FUSE_ROOT_ID, name)->nodeid;
 }
 
 /*
  * Read "rw" into the page cache through a file that stays open as @fd,
  * and drop its dentry.
  */
-static void cache_rw(struct __test_metadata *_metadata, struct server *s,
-		     int *fd)
+static void cache_rw(struct __test_metadata *_metadata,
+		     struct fuse_raw_server *srv, int *fd)
 {
 	char buf[16];
 
-	find_in(s, FUSE_ROOT_ID, "rw")->size = 4096;
+	fuse_raw_node_find(srv, FUSE_ROOT_ID, "rw")->size = 4096;
 	*fd = open_at("rw", O_RDONLY);
 	ASSERT_GE(*fd, 0);
 	ASSERT_EQ(sizeof(buf), pread(*fd, buf, sizeof(buf), 0));
-	inval_entry(_metadata, s, "rw");
+	ASSERT_EQ(0, fuse_raw_inval_entry(srv, FUSE_ROOT_ID, "rw"));
 }
 
 /* Read "rw" through @fd again, and return the number of FUSE_READs */
-static int reread_rw(struct server *s, int fd)
+static int reread_rw(struct fuse_raw_server *srv, int fd)
 {
 	char buf[16];
 	ssize_t n = pread(fd, buf, sizeof(buf), 0);
 
 	close(fd);
-	return n == sizeof(buf) ? s->nr_read : -1;
+	return n == sizeof(buf) ? srv->nr[FUSE_READ] : -1;
 }
 
 TEST_F(fuse, create_new)
@@ -613,10 +417,10 @@ TEST_F(fuse, create_new)
 	open_close(_metadata, "a", O_CREAT | O_WRONLY);
 	open_close(_metadata, "b", O_CREAT | O_EXCL | O_WRONLY);
 
-	EXPECT_EQ(0, self->srv->nr_open);
-	EXPECT_EQ(variant->atomic ? 2 : 0, self->srv->nr_open_atomic);
-	EXPECT_EQ(variant->atomic ? 0 : 2, self->srv->nr_lookup);
-	EXPECT_EQ(variant->atomic ? 0 : 2, self->srv->nr_create);
+	EXPECT_EQ(0, self->srv.nr[FUSE_OPEN]);
+	EXPECT_EQ(variant->atomic ? 2 : 0, self->s.nr_open_atomic);
+	EXPECT_EQ(variant->atomic ? 0 : 2, self->srv.nr[FUSE_LOOKUP]);
+	EXPECT_EQ(variant->atomic ? 0 : 2, self->srv.nr[FUSE_CREATE]);
 }
 
 TEST_F(fuse, create_negative)
@@ -627,9 +431,9 @@ TEST_F(fuse, create_negative)
 	ASSERT_EQ(-1, stat(MNT "/a", &st));
 	open_close(_metadata, "a", O_CREAT | O_WRONLY);
 	ASSERT_EQ(0, stat(MNT "/a", &st));
-	EXPECT_EQ(1, self->srv->nr_lookup);
-	EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
-	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv->nr_create);
+	EXPECT_EQ(1, self->srv.nr[FUSE_LOOKUP]);
+	EXPECT_EQ(variant->atomic ? 1 : 0, self->s.nr_open_atomic);
+	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv.nr[FUSE_CREATE]);
 }
 
 TEST_F(fuse, create_rejected)
@@ -641,15 +445,15 @@ TEST_F(fuse, create_rejected)
 	if (!variant->atomic)
 		SKIP(return, "the server lacks FUSE_OPEN_ATOMIC");
 	ASSERT_EQ(-1, stat(MNT "/a", &st));
-	self->srv->bad = BAD_FLAG;
+	self->s.bad = BAD_FLAG;
 	ASSERT_EQ(-1, open_at("a", O_CREAT | O_WRONLY));
 	EXPECT_EQ(EIO, errno);
 	/* The kernel refetches the name and the directory attributes */
-	getattr = self->srv->nr_root_getattr;
+	getattr = self->s.nr_root_getattr;
 	ASSERT_EQ(0, stat(MNT, &st));
-	EXPECT_EQ(getattr + 1, self->srv->nr_root_getattr);
+	EXPECT_EQ(getattr + 1, self->s.nr_root_getattr);
 	ASSERT_EQ(0, stat(MNT "/a", &st));
-	EXPECT_EQ(2, self->srv->nr_lookup);
+	EXPECT_EQ(2, self->srv.nr[FUSE_LOOKUP]);
 }
 
 TEST_F(fuse, create_existing)
@@ -661,9 +465,9 @@ TEST_F(fuse, create_existing)
 	/* may_open() runs after the reply, and fput() releases the file */
 	EXPECT_EQ(EACCES, open_as_nobody(_metadata, "ro", O_CREAT | O_RDWR));
 	if (variant->atomic)
-		wait_event(_metadata, self->srv, FUSE_RELEASE,
-			   nodeid(self->srv, "ro"));
-	EXPECT_EQ(0, self->srv->nr_create);
+		ASSERT_EQ(0, fuse_raw_wait(&self->srv, FUSE_RELEASE,
+					   nodeid(&self->srv, "ro")));
+	EXPECT_EQ(0, self->srv.nr[FUSE_CREATE]);
 }
 
 TEST_F(fuse, read_only)
@@ -676,13 +480,13 @@ TEST_F(fuse, read_only)
 	ASSERT_EQ(-1, open_at("ro", O_RDONLY | O_TRUNC));
 	EXPECT_EQ(EROFS, errno);
 
-	EXPECT_EQ(0, self->srv->nr_create);
+	EXPECT_EQ(0, self->srv.nr[FUSE_CREATE]);
 	if (variant->atomic_o_trunc) {
-		EXPECT_EQ(0, self->srv->nr_open_atomic);
-		EXPECT_EQ(2, self->srv->nr_lookup);
+		EXPECT_EQ(0, self->s.nr_open_atomic);
+		EXPECT_EQ(2, self->srv.nr[FUSE_LOOKUP]);
 	} else {
-		EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
-		EXPECT_EQ(variant->atomic ? 1 : 2, self->srv->nr_lookup);
+		EXPECT_EQ(variant->atomic ? 1 : 0, self->s.nr_open_atomic);
+		EXPECT_EQ(variant->atomic ? 1 : 2, self->srv.nr[FUSE_LOOKUP]);
 	}
 }
 
@@ -693,8 +497,8 @@ TEST_F(fuse, open_existing)
 	/* may_open() runs after the reply, and fput() releases the file */
 	EXPECT_EQ(EACCES, open_as_nobody(_metadata, "ro", O_RDWR));
 	if (variant->atomic)
-		wait_event(_metadata, self->srv, FUSE_RELEASE,
-			   nodeid(self->srv, "ro"));
+		ASSERT_EQ(0, fuse_raw_wait(&self->srv, FUSE_RELEASE,
+					   nodeid(&self->srv, "ro")));
 	open_close(_metadata, "rw", O_RDONLY);
 	ASSERT_EQ(-1, open_at("missing", O_RDONLY));
 	EXPECT_EQ(ENOENT, errno);
@@ -702,9 +506,9 @@ TEST_F(fuse, open_existing)
 	ASSERT_EQ(-1, open_at("missing", O_RDONLY));
 	EXPECT_EQ(ENOENT, errno);
 
-	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv->nr_open);
-	EXPECT_EQ(variant->atomic ? 3 : 0, self->srv->nr_open_atomic);
-	EXPECT_EQ(variant->atomic ? 0 : 3, self->srv->nr_lookup);
+	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv.nr[FUSE_OPEN]);
+	EXPECT_EQ(variant->atomic ? 3 : 0, self->s.nr_open_atomic);
+	EXPECT_EQ(variant->atomic ? 0 : 3, self->srv.nr[FUSE_LOOKUP]);
 }
 
 TEST_F(fuse, open_enoent)
@@ -712,13 +516,13 @@ TEST_F(fuse, open_enoent)
 	struct stat st;
 
 	/* -ENOENT gives what FUSE_LOOKUP gives: no negative dentry cached */
-	self->srv->enoent = 1;
+	self->s.enoent = 1;
 	ASSERT_EQ(-1, open_at("missing", O_RDONLY));
 	EXPECT_EQ(ENOENT, errno);
 	ASSERT_EQ(-1, stat(MNT "/missing", &st));
 	EXPECT_EQ(ENOENT, errno);
-	EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
-	EXPECT_EQ(variant->atomic ? 1 : 2, self->srv->nr_lookup);
+	EXPECT_EQ(variant->atomic ? 1 : 0, self->s.nr_open_atomic);
+	EXPECT_EQ(variant->atomic ? 1 : 2, self->srv.nr[FUSE_LOOKUP]);
 }
 
 TEST_F(fuse, open_trunc)
@@ -727,22 +531,22 @@ TEST_F(fuse, open_trunc)
 	/* As a shell "> ro" */
 	open_close(_metadata, "ro", O_CREAT | O_TRUNC | O_WRONLY);
 
-	EXPECT_EQ(0, self->srv->nr_create);
+	EXPECT_EQ(0, self->srv.nr[FUSE_CREATE]);
 	if (variant->atomic && !variant->atomic_o_trunc) {
 		/* The server opens the file and SETATTR truncates it */
-		EXPECT_EQ(2, self->srv->nr_open_atomic);
-		EXPECT_EQ(0, self->srv->nr_lookup);
-		EXPECT_EQ(0, self->srv->nr_open);
-		EXPECT_EQ(0, self->srv->nr_trunc);
-		EXPECT_EQ(2, self->srv->nr_setattr);
+		EXPECT_EQ(2, self->s.nr_open_atomic);
+		EXPECT_EQ(0, self->srv.nr[FUSE_LOOKUP]);
+		EXPECT_EQ(0, self->srv.nr[FUSE_OPEN]);
+		EXPECT_EQ(0, self->s.nr_trunc);
+		EXPECT_EQ(2, self->srv.nr[FUSE_SETATTR]);
 	} else {
 		/* FUSE_OPEN truncates with FUSE_ATOMIC_O_TRUNC, after LOOKUP */
-		EXPECT_EQ(0, self->srv->nr_open_atomic);
-		EXPECT_EQ(2, self->srv->nr_lookup);
-		EXPECT_EQ(2, self->srv->nr_open);
-		EXPECT_EQ(variant->atomic_o_trunc ? 2 : 0, self->srv->nr_trunc);
+		EXPECT_EQ(0, self->s.nr_open_atomic);
+		EXPECT_EQ(2, self->srv.nr[FUSE_LOOKUP]);
+		EXPECT_EQ(2, self->srv.nr[FUSE_OPEN]);
+		EXPECT_EQ(variant->atomic_o_trunc ? 2 : 0, self->s.nr_trunc);
 		EXPECT_EQ(variant->atomic_o_trunc ? 0 : 2,
-			  self->srv->nr_setattr);
+			  self->srv.nr[FUSE_SETATTR]);
 	}
 }
 
@@ -750,8 +554,8 @@ TEST_F(fuse, open_directory)
 {
 	/* The server returns the entry only, and the VFS opens it */
 	open_close(_metadata, "dir", O_RDONLY);
-	EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
-	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv->nr_lookup);
+	EXPECT_EQ(variant->atomic ? 1 : 0, self->s.nr_open_atomic);
+	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv.nr[FUSE_LOOKUP]);
 }
 
 TEST_F(fuse, open_o_directory)
@@ -760,19 +564,19 @@ TEST_F(fuse, open_o_directory)
 	open_close(_metadata, "dir", O_RDONLY | O_DIRECTORY);
 	ASSERT_EQ(-1, open_at("rw", O_RDONLY | O_DIRECTORY));
 	EXPECT_EQ(ENOTDIR, errno);
-	EXPECT_EQ(0, self->srv->nr_open_atomic);
-	EXPECT_EQ(2, self->srv->nr_lookup);
-	EXPECT_EQ(0, self->srv->nr_open);
+	EXPECT_EQ(0, self->s.nr_open_atomic);
+	EXPECT_EQ(2, self->srv.nr[FUSE_LOOKUP]);
+	EXPECT_EQ(0, self->srv.nr[FUSE_OPEN]);
 }
 
 TEST_F(fuse, open_entry_only)
 {
 	/* The server returns the entry only; FUSE_OPEN opens the file */
-	self->srv->entry_only = 1;
+	self->s.entry_only = 1;
 	open_close(_metadata, "rw", O_RDONLY);
-	EXPECT_EQ(variant->atomic ? 1 : 0, self->srv->nr_open_atomic);
-	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv->nr_lookup);
-	EXPECT_EQ(1, self->srv->nr_open);
+	EXPECT_EQ(variant->atomic ? 1 : 0, self->s.nr_open_atomic);
+	EXPECT_EQ(variant->atomic ? 0 : 1, self->srv.nr[FUSE_LOOKUP]);
+	EXPECT_EQ(1, self->srv.nr[FUSE_OPEN]);
 }
 
 TEST_F(fuse, open_regular)
@@ -786,45 +590,45 @@ TEST_F(fuse, open_regular)
 		SKIP(return, "the server lacks FUSE_OPEN_ATOMIC");
 	fd = syscall(__NR_openat2, AT_FDCWD, MNT "/rw", &how, sizeof(how));
 	if (fd < 0 && (errno == EINVAL || errno == ENOSYS) &&
-	    !self->srv->nr_open_atomic)
+	    !self->s.nr_open_atomic)
 		SKIP(return, "openat2 without OPENAT2_REGULAR");
 	ASSERT_GE(fd, 0);
 	close(fd);
-	flags = self->srv->open_flags;
-	inval_entry(_metadata, self->srv, "rw");
+	flags = self->s.open_flags;
+	ASSERT_EQ(0, fuse_raw_inval_entry(&self->srv, FUSE_ROOT_ID, "rw"));
 	open_close(_metadata, "rw", O_RDONLY);
-	EXPECT_EQ(self->srv->open_flags, flags);
-	EXPECT_EQ(2, self->srv->nr_open_atomic);
+	EXPECT_EQ(self->s.open_flags, flags);
+	EXPECT_EQ(2, self->s.nr_open_atomic);
 	/* The VFS refuses a directory */
 	fd = syscall(__NR_openat2, AT_FDCWD, MNT "/dir", &how, sizeof(how));
 	if (fd >= 0)
 		close(fd);
 	EXPECT_EQ(-1, fd);
 	EXPECT_EQ(EFTYPE, errno);
-	EXPECT_EQ(3, self->srv->nr_open_atomic);
+	EXPECT_EQ(3, self->s.nr_open_atomic);
 }
 
 TEST_F(fuse, open_drops_cache)
 {
 	int fd;
 
-	cache_rw(_metadata, self->srv, &fd);
+	cache_rw(_metadata, &self->srv, &fd);
 	/* An open without FOPEN_KEEP_CACHE drops the cached pages */
 	open_close(_metadata, "rw", O_RDONLY);
-	EXPECT_EQ(2, reread_rw(self->srv, fd));
+	EXPECT_EQ(2, reread_rw(&self->srv, fd));
 	/* Each open is one FUSE_OPEN_ATOMIC, or FUSE_LOOKUP and FUSE_OPEN */
-	EXPECT_EQ(variant->atomic ? 0 : 2, self->srv->nr_open);
-	EXPECT_EQ(variant->atomic ? 2 : 0, self->srv->nr_open_atomic);
+	EXPECT_EQ(variant->atomic ? 0 : 2, self->srv.nr[FUSE_OPEN]);
+	EXPECT_EQ(variant->atomic ? 2 : 0, self->s.nr_open_atomic);
 }
 
 TEST_F(fuse, create_drops_cache)
 {
 	int fd;
 
-	cache_rw(_metadata, self->srv, &fd);
-	self->srv->created_existing = 1;
+	cache_rw(_metadata, &self->srv, &fd);
+	self->s.created_existing = 1;
 	open_close(_metadata, "rw", O_CREAT | O_RDWR);
-	EXPECT_EQ(2, reread_rw(self->srv, fd));
+	EXPECT_EQ(2, reread_rw(&self->srv, fd));
 }
 
 TEST_F(fuse, bad_replies)
@@ -847,24 +651,24 @@ TEST_F(fuse, bad_replies)
 		{ BAD_RESERVED, O_RDONLY, 1, RW },
 		{ BAD_HONORED, O_RDONLY, 1, RW },
 	};
-	uint64_t forget[] = { 0, nodeid(self->srv, "rw"), FUSE_ROOT_ID };
+	uint64_t forget[] = { 0, nodeid(&self->srv, "rw"), FUSE_ROOT_ID };
 	int i, released = 0;
 
 	if (!variant->atomic)
 		SKIP(return, "the server lacks FUSE_OPEN_ATOMIC");
 	for (i = 0; i < ARRAY_SIZE(cases); i++) {
-		self->srv->bad = cases[i].bad;
+		self->s.bad = cases[i].bad;
 		ASSERT_EQ(-1, open_at("rw", cases[i].flags));
 		EXPECT_EQ(EIO, errno);
 		released += cases[i].release;
-		EXPECT_EQ(released, self->srv->nr_release)
+		EXPECT_EQ(released, self->srv.nr[FUSE_RELEASE])
 			TH_LOG("bad reply %d", cases[i].bad);
 	}
 	/* FORGETs arrive in the order of the replies */
 	for (i = 0; i < ARRAY_SIZE(cases); i++)
 		if (cases[i].forget != NONE)
-			wait_event(_metadata, self->srv, FUSE_FORGET,
-				   forget[cases[i].forget]);
+			ASSERT_EQ(0, fuse_raw_wait(&self->srv, FUSE_FORGET,
+						   forget[cases[i].forget]));
 }
 
 TEST_F(fuse, open_atomic_enosys)
@@ -875,11 +679,11 @@ TEST_F(fuse, open_atomic_enosys)
 	open_close(_metadata, "rw", O_RDONLY);
 	open_close(_metadata, "a", O_CREAT | O_WRONLY);
 
-	EXPECT_EQ(1, self->srv->nr_enosys);
-	EXPECT_EQ(0, self->srv->nr_open_atomic);
-	EXPECT_EQ(2, self->srv->nr_lookup);
-	EXPECT_EQ(1, self->srv->nr_open);
-	EXPECT_EQ(1, self->srv->nr_create);
+	EXPECT_EQ(1, self->s.nr_enosys);
+	EXPECT_EQ(0, self->s.nr_open_atomic);
+	EXPECT_EQ(2, self->srv.nr[FUSE_LOOKUP]);
+	EXPECT_EQ(1, self->srv.nr[FUSE_OPEN]);
+	EXPECT_EQ(1, self->srv.nr[FUSE_CREATE]);
 }
 
 TEST_F(fuse, no_open_mode)
@@ -887,34 +691,35 @@ TEST_F(fuse, no_open_mode)
 	struct stat st;
 
 	/* FUSE_OPEN gets -ENOSYS */
-	self->srv->no_open = 1;
+	self->s.no_open = 1;
 	ASSERT_EQ(0, stat(MNT "/rw", &st));
 	open_close(_metadata, "rw", O_RDONLY);
 	/* Names not in the dcache take FUSE_LOOKUP and FUSE_CREATE */
 	open_close(_metadata, "ro", O_RDONLY);
 	open_close(_metadata, "a", O_CREAT | O_WRONLY);
 
-	EXPECT_EQ(0, self->srv->nr_enosys);
-	EXPECT_EQ(0, self->srv->nr_open_atomic);
-	EXPECT_EQ(1, self->srv->nr_open);
-	EXPECT_EQ(3, self->srv->nr_lookup);
-	EXPECT_EQ(1, self->srv->nr_create);
+	EXPECT_EQ(0, self->s.nr_enosys);
+	EXPECT_EQ(0, self->s.nr_open_atomic);
+	EXPECT_EQ(1, self->srv.nr[FUSE_OPEN]);
+	EXPECT_EQ(3, self->srv.nr[FUSE_LOOKUP]);
+	EXPECT_EQ(1, self->srv.nr[FUSE_CREATE]);
 }
 
 TEST_F(fuse, name_too_long)
 {
-	char path[1200];
-	int len;
+	static char name[PATH_MAX];
+	int dfd;
 
 	/* Longer than the 1024 byte limit of a server without FUSE_MAX_PAGES */
-	len = snprintf(path, sizeof(path), MNT "/");
-	memset(path + len, 'x', 1100);
-	path[len + 1100] = '\0';
-	ASSERT_EQ(-1, open(path, O_CREAT | O_WRONLY, 0644));
+	memset(name, 'x', PATH_MAX - 1);
+	dfd = open(MNT, O_RDONLY | O_DIRECTORY);
+	ASSERT_GE(dfd, 0);
+	ASSERT_EQ(-1, openat(dfd, name, O_CREAT | O_WRONLY, 0644));
 	EXPECT_EQ(ENAMETOOLONG, errno);
-	EXPECT_EQ(0, self->srv->nr_enosys);
-	EXPECT_EQ(0, self->srv->nr_open_atomic);
-	EXPECT_EQ(0, self->srv->nr_create);
+	close(dfd);
+	EXPECT_EQ(0, self->s.nr_enosys);
+	EXPECT_EQ(0, self->s.nr_open_atomic);
+	EXPECT_EQ(0, self->srv.nr[FUSE_CREATE]);
 }
 
 TEST_HARNESS_MAIN
-- 
2.50.1

