Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623738;
	b=nuuXjT8hlonm5qlcbQEvBFmGD5JBjtOMhKrlmMybdPpPMv5FO6mJul/nWjj2n3FN71ph
	 p8yNgL2H2k3JKWWdYW63OEW2AoFUDIF+pFWs5xZHu8mP/UaJOaK3OeO2Nsr1xNexVcZjo
	 OWCQbYhJyznSx2uq7U5x3/+ElrfaxzOkyjlkuPUBW9y/mn7bMQiP5EEAXB+FQ70rF2nqt
	 9OxB9UZbyisaBdYBpG9zIMKbQIc3SsxLT1FABFHWGDv6AwPr79y96tIuRWHoA+uTeQMqF
	 Qo/i1k2/ul1kE/CC8kUrFJDQCoWYyU3GlPl78qpmlpQkKmcxggwNT0pPkDmaPeK1eIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623738;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=6nEYnPcIs0THbSIvJDWCjeI6der0s7NH+qzFFIX7Y9s=;
	b=Tvf/YzjCe4JYywhCAIBy7j9GiwF4kMkiw3rzkRkvDTIRkYLB+c0Bk2uOnO2FK4UgaVrh
	 QHd5RV7lybIGnYH32eHGe+sq9ac5NrG5Al3hZUtAV8IS62OXVzzBE/m1PEdXFJNEJb8La
	 LdDFrtpZBhIzdwTS9RybJVoL34Y+NA4/gHX2FGaZwrieLr2MHjjEgDE962ccTu7WkFGlD
	 eWciXMtuPm2aBnEFkH2acPyYVPTxQeuiLpai4hy7gl/g7h94orFeFOyprTGeqbUyXqRPR
	 QvuaVbm3e8jSqIEmndHxFJEkZZpcAGma6cjIDt1e77zOv4/Bhv+8SeZmHdfmGODNnpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="GI/gdQBH";
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A528B606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A528B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=GI/gdQBH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797623737; x=1829159737;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6nEYnPcIs0THbSIvJDWCjeI6der0s7NH+qzFFIX7Y9s=;
  b=GI/gdQBH4CsKuVdULrBZN808YyMzjuGfxdmGWmA9VjnJEf/rNeWKxEgh
   m1giLwjhCojPSb5TdWI11NaNoEeu6q8+AZeLnwmkXk/L2s4DvnQS6PlAb
   e7yi7PUp2CyucmeK/MGkgTJ8ha/pRHihypR6KY5fTvRrgRMhcYLPvXZc8
   ROQR6RfKKWSXlPGqXItULqsWILcedd+qYw+oiNmdaZ0p5Efvkq7ga4wRR
   4l12NfDcDs4rAsUL2h7zmL54p2bwA7mA8cPVpwUjlyclyz8dkasnFLOw1
   g/UzHRyusXLRSBxM+/ZXDJv3CHzpMPqz0GsZ4bQLVs6yHuEGt0TJwDfSC
   g==;
X-CSE-ConnectionGUID: vVNGuEyhT5GLFSjhb4SqSw==
X-CSE-MsgGUID: igLRtDqkQ0GgvsiyUPd8Dg==
X-IronPort-AV: E=Sophos;i="6.29,114,1794873600"; 
   d="scan'208";a="37363946"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:55:37 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:16609]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id 4e0480bc-cabc-4f55-9d70-96346e96958b; Fri, 18 Dec 2026 19:55:37 +0000 (UTC)
X-Farcaster-Flow-ID: 4e0480bc-cabc-4f55-9d70-96346e96958b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:55:36 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:55:35 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Luis Henriques
	<luis@igalia.com>
Subject: [PATCH 4/4] selftests/fuse: use fuse_raw_server in writeback_short_write_test
Date: Fri, 18 Dec 2026 19:51:39 +0000
Message-ID: <20261218195139.3074303-5-jamz@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Use fuse_raw_server.c for the server of
writeback_short_write_test. The test cases and assertions stay the
same.

Signed-off-by: Jimmy Zuber <jamz@amazon.com>
---
 .../selftests/filesystems/fuse/Makefile       |   1 +
 .../fuse/writeback_short_write_test.c         | 292 ++++++------------
 2 files changed, 102 insertions(+), 191 deletions(-)

diff --git a/tools/testing/selftests/filesystems/fuse/Makefile b/tools/testing/selftests/filesystems/fuse/Makefile
index 8eeb70cfe2faa..90168dc4bad2b 100644
--- a/tools/testing/selftests/filesystems/fuse/Makefile
+++ b/tools/testing/selftests/filesystems/fuse/Makefile
@@ -41,5 +41,6 @@ $(OUTPUT)/fuse_readdir_long_name_test: fuse_common.c fuse_readdir_long_name_test
 
 $(OUTPUT)/atomic_open_test: fuse_raw_server.c atomic_open_test.c
 $(OUTPUT)/write_extend_eof_test: fuse_raw_server.c write_extend_eof_test.c
+$(OUTPUT)/writeback_short_write_test: fuse_raw_server.c writeback_short_write_test.c
 
 EXTRA_CLEAN := fuse_common.o
diff --git a/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c b/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
index 3fd2f9116d7b9..bc81678213cca 100644
--- a/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
+++ b/tools/testing/selftests/filesystems/fuse/writeback_short_write_test.c
@@ -26,24 +26,21 @@
 #define _GNU_SOURCE
 #include <errno.h>
 #include <fcntl.h>
-#include <pthread.h>
 #include <stdint.h>
 #include <stdlib.h>
 #include <string.h>
 #include <unistd.h>
 #include <sys/mman.h>
-#include <sys/mount.h>
 #include <sys/stat.h>
-#include <sys/uio.h>
 #include <linux/fuse.h>
 
 #include "../../kselftest_harness.h"
+#include "fuse_raw_server.h"
 
-#define FUSE_ROOT_ID	1
 #define FILE_INO	2
-#define MAX_WRITE	(128 * 1024)
 #define BACKING_SIZE	(1024 * 1024)
 #define PATTERN		'X'
+#define MNT		"/tmp/mnt"
 
 /* How the server answers the first writeback (FUSE_WRITE_CACHE) write. */
 enum reply_mode {
@@ -54,9 +51,8 @@ enum reply_mode {
 	REPLY_ERROR,	/* error = -EIO, the already-working control */
 };
 
-/* Server state, shared with the responder thread. */
+/* Server state, shared with the handlers. */
 struct server {
-	int fd;
 	enum reply_mode mode;
 	unsigned int wb_writes;		/* FUSE_WRITE_CACHE requests seen */
 	uint64_t dropped_off;		/* bytes the first writeback write */
@@ -65,29 +61,9 @@ struct server {
 	unsigned char data[BACKING_SIZE];
 };
 
-static void reply(int fd, uint64_t unique, int error, void *data, size_t len)
-{
-	struct fuse_out_header oh = {
-		.len = sizeof(oh) + (data ? len : 0),
-		.error = error,
-		.unique = unique,
-	};
-	struct iovec iov[2] = { { &oh, sizeof(oh) }, { data, len } };
-
-	/* Errors here are teardown races (device closed on unmount); ignore. */
-	if (writev(fd, iov, data ? 2 : 1) < 0)
-		return;
-}
-
-static void fill_attr(struct fuse_attr *a, uint64_t ino, uint32_t mode,
-		      uint64_t size)
+static struct server *server_of(struct fuse_raw_req *req)
 {
-	memset(a, 0, sizeof(*a));
-	a->ino = ino;
-	a->mode = mode;
-	a->nlink = 1;
-	a->size = size;
-	a->blksize = sysconf(_SC_PAGESIZE);
+	return req->srv->priv;
 }
 
 /* Store the bytes the server claims to have written, and only those. */
@@ -124,9 +100,10 @@ static int64_t short_count(struct server *s, uint32_t size)
 	}
 }
 
-static void handle_write(struct server *s, struct fuse_in_header *ih)
+static void do_write(struct fuse_raw_req *req)
 {
-	struct fuse_write_in *in = (void *)(ih + 1);
+	const struct fuse_write_in *in = req->in;
+	struct server *s = server_of(req);
 	struct fuse_write_out out = {0};
 	uint64_t off = in->offset;
 	uint32_t size = in->size;
@@ -134,20 +111,19 @@ static void handle_write(struct server *s, struct fuse_in_header *ih)
 	int64_t count;
 
 	/*
-	 * Writethrough writes are always honoured in full; only the first
-	 * writeback write is manipulated, so a retry (if the kernel ever
-	 * grows one) would succeed.
+	 * Writethrough writes are honoured in full; only the first writeback
+	 * write is manipulated, and the writes after it succeed.
 	 */
 	if (!(in->write_flags & FUSE_WRITE_CACHE) || s->wb_writes++) {
 		store(s, off, in + 1, size);
 		out.size = size;
-		reply(s->fd, ih->unique, 0, &out, sizeof(out));
+		fuse_raw_reply(req, &out, sizeof(out));
 		return;
 	}
 
 	count = short_count(s, size);
 	if (count < 0) {
-		reply(s->fd, ih->unique, -EIO, NULL, 0);
+		fuse_raw_reply_err(req, -EIO);
 		return;
 	}
 
@@ -157,174 +133,108 @@ static void handle_write(struct server *s, struct fuse_in_header *ih)
 	s->dropped_len = size - stored;
 
 	out.size = count;
-	reply(s->fd, ih->unique, 0, &out, sizeof(out));
+	fuse_raw_reply(req, &out, sizeof(out));
+}
+
+static void do_getattr(struct fuse_raw_req *req)
+{
+	if (req->ih->nodeid == FUSE_ROOT_ID)
+		fuse_raw_reply_attr(req, FUSE_ROOT_ID, S_IFDIR | 0755, 0);
+	else
+		fuse_raw_reply_attr(req, req->ih->nodeid, S_IFREG | 0644,
+				    server_of(req)->size);
+}
+
+static void do_lookup(struct fuse_raw_req *req)
+{
+	/* Every name exists and is the one test file. */
+	fuse_raw_reply_entry(req, FILE_INO, S_IFREG | 0644,
+			     server_of(req)->size);
+}
+
+static void do_open(struct fuse_raw_req *req)
+{
+	/* Plain cached I/O. */
+	fuse_raw_reply_open(req, 0);
+}
+
+static void do_read(struct fuse_raw_req *req)
+{
+	const struct fuse_read_in *in = req->in;
+	uint64_t off = in->offset;
+	uint32_t size = in->size;
+
+	if (off >= BACKING_SIZE)
+		size = 0;
+	else if (off + size > BACKING_SIZE)
+		size = BACKING_SIZE - off;
+	fuse_raw_reply(req, server_of(req)->data + off, size);
 }
 
-static void *server_thread(void *arg)
+static void do_setattr(struct fuse_raw_req *req)
 {
-	struct server *s = arg;
-	static char buf[MAX_WRITE + 4096];
-
-	for (;;) {
-		ssize_t n = read(s->fd, buf, sizeof(buf));
-		struct fuse_in_header *ih = (void *)buf;
-
-		if (n < 0) {
-			if (errno == EINTR || errno == EAGAIN)
-				continue;
-			return NULL;	/* device closed on unmount */
-		}
-		if (n < (ssize_t)sizeof(*ih))
-			continue;
-
-		switch (ih->opcode) {
-		case FUSE_INIT: {
-			struct fuse_init_in *in = (void *)(ih + 1);
-			struct fuse_init_out out = {0};
-
-			out.major = FUSE_KERNEL_VERSION;
-			out.minor = FUSE_KERNEL_MINOR_VERSION;
-			out.max_readahead = in->max_readahead;
-			out.max_write = MAX_WRITE;
-			out.max_background = 16;
-			out.congestion_threshold = 12;
-			/* The configuration under test. */
-			out.flags = FUSE_WRITEBACK_CACHE | FUSE_BIG_WRITES |
-				    FUSE_MAX_PAGES;
-			out.max_pages = MAX_WRITE / sysconf(_SC_PAGESIZE);
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_GETATTR: {
-			struct fuse_attr_out out = {0};
-			int root = ih->nodeid == FUSE_ROOT_ID;
-
-			out.attr_valid = 3600;
-			fill_attr(&out.attr, ih->nodeid,
-				  root ? (S_IFDIR | 0755) : (S_IFREG | 0644),
-				  root ? 0 : s->size);
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_LOOKUP: {
-			struct fuse_entry_out out = {0};
-
-			/* Every name exists and is the one test file. */
-			out.nodeid = FILE_INO;
-			out.attr_valid = 3600;
-			out.entry_valid = 3600;
-			fill_attr(&out.attr, FILE_INO, S_IFREG | 0644, s->size);
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_OPEN:
-		case FUSE_OPENDIR: {
-			struct fuse_open_out out = {0};
-
-			/* Plain cached I/O: no FOPEN_DIRECT_IO. */
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_READ: {
-			struct fuse_read_in *in = (void *)(ih + 1);
-			uint64_t off = in->offset;
-			uint32_t size = in->size;
-
-			if (off >= BACKING_SIZE)
-				size = 0;
-			else if (off + size > BACKING_SIZE)
-				size = BACKING_SIZE - off;
-			reply(s->fd, ih->unique, 0, s->data + off, size);
-			break;
-		}
-		case FUSE_WRITE:
-			handle_write(s, ih);
-			break;
-		case FUSE_SETATTR: {
-			struct fuse_setattr_in *in = (void *)(ih + 1);
-			struct fuse_attr_out out = {0};
-
-			if ((in->valid & FATTR_SIZE) && in->size <= BACKING_SIZE) {
-				if (in->size > s->size)
-					memset(s->data + s->size, 0,
-					       in->size - s->size);
-				s->size = in->size;
-			}
-			out.attr_valid = 3600;
-			fill_attr(&out.attr, ih->nodeid, S_IFREG | 0644, s->size);
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_FLUSH:
-		case FUSE_RELEASE:
-		case FUSE_RELEASEDIR:
-		case FUSE_FSYNC:
-		case FUSE_ACCESS:
-			reply(s->fd, ih->unique, 0, NULL, 0);
-			break;
-		case FUSE_FORGET:
-			break;
-		default:
-			reply(s->fd, ih->unique, -ENOSYS, NULL, 0);
-			break;
-		}
+	const struct fuse_setattr_in *in = req->in;
+	struct server *s = server_of(req);
+
+	if ((in->valid & FATTR_SIZE) && in->size <= BACKING_SIZE) {
+		if (in->size > s->size)
+			memset(s->data + s->size, 0, in->size - s->size);
+		s->size = in->size;
 	}
+	fuse_raw_reply_attr(req, req->ih->nodeid, S_IFREG | 0644, s->size);
 }
 
+static const fuse_raw_handler ops[FUSE_RAW_NR_OPCODES] = {
+	[FUSE_LOOKUP]		= do_lookup,
+	[FUSE_GETATTR]		= do_getattr,
+	[FUSE_SETATTR]		= do_setattr,
+	[FUSE_OPEN]		= do_open,
+	[FUSE_READ]		= do_read,
+	[FUSE_WRITE]		= do_write,
+	[FUSE_RELEASE]		= fuse_raw_reply_ok,
+	[FUSE_FSYNC]		= fuse_raw_reply_ok,
+	[FUSE_FLUSH]		= fuse_raw_reply_ok,
+	[FUSE_OPENDIR]		= do_open,
+	[FUSE_RELEASEDIR]	= fuse_raw_reply_ok,
+	[FUSE_ACCESS]		= fuse_raw_reply_ok,
+};
+
 FIXTURE(fuse_wb)
 {
-	struct server *srv;
-	pthread_t thread;
-	char dir[64];
+	struct fuse_raw_server srv;
+	struct server *s;
 	long page;
 	int fd;
-	int mounted;
 };
 
 FIXTURE_SETUP(fuse_wb)
 {
-	char opts[128];
-	pthread_t t;
-
 	if (geteuid() != 0)
 		SKIP(return, "need root or 'unshare -rUm' to mount fuse");
 
 	self->page = sysconf(_SC_PAGESIZE);
 	self->fd = -1;
 
-	self->srv = mmap(NULL, sizeof(*self->srv), PROT_READ | PROT_WRITE,
-			 MAP_SHARED | MAP_ANONYMOUS, -1, 0);
-	ASSERT_NE(MAP_FAILED, self->srv);
-
-	self->srv->fd = open("/dev/fuse", O_RDWR);
-	ASSERT_GE(self->srv->fd, 0);
-
-	strcpy(self->dir, "/tmp/fuse_wbshort_XXXXXX");
-	ASSERT_NE(NULL, mkdtemp(self->dir));
-
-	snprintf(opts, sizeof(opts),
-		 "fd=%d,rootmode=40000,user_id=0,group_id=0",
-		 self->srv->fd);
-	ASSERT_EQ(0, mount("fuse", self->dir, "fuse", 0, opts));
-	self->mounted = 1;
-
-	ASSERT_EQ(0, pthread_create(&t, NULL, server_thread, self->srv));
-	self->thread = t;
+	self->s = mmap(NULL, sizeof(*self->s), PROT_READ | PROT_WRITE,
+		       MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(MAP_FAILED, self->s);
+
+	self->srv.ops = ops;
+	self->srv.priv = self->s;
+	/* The configuration under test. */
+	self->srv.init_flags = FUSE_WRITEBACK_CACHE | FUSE_BIG_WRITES |
+			       FUSE_MAX_PAGES;
+	ASSERT_EQ(0, fuse_raw_unshare());
+	ASSERT_EQ(0, fuse_raw_open(&self->srv));
+	ASSERT_EQ(0, fuse_raw_mount(&self->srv, MNT, NULL));
 }
 
 FIXTURE_TEARDOWN(fuse_wb)
 {
 	if (self->fd >= 0)
 		close(self->fd);
-	if (self->mounted)
-		umount2(self->dir, MNT_DETACH);
-	if (self->srv && self->srv != MAP_FAILED) {
-		if (self->srv->fd > 0)
-			close(self->srv->fd);
-		munmap(self->srv, sizeof(*self->srv));
-	}
-	if (self->dir[0])
-		rmdir(self->dir);
+	fuse_raw_umount(&self->srv);
+	munmap(self->s, sizeof(*self->s));
 }
 
 /*
@@ -339,9 +249,9 @@ static void dirty_file(struct __test_metadata *_metadata,
 	char path[128];
 	char *buf;
 
-	self->srv->mode = mode;
+	self->s->mode = mode;
 
-	snprintf(path, sizeof(path), "%s/file", self->dir);
+	snprintf(path, sizeof(path), "%s/file", MNT);
 	self->fd = open(path, O_RDWR | O_CREAT | O_TRUNC, 0644);
 	ASSERT_GE(self->fd, 0);
 
@@ -358,9 +268,9 @@ static void assert_tail_dropped(struct __test_metadata *_metadata,
 {
 	uint64_t i;
 
-	ASSERT_NE(0ULL, self->srv->dropped_len);
-	for (i = 0; i < self->srv->dropped_len; i++)
-		ASSERT_EQ(0, self->srv->data[self->srv->dropped_off + i]);
+	ASSERT_NE(0ULL, self->s->dropped_len);
+	for (i = 0; i < self->s->dropped_len; i++)
+		ASSERT_EQ(0, self->s->data[self->s->dropped_off + i]);
 }
 
 /* A short reply to a single-folio writeback write must fail fsync(). */
@@ -372,7 +282,7 @@ TEST_F(fuse_wb, short_write)
 	ASSERT_EQ(EIO, errno);
 
 	/* Guard against the write having gone out writethrough instead. */
-	ASSERT_NE(0u, self->srv->wb_writes);
+	ASSERT_NE(0u, self->s->wb_writes);
 	assert_tail_dropped(_metadata, self);
 }
 
@@ -384,7 +294,7 @@ TEST_F(fuse_wb, zero_write)
 	ASSERT_EQ(-1, fsync(self->fd));
 	ASSERT_EQ(EIO, errno);
 
-	ASSERT_NE(0u, self->srv->wb_writes);
+	ASSERT_NE(0u, self->s->wb_writes);
 	assert_tail_dropped(_metadata, self);
 }
 
@@ -396,7 +306,7 @@ TEST_F(fuse_wb, short_write_multi_folio)
 	ASSERT_EQ(-1, fsync(self->fd));
 	ASSERT_EQ(EIO, errno);
 
-	ASSERT_NE(0u, self->srv->wb_writes);
+	ASSERT_NE(0u, self->s->wb_writes);
 	assert_tail_dropped(_metadata, self);
 }
 
@@ -411,7 +321,7 @@ TEST_F(fuse_wb, overlong_write)
 	ASSERT_EQ(-1, fsync(self->fd));
 	ASSERT_EQ(EIO, errno);
 
-	ASSERT_NE(0u, self->srv->wb_writes);
+	ASSERT_NE(0u, self->s->wb_writes);
 }
 
 /* Control: an error reply has always been reported by fsync(). */
@@ -422,7 +332,7 @@ TEST_F(fuse_wb, error_write)
 	ASSERT_EQ(-1, fsync(self->fd));
 	ASSERT_EQ(EIO, errno);
 
-	ASSERT_NE(0u, self->srv->wb_writes);
+	ASSERT_NE(0u, self->s->wb_writes);
 }
 
 /* Control: a full reply must still succeed, and the data must be there. */
@@ -434,10 +344,10 @@ TEST_F(fuse_wb, full_write)
 
 	ASSERT_EQ(0, fsync(self->fd));
 
-	ASSERT_NE(0u, self->srv->wb_writes);
-	ASSERT_EQ(0ULL, self->srv->dropped_len);
+	ASSERT_NE(0u, self->s->wb_writes);
+	ASSERT_EQ(0ULL, self->s->dropped_len);
 	for (i = 0; i < self->page; i++)
-		ASSERT_EQ(PATTERN, self->srv->data[i]);
+		ASSERT_EQ(PATTERN, self->s->data[i]);
 }
 
 TEST_HARNESS_MAIN
-- 
2.50.1

