Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623716;
	b=PgFjd5AEl/Zroal5ZH9RfbVHZPE5obJksvD8Ea3cxZPAdqesinX5fGhBpn1nMd3dgxEk
	 WwKP1Om1aauYgTrno50VSgQK9EWdyS2zTkZ0NABLE8QxMjYH8PHckKc3ceLuPXWHUNh5S
	 UY/Il/WZxVRzgVi8PxSXvQtEJH5jiwCNKz1LScYhT2RYeYxcC7Tz8mi5oqDB/ht/KZKBl
	 LVvuRzMSiCgcFu+kaTGQzD67NHgOhFFZxVFByMIfYPmtK9JYCM/3enVAVsvmUTJJL238h
	 jzXGn3Z/oRUXFfg2mU4lRrh7wlEbSqsaQewBoRi5l4+M6wKV5qVA5OuJ8jT6vTbGrDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623716;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3J7WkkQM1699OYxbVkZVT6m2szyeSIFDjm3fXY2TD1g=;
	b=j3hW+T04DeJ7BIQOkIHEU1Ur4CXme3MiQwZaDFCupoDsEAYwQtccYdYM6ygMOAnuFhTk
	 MvB87KBE/2ma4LqpTQ7VVzVlpB8lQtIv1qAkjTHdjTekBZhZ9K7Vu185nPjR/it19G+k2
	 UgYAmmxUsaMzUNnXDXYEHLxXXadB241ztjnBqoIMiD3ZWJMHwGDu0ib/AVS4NSrVxlfSH
	 /P7YlH1PKY6VIKcFIGiD8p0Pu1ngDpCCM5gFjwLTj5Dq/YmpUHuudhIzoXhmW1Hc8ggCm
	 LAcRiTt+lwEytYPyUCgTeugdK8IxPmKvn6SYg5mD05+uTA9CHjTGsCwzGPK2H9614gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iCfjegKZ;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9C1606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF9C1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iCfjegKZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797623715; x=1829159715;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3J7WkkQM1699OYxbVkZVT6m2szyeSIFDjm3fXY2TD1g=;
  b=iCfjegKZPLs4Sj5dRIz6YhyXqNi2EDsVzvJgrbAkwHj3+GwFPpn+Lsfh
   m1JBsofmchIlWXGZok5bIFBS8GTahisSVLG7zKI8YFVTtv4IKknbnf8tj
   Ancsq4g6zyU+ebGSgvhzMLVu+vIeo9Es/UN1OEQHb4qoEhTIDSqFxOyqM
   YmS5mUppE00zqSo8Y7pAnF4DQ7h3CIfPzUBqEtNpxj5xO3ByGi484dILG
   Oi8MP5WZsd0+RGqI3AYpm5Sb67DWSPQDL/NZZwUBxdF/H3nk5mRFIiXQ+
   f72Jf/Uch4V0mv387AdUysYOXjqN7tyweKOXIrgMUW5Q5UqcevWVzI+Ki
   g==;
X-CSE-ConnectionGUID: biEAaDwFS5ad683c2TUSLA==
X-CSE-MsgGUID: eTbgvpwDS9OkqQbEUDl4lQ==
X-IronPort-AV: E=Sophos;i="6.29,114,1794873600"; 
   d="scan'208";a="37211683"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:55:15 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:21905]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 29d7f80d-c63b-45c3-9161-b796da69c4bb; Fri, 18 Dec 2026 19:55:15 +0000 (UTC)
X-Farcaster-Flow-ID: 29d7f80d-c63b-45c3-9161-b796da69c4bb
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.217) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:55:14 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:55:13 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Luis Henriques
	<luis@igalia.com>
Subject: [PATCH 3/4] selftests/fuse: use fuse_raw_server in write_extend_eof_test
Date: Fri, 18 Dec 2026 19:51:38 +0000
Message-ID: <20261218195139.3074303-4-jamz@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Use fuse_raw_server.c for the server of write_extend_eof_test. The test
cases and assertions stay the same.

Signed-off-by: Jimmy Zuber <jamz@amazon.com>
---
 .../selftests/filesystems/fuse/Makefile       |   1 +
 .../filesystems/fuse/write_extend_eof_test.c  | 405 +++++++-----------
 2 files changed, 161 insertions(+), 245 deletions(-)

diff --git a/tools/testing/selftests/filesystems/fuse/Makefile b/tools/testing/selftests/filesystems/fuse/Makefile
index 8e369e15e4a7b..8eeb70cfe2faa 100644
--- a/tools/testing/selftests/filesystems/fuse/Makefile
+++ b/tools/testing/selftests/filesystems/fuse/Makefile
@@ -40,5 +40,6 @@ $(OUTPUT)/fuse_readdir_cache_test: fuse_common.c fuse_readdir_cache_test.c
 $(OUTPUT)/fuse_readdir_long_name_test: fuse_common.c fuse_readdir_long_name_test.c
 
 $(OUTPUT)/atomic_open_test: fuse_raw_server.c atomic_open_test.c
+$(OUTPUT)/write_extend_eof_test: fuse_raw_server.c write_extend_eof_test.c
 
 EXTRA_CLEAN := fuse_common.o
diff --git a/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c b/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
index f01e8d842c02f..0a9e64005196b 100644
--- a/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
+++ b/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
@@ -18,25 +18,22 @@
 #include <errno.h>
 #include <fcntl.h>
 #include <linux/falloc.h>
-#include <pthread.h>
 #include <stdint.h>
 #include <string.h>
 #include <unistd.h>
 #include <sys/mman.h>
-#include <sys/mount.h>
 #include <sys/stat.h>
 #include <sys/syscall.h>
-#include <sys/uio.h>
 #include <linux/fuse.h>
 
 #include "../../kselftest_harness.h"
+#include "fuse_raw_server.h"
 
-#define FUSE_ROOT_ID	1
 #define FILE_INO	2	/* "file", the file being extended */
 #define SRC_INO		3	/* "src", copy_file_range() source */
-#define MAX_WRITE	(128 * 1024)
 #define BACKING_SIZE	(4 * 1024 * 1024)
 #define POLLUTE		0xee
+#define MNT		"/tmp/mnt"
 
 /* Called directly: the libc wrapper needs off64_t and a recent enough glibc. */
 static ssize_t sys_copy_file_range(int fd_in, int64_t *off_in, int fd_out,
@@ -53,244 +50,176 @@ struct backing_file {
 	uint64_t size;
 };
 
-/* Server-side state, shared with the responder thread. */
+/* Server-side state, shared with the handlers. */
 struct server {
-	int fd;
 	unsigned int copy_ops;			/* FUSE_COPY_FILE_RANGE* seen */
 	struct backing_file file[2];		/* FILE_INO, SRC_INO */
 };
 
-static struct backing_file *lookup_file(struct server *s, uint64_t nodeid)
+static struct server *server_of(struct fuse_raw_req *req)
 {
-	return &s->file[nodeid == SRC_INO];
+	return req->srv->priv;
 }
 
-static void reply(int fd, uint64_t unique, int error, void *data, size_t len)
+static struct backing_file *lookup_file(struct fuse_raw_req *req,
+					uint64_t nodeid)
 {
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
+	return &server_of(req)->file[nodeid == SRC_INO];
 }
 
-static void fill_attr(struct fuse_attr *a, uint64_t ino, uint32_t mode,
-		      uint64_t size)
+static void do_getattr(struct fuse_raw_req *req)
 {
-	memset(a, 0, sizeof(*a));
-	a->ino = ino;
-	a->mode = mode;
-	a->nlink = 1;
-	a->size = size;
-	a->blksize = sysconf(_SC_PAGESIZE);
+	uint64_t nodeid = req->ih->nodeid;
+
+	if (nodeid == FUSE_ROOT_ID)
+		fuse_raw_reply_attr(req, nodeid, S_IFDIR | 0755, 0);
+	else
+		fuse_raw_reply_attr(req, nodeid, S_IFREG | 0644,
+				    lookup_file(req, nodeid)->size);
+}
+
+static void do_lookup(struct fuse_raw_req *req)
+{
+	/* Every name exists; "src" is the second file. */
+	uint64_t nodeid = strcmp(req->in, "src") ? FILE_INO : SRC_INO;
+
+	fuse_raw_reply_entry(req, nodeid, S_IFREG | 0644,
+			     lookup_file(req, nodeid)->size);
 }
 
-static void *server_thread(void *arg)
+static void do_open(struct fuse_raw_req *req)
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
-			/* No FUSE_WRITEBACK_CACHE: the exposed configuration. */
-			out.major = FUSE_KERNEL_VERSION;
-			out.minor = FUSE_KERNEL_MINOR_VERSION;
-			out.max_readahead = in->max_readahead;
-			out.max_write = MAX_WRITE;
-			out.max_background = 16;
-			out.congestion_threshold = 12;
-			out.flags = FUSE_MAX_PAGES;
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
-				  root ? 0 : lookup_file(s, ih->nodeid)->size);
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_LOOKUP: {
-			const char *name = (const char *)(ih + 1);
-			struct fuse_entry_out out = {0};
-			uint64_t nodeid;
-
-			/* Every name exists; "src" is the second file. */
-			nodeid = strcmp(name, "src") ? FILE_INO : SRC_INO;
-			out.nodeid = nodeid;
-			out.attr_valid = 3600;
-			out.entry_valid = 3600;
-			fill_attr(&out.attr, nodeid, S_IFREG | 0644,
-				  lookup_file(s, nodeid)->size);
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_OPEN:
-		case FUSE_OPENDIR: {
-			struct fuse_open_out out = {0};
-
-			/* Keep the cache across the write, but not direct I/O. */
-			out.open_flags = FOPEN_KEEP_CACHE;
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_READ: {
-			struct fuse_read_in *in = (void *)(ih + 1);
-			struct backing_file *f = lookup_file(s, ih->nodeid);
-			uint64_t off = in->offset;
-			uint32_t size = in->size;
-
-			if (off >= BACKING_SIZE)
-				size = 0;
-			else if (off + size > BACKING_SIZE)
-				size = BACKING_SIZE - off;
-			reply(s->fd, ih->unique, 0, f->data + off, size);
-			break;
-		}
-		case FUSE_WRITE: {
-			struct fuse_write_in *in = (void *)(ih + 1);
-			struct backing_file *f = lookup_file(s, ih->nodeid);
-			struct fuse_write_out out = {0};
-			uint64_t off = in->offset;
-			uint32_t size = in->size;
-
-			if (off < BACKING_SIZE) {
-				uint32_t c = size;
-
-				if (off + c > BACKING_SIZE)
-					c = BACKING_SIZE - off;
-				memcpy(f->data + off, in + 1, c);
-				if (off + c > f->size)
-					f->size = off + c;
-			}
-			out.size = size;
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_SETATTR: {
-			struct fuse_setattr_in *in = (void *)(ih + 1);
-			struct backing_file *f = lookup_file(s, ih->nodeid);
-			struct fuse_attr_out out = {0};
-
-			if ((in->valid & FATTR_SIZE) && in->size <= BACKING_SIZE) {
-				if (in->size > f->size)
-					memset(f->data + f->size, 0,
-					       in->size - f->size);
-				f->size = in->size;
-			}
-			out.attr_valid = 3600;
-			fill_attr(&out.attr, ih->nodeid, S_IFREG | 0644, f->size);
-			reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			break;
-		}
-		case FUSE_FALLOCATE: {
-			struct fuse_fallocate_in *in = (void *)(ih + 1);
-			struct backing_file *f = lookup_file(s, ih->nodeid);
-			uint64_t end = in->offset + in->length;
-
-			/* Only plain (size-extending) fallocate is used here. */
-			if (!(in->mode & FALLOC_FL_KEEP_SIZE) &&
-			    end <= BACKING_SIZE && end > f->size) {
-				memset(f->data + f->size, 0, end - f->size);
-				f->size = end;
-			}
-			reply(s->fd, ih->unique, 0, NULL, 0);
-			break;
-		}
-		case FUSE_COPY_FILE_RANGE:
-		case FUSE_COPY_FILE_RANGE_64: {
-			struct fuse_copy_file_range_in *in = (void *)(ih + 1);
-			struct backing_file *src = lookup_file(s, ih->nodeid);
-			struct backing_file *dst;
-			struct fuse_copy_file_range_out out64 = {0};
-			struct fuse_write_out out = {0};
-			uint64_t off_in = in->off_in;
-			uint64_t off_out = in->off_out;
-			uint64_t len = in->len;
-
-			dst = lookup_file(s, in->nodeid_out);
-			s->copy_ops++;
-			if (off_in >= BACKING_SIZE || off_out >= BACKING_SIZE) {
-				len = 0;
-			} else {
-				if (off_in + len > BACKING_SIZE)
-					len = BACKING_SIZE - off_in;
-				if (off_out + len > BACKING_SIZE)
-					len = BACKING_SIZE - off_out;
-				/* The hole left behind stays zero. */
-				memmove(dst->data + off_out, src->data + off_in,
-					len);
-				if (off_out + len > dst->size)
-					dst->size = off_out + len;
-			}
-			if (ih->opcode == FUSE_COPY_FILE_RANGE) {
-				out.size = len;
-				reply(s->fd, ih->unique, 0, &out, sizeof(out));
-			} else {
-				out64.bytes_copied = len;
-				reply(s->fd, ih->unique, 0, &out64,
-				      sizeof(out64));
-			}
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
+	/* Keep the cache across the write, but not direct I/O. */
+	fuse_raw_reply_open(req, FOPEN_KEEP_CACHE);
+}
+
+static void do_read(struct fuse_raw_req *req)
+{
+	const struct fuse_read_in *in = req->in;
+	struct backing_file *f = lookup_file(req, req->ih->nodeid);
+	uint64_t off = in->offset;
+	uint32_t size = in->size;
+
+	if (off >= BACKING_SIZE)
+		size = 0;
+	else if (off + size > BACKING_SIZE)
+		size = BACKING_SIZE - off;
+	fuse_raw_reply(req, f->data + off, size);
+}
+
+static void do_write(struct fuse_raw_req *req)
+{
+	const struct fuse_write_in *in = req->in;
+	struct backing_file *f = lookup_file(req, req->ih->nodeid);
+	struct fuse_write_out out = {0};
+	uint64_t off = in->offset;
+	uint32_t size = in->size;
+
+	if (off < BACKING_SIZE) {
+		uint32_t c = size;
+
+		if (off + c > BACKING_SIZE)
+			c = BACKING_SIZE - off;
+		memcpy(f->data + off, in + 1, c);
+		if (off + c > f->size)
+			f->size = off + c;
+	}
+	out.size = size;
+	fuse_raw_reply(req, &out, sizeof(out));
+}
+
+static void do_setattr(struct fuse_raw_req *req)
+{
+	const struct fuse_setattr_in *in = req->in;
+	struct backing_file *f = lookup_file(req, req->ih->nodeid);
+
+	if ((in->valid & FATTR_SIZE) && in->size <= BACKING_SIZE) {
+		if (in->size > f->size)
+			memset(f->data + f->size, 0, in->size - f->size);
+		f->size = in->size;
 	}
+	fuse_raw_reply_attr(req, req->ih->nodeid, S_IFREG | 0644, f->size);
 }
 
+static void do_fallocate(struct fuse_raw_req *req)
+{
+	const struct fuse_fallocate_in *in = req->in;
+	struct backing_file *f = lookup_file(req, req->ih->nodeid);
+	uint64_t end = in->offset + in->length;
+
+	/* Only plain (size-extending) fallocate is used here. */
+	if (!(in->mode & FALLOC_FL_KEEP_SIZE) &&
+	    end <= BACKING_SIZE && end > f->size) {
+		memset(f->data + f->size, 0, end - f->size);
+		f->size = end;
+	}
+	fuse_raw_reply_ok(req);
+}
+
+/* FUSE_COPY_FILE_RANGE and FUSE_COPY_FILE_RANGE_64 */
+static void do_copy_file_range(struct fuse_raw_req *req)
+{
+	const struct fuse_copy_file_range_in *in = req->in;
+	struct backing_file *src = lookup_file(req, req->ih->nodeid);
+	struct backing_file *dst = lookup_file(req, in->nodeid_out);
+	struct fuse_copy_file_range_out out64 = {0};
+	struct fuse_write_out out = {0};
+	uint64_t off_in = in->off_in;
+	uint64_t off_out = in->off_out;
+	uint64_t len = in->len;
+
+	server_of(req)->copy_ops++;
+	if (off_in >= BACKING_SIZE || off_out >= BACKING_SIZE) {
+		len = 0;
+	} else {
+		if (off_in + len > BACKING_SIZE)
+			len = BACKING_SIZE - off_in;
+		if (off_out + len > BACKING_SIZE)
+			len = BACKING_SIZE - off_out;
+		/* The hole left behind stays zero. */
+		memmove(dst->data + off_out, src->data + off_in, len);
+		if (off_out + len > dst->size)
+			dst->size = off_out + len;
+	}
+	if (req->ih->opcode == FUSE_COPY_FILE_RANGE) {
+		out.size = len;
+		fuse_raw_reply(req, &out, sizeof(out));
+	} else {
+		out64.bytes_copied = len;
+		fuse_raw_reply(req, &out64, sizeof(out64));
+	}
+}
+
+static const fuse_raw_handler ops[FUSE_RAW_NR_OPCODES] = {
+	[FUSE_LOOKUP]			= do_lookup,
+	[FUSE_GETATTR]			= do_getattr,
+	[FUSE_SETATTR]			= do_setattr,
+	[FUSE_OPEN]			= do_open,
+	[FUSE_READ]			= do_read,
+	[FUSE_WRITE]			= do_write,
+	[FUSE_RELEASE]			= fuse_raw_reply_ok,
+	[FUSE_FSYNC]			= fuse_raw_reply_ok,
+	[FUSE_FLUSH]			= fuse_raw_reply_ok,
+	[FUSE_OPENDIR]			= do_open,
+	[FUSE_RELEASEDIR]		= fuse_raw_reply_ok,
+	[FUSE_ACCESS]			= fuse_raw_reply_ok,
+	[FUSE_FALLOCATE]		= do_fallocate,
+	[FUSE_COPY_FILE_RANGE]		= do_copy_file_range,
+	[FUSE_COPY_FILE_RANGE_64]	= do_copy_file_range,
+};
+
 FIXTURE(fuse)
 {
-	struct server *srv;
-	pthread_t thread;
-	char dir[64];
+	struct fuse_raw_server srv;
+	struct server *s;
 	long page;		/* runtime page size */
 	off_t eof;		/* mid-page EOF, page-relative */
 	int fd;			/* open test file */
 	char *map;		/* mmap of the EOF page */
-	int mounted;
 };
 
 FIXTURE_SETUP(fuse)
 {
-	char opts[128];
-	pthread_t t;
-
 	if (geteuid() != 0)
 		SKIP(return, "need root to mount fuse");
 
@@ -298,24 +227,17 @@ FIXTURE_SETUP(fuse)
 	self->fd = -1;
 	self->map = MAP_FAILED;
 
-	self->srv = mmap(NULL, sizeof(*self->srv), PROT_READ | PROT_WRITE,
-			 MAP_SHARED | MAP_ANONYMOUS, -1, 0);
-	ASSERT_NE(MAP_FAILED, self->srv);
-
-	self->srv->fd = open("/dev/fuse", O_RDWR);
-	ASSERT_GE(self->srv->fd, 0);
-
-	strcpy(self->dir, "/tmp/fuse_weof_XXXXXX");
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
+	/* No FUSE_WRITEBACK_CACHE: the exposed configuration. */
+	self->srv.init_flags = FUSE_MAX_PAGES;
+	ASSERT_EQ(0, fuse_raw_unshare());
+	ASSERT_EQ(0, fuse_raw_open(&self->srv));
+	ASSERT_EQ(0, fuse_raw_mount(&self->srv, MNT, NULL));
 }
 
 FIXTURE_TEARDOWN(fuse)
@@ -324,15 +246,8 @@ FIXTURE_TEARDOWN(fuse)
 		munmap(self->map, self->page);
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
@@ -347,7 +262,7 @@ static void pollute_eof_tail(struct __test_metadata *_metadata,
 	char path[128];
 	char *buf;
 
-	snprintf(path, sizeof(path), "%s/file", self->dir);
+	snprintf(path, sizeof(path), "%s/file", MNT);
 	self->fd = open(path, O_RDWR | O_CREAT | O_TRUNC, 0644);
 	ASSERT_GE(self->fd, 0);
 	self->eof = eof;
@@ -423,7 +338,7 @@ TEST_F(fuse, copy_file_range_extend)
 	pollute_eof_tail(_metadata, self);
 	off_out = 5 * self->page;
 
-	snprintf(path, sizeof(path), "%s/src", self->dir);
+	snprintf(path, sizeof(path), "%s/src", MNT);
 	src = open(path, O_RDWR | O_CREAT | O_TRUNC, 0644);
 	ASSERT_GE(src, 0);
 
@@ -439,7 +354,7 @@ TEST_F(fuse, copy_file_range_extend)
 	close(src);
 
 	/* A splice fallback would extend via the write path instead. */
-	ASSERT_NE(0u, self->srv->copy_ops);
+	ASSERT_NE(0u, self->s->copy_ops);
 
 	assert_tail_zeroed(_metadata, self);
 }
-- 
2.50.1

