Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623672;
	b=CtLlJUvj+9h8nkvoe4IJP0nU1EnXonyg500GfeV90xLrW3iBpEjRXTQZnfYhuPXHSMjy
	 AGwrA9BfuP6bhhX4jcUuqwzoZ/RM/skCRCk1XEyLrNgOn7YR1Ay+agezci2SsEVG3zgPH
	 zAiCztAW7ZiSsSXUDgc/Mo9unAIGKTWtEvLvFzdhyqh6YcmImqIdTplYzbn3jyKkBYWL6
	 aOQ4nWphC09BGs+CD23QRQERJZEPTow5tCE9N19fINcIcvgZ2LWTD/3qdh1pH6ScH8Trn
	 cS7cfoBFjqm4J1CuurZzkd5ZGtDrNWcv6zl0hmUI3MhFZX6Xb1AB/dfUlEMIiG+U+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623672;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=hkXPcVVZNO28enycaxEDW0xGuAIEP9FkNPdEmmp22bk=;
	b=w3pdWdTfeofzzh/PBovRIJ/sOEA/dwyNR9ZQ6eKTzIaL6fFL/s5RWTQpsTeKl4tdfC0P
	 b3sUlR0NW8DNgopmjMxNZyE4Yf5ttUMuGvoc14b6YmgtMhC+Rz5b/NHOeiBpJltivBaj+
	 eP6A0/KpJrFUYSyHjPY1lGOQbeUofS7GUa8Xiz/3atDRwspt7qFQMs8pbJd4C7fxTM/5C
	 h9InrK/divhingXJ7AvngGfNDZfJqxOXPioWfPvjZCVtWuM7izL7CeAxbDbwZnkwWAJ0y
	 57AP3ei/4iB26UPuNmfBDcnsyImZWwD8Vi8o1yaBwcfgzvkD9c20n2i7ojKYPtHC08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=N0X9DT0v;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ABA606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 19:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6ABA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=N0X9DT0v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797623671; x=1829159671;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hkXPcVVZNO28enycaxEDW0xGuAIEP9FkNPdEmmp22bk=;
  b=N0X9DT0vXKN2lW5h8yDW6nRfhFdLQSPwcwOHpWulhQ0S8nH8Yjm5+rUK
   /iqVhxqGaMP8CkuhZA6+HM1B87mJq0R8lQeZYrXmmoi1wvKDjd+gKeXwI
   z426HwF+RxbGXIpTJks4jh5+Yxq5ZxYE7qnUUViKsl0WYkmycLpRMhiYS
   XCKVMBOLojqP7VygBUQXbobgJj/kqmKXdPtfwLNztYs3+kRADDCp8d/Uh
   SqoQ0ofPzLffr1+S53iEOCgCua0oNEpiXEB8Qn+T5WVXR926T2S5mvQ53
   WnKwusSY1+juzLmf9obLGVQcGy7nt/a4ii7mUoI8SxW6RFhTja+g2eQXI
   w==;
X-CSE-ConnectionGUID: tiKW3xXmR1SdMU+lsiD5gg==
X-CSE-MsgGUID: JRGJyNRgRZeNhksovCqugg==
X-IronPort-AV: E=Sophos;i="6.29,114,1794873600"; 
   d="scan'208";a="37235725"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:54:31 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:4586]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id 90d71469-f6ab-42e9-a84d-bf933c3a40c8; Fri, 18 Dec 2026 19:54:31 +0000 (UTC)
X-Farcaster-Flow-ID: 90d71469-f6ab-42e9-a84d-bf933c3a40c8
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:54:31 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 19:54:30 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Luis Henriques
	<luis@igalia.com>
Subject: [PATCH 1/4] selftests/fuse: add a raw /dev/fuse test server
Date: Fri, 18 Dec 2026 19:51:36 +0000
Message-ID: <20261218195139.3074303-2-jamz@amazon.com>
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

Add fuse_raw_server.c, a shared server for selftests that answer FUSE
requests on /dev/fuse with raw protocol replies. It mounts, replies to
FUSE_INIT, runs the request loop, counts requests per opcode, answers
opcodes without a handler with -ENOSYS, and tears down. A test supplies
a handler table, and can wait for FUSE_INIT, FUSE_FORGET or FUSE_RELEASE
with fuse_raw_wait().

Signed-off-by: Jimmy Zuber <jamz@amazon.com>
---
 .../filesystems/fuse/fuse_raw_server.c        | 348 ++++++++++++++++++
 .../filesystems/fuse/fuse_raw_server.h        |  98 +++++
 2 files changed, 446 insertions(+)
 create mode 100644 tools/testing/selftests/filesystems/fuse/fuse_raw_server.c
 create mode 100644 tools/testing/selftests/filesystems/fuse/fuse_raw_server.h

diff --git a/tools/testing/selftests/filesystems/fuse/fuse_raw_server.c b/tools/testing/selftests/filesystems/fuse/fuse_raw_server.c
new file mode 100644
index 0000000000000..c2f7f628b6f9b
--- /dev/null
+++ b/tools/testing/selftests/filesystems/fuse/fuse_raw_server.c
@@ -0,0 +1,348 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <sched.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/mount.h>
+#include <sys/stat.h>
+#include <sys/uio.h>
+
+#include "fuse_raw_server.h"
+
+struct fuse_raw_event {
+	uint32_t opcode;
+	uint64_t nodeid;
+};
+
+static void fuse_raw_post(struct fuse_raw_server *srv, uint32_t opcode,
+			  uint64_t nodeid)
+{
+	struct fuse_raw_event ev = { opcode, nodeid };
+
+	/* The pipe is nonblocking; a full pipe means nobody waits */
+	if (write(srv->event_pipe[1], &ev, sizeof(ev)) < 0)
+		return;
+}
+
+static void fuse_raw_send(struct fuse_raw_req *req, int error,
+			  const void *data, size_t len)
+{
+	struct fuse_out_header oh = {
+		.len = sizeof(oh) + len,
+		.error = error,
+		.unique = req->ih->unique,
+	};
+	struct iovec iov[2] = { { &oh, sizeof(oh) }, { (void *)data, len } };
+
+	/*
+	 * The kernel rejects malformed replies, and the device fails after
+	 * the connection is aborted; the test checks the outcome.
+	 */
+	if (writev(req->srv->fd, iov, len ? 2 : 1) < 0)
+		return;
+}
+
+void fuse_raw_reply(struct fuse_raw_req *req, const void *data, size_t len)
+{
+	fuse_raw_send(req, 0, data, len);
+}
+
+void fuse_raw_reply_err(struct fuse_raw_req *req, int error)
+{
+	fuse_raw_send(req, error, NULL, 0);
+}
+
+void fuse_raw_reply_ok(struct fuse_raw_req *req)
+{
+	fuse_raw_send(req, 0, NULL, 0);
+}
+
+void fuse_raw_fill_attr(struct fuse_attr *attr, uint64_t ino, uint32_t mode,
+			uint64_t size)
+{
+	memset(attr, 0, sizeof(*attr));
+	attr->ino = ino;
+	attr->mode = mode;
+	attr->nlink = S_ISDIR(mode) ? 2 : 1;
+	attr->size = size;
+	attr->blksize = sysconf(_SC_PAGESIZE);
+}
+
+/* A zero @nodeid is a negative entry, cached like a found one */
+void fuse_raw_fill_entry(struct fuse_entry_out *out, uint64_t nodeid,
+			 uint32_t mode, uint64_t size)
+{
+	memset(out, 0, sizeof(*out));
+	out->entry_valid = FUSE_RAW_VALID;
+	if (!nodeid)
+		return;
+	out->nodeid = nodeid;
+	out->attr_valid = FUSE_RAW_VALID;
+	fuse_raw_fill_attr(&out->attr, nodeid, mode, size);
+}
+
+void fuse_raw_reply_entry(struct fuse_raw_req *req, uint64_t nodeid,
+			  uint32_t mode, uint64_t size)
+{
+	struct fuse_entry_out out;
+
+	fuse_raw_fill_entry(&out, nodeid, mode, size);
+	fuse_raw_reply(req, &out, sizeof(out));
+}
+
+void fuse_raw_reply_attr(struct fuse_raw_req *req, uint64_t ino,
+			 uint32_t mode, uint64_t size)
+{
+	struct fuse_attr_out out = { .attr_valid = FUSE_RAW_VALID };
+
+	fuse_raw_fill_attr(&out.attr, ino, mode, size);
+	fuse_raw_reply(req, &out, sizeof(out));
+}
+
+void fuse_raw_reply_open(struct fuse_raw_req *req, uint32_t open_flags)
+{
+	struct fuse_open_out out = { .open_flags = open_flags };
+
+	fuse_raw_reply(req, &out, sizeof(out));
+}
+
+/* Drop the dentry of @name in @parent, as a server can at any time */
+int fuse_raw_inval_entry(struct fuse_raw_server *srv, uint64_t parent,
+			 const char *name)
+{
+	struct fuse_notify_inval_entry_out out = {
+		.parent = parent,
+		.namelen = strlen(name),
+	};
+	struct fuse_out_header oh = {
+		.len = sizeof(oh) + sizeof(out) + out.namelen + 1,
+		.error = FUSE_NOTIFY_INVAL_ENTRY,
+	};
+	struct iovec iov[3] = {
+		{ &oh, sizeof(oh) },
+		{ &out, sizeof(out) },
+		{ (void *)name, out.namelen + 1 },
+	};
+	ssize_t n = writev(srv->fd, iov, 3);
+
+	if (n < 0)
+		return -errno;
+	return n == oh.len ? 0 : -EIO;
+}
+
+struct fuse_raw_node *fuse_raw_node_add(struct fuse_raw_server *srv,
+					uint64_t parent, const char *name,
+					uint32_t mode)
+{
+	struct fuse_raw_node *n;
+
+	if (srv->nr_nodes >= FUSE_RAW_MAX_NODES)
+		return NULL;
+	n = &srv->node[srv->nr_nodes++];
+	n->nodeid = FUSE_ROOT_ID + srv->nr_nodes;
+	n->parent = parent;
+	n->mode = mode;
+	n->size = 0;
+	snprintf(n->name, sizeof(n->name), "%.*s", (int)sizeof(n->name) - 1,
+		 name);
+	return n;
+}
+
+struct fuse_raw_node *fuse_raw_node_find(struct fuse_raw_server *srv,
+					 uint64_t parent, const char *name)
+{
+	int i;
+
+	for (i = 0; i < srv->nr_nodes; i++)
+		if (srv->node[i].parent == parent &&
+		    !strcmp(srv->node[i].name, name))
+			return &srv->node[i];
+	return NULL;
+}
+
+struct fuse_raw_node *fuse_raw_node_get(struct fuse_raw_server *srv,
+					uint64_t nodeid)
+{
+	int i;
+
+	for (i = 0; i < srv->nr_nodes; i++)
+		if (srv->node[i].nodeid == nodeid)
+			return &srv->node[i];
+	return NULL;
+}
+
+static void fuse_raw_init(struct fuse_raw_req *req)
+{
+	const struct fuse_init_in *in = req->in;
+	struct fuse_raw_server *srv = req->srv;
+	struct fuse_init_out out = {
+		.major = FUSE_KERNEL_VERSION,
+		.minor = srv->minor,
+		.max_readahead = in->max_readahead,
+		.flags = srv->init_flags,
+		.flags2 = srv->init_flags >> 32,
+		.max_background = 16,
+		.congestion_threshold = 12,
+		.max_write = srv->max_write,
+	};
+
+	srv->kernel_minor = in->minor;
+	if (!out.minor)
+		out.minor = in->minor < FUSE_KERNEL_MINOR_VERSION ?
+			    in->minor : FUSE_KERNEL_MINOR_VERSION;
+	if (out.flags2)
+		out.flags |= FUSE_INIT_EXT;
+	if (srv->init_flags & FUSE_MAX_PAGES)
+		out.max_pages = srv->max_write / sysconf(_SC_PAGESIZE);
+	fuse_raw_reply(req, &out, sizeof(out));
+}
+
+static void fuse_raw_dispatch(struct fuse_raw_server *srv,
+			      const struct fuse_in_header *ih)
+{
+	const struct fuse_batch_forget_in *batch = (const void *)(ih + 1);
+	const struct fuse_forget_one *one = (const void *)(batch + 1);
+	struct fuse_raw_req req = { srv, ih, ih + 1 };
+	uint32_t op = ih->opcode;
+	uint32_t i;
+
+	if (op < FUSE_RAW_NR_OPCODES)
+		srv->nr[op]++;
+	switch (op) {
+	case FUSE_INIT:
+		fuse_raw_init(&req);
+		break;
+	case FUSE_FORGET:
+		/* FORGETs take no reply */
+		break;
+	case FUSE_BATCH_FORGET:
+		for (i = 0; i < batch->count; i++)
+			fuse_raw_post(srv, FUSE_FORGET, one[i].nodeid);
+		return;
+	default:
+		if (op < FUSE_RAW_NR_OPCODES && srv->ops[op])
+			srv->ops[op](&req);
+		else
+			fuse_raw_reply_err(&req, -ENOSYS);
+		break;
+	}
+	if (op == FUSE_INIT || op == FUSE_FORGET || op == FUSE_RELEASE)
+		fuse_raw_post(srv, op, ih->nodeid);
+}
+
+static void *fuse_raw_loop(void *arg)
+{
+	struct fuse_raw_server *srv = arg;
+
+	for (;;) {
+		ssize_t n = read(srv->fd, srv->buf, srv->bufsize);
+
+		if (n < 0 && (errno == EINTR || errno == EAGAIN))
+			continue;
+		/* The connection is aborted */
+		if (n < 0)
+			return NULL;
+		if (n >= (ssize_t)sizeof(struct fuse_in_header))
+			fuse_raw_dispatch(srv, (void *)srv->buf);
+	}
+}
+
+/*
+ * Enter a private mount namespace with a tmpfs on /tmp. The mounts go away
+ * when the test process exits. Returns 0 or -errno.
+ */
+int fuse_raw_unshare(void)
+{
+	if (unshare(CLONE_NEWNS) ||
+	    mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL) ||
+	    mount("tmpfs", "/tmp", "tmpfs", 0, NULL))
+		return -errno;
+	return 0;
+}
+
+/* Open /dev/fuse. Returns 0 or -errno. */
+int fuse_raw_open(struct fuse_raw_server *srv)
+{
+	srv->fd = open("/dev/fuse", O_RDWR);
+	return srv->fd < 0 ? -errno : 0;
+}
+
+/*
+ * Mount the device on @mnt with @opts added to the mount options, start the
+ * request loop, and wait for the reply to FUSE_INIT. Returns 0 or -errno.
+ */
+int fuse_raw_mount(struct fuse_raw_server *srv, const char *mnt,
+		   const char *opts)
+{
+	char data[256];
+	int err;
+
+	if (!srv->max_write)
+		srv->max_write = FUSE_RAW_MAX_WRITE;
+	srv->bufsize = srv->max_write + 4096;
+	srv->buf = malloc(srv->bufsize);
+	if (!srv->buf)
+		return -ENOMEM;
+	if (pipe(srv->event_pipe) ||
+	    fcntl(srv->event_pipe[1], F_SETFL, O_NONBLOCK))
+		return -errno;
+	if (mkdir(mnt, 0755) && errno != EEXIST)
+		return -errno;
+	snprintf(data, sizeof(data),
+		 "fd=%d,rootmode=40000,user_id=0,group_id=0%s%s",
+		 srv->fd, opts ? "," : "", opts ? opts : "");
+	if (mount("fuse", mnt, "fuse", 0, data))
+		return -errno;
+	err = pthread_create(&srv->thread, NULL, fuse_raw_loop, srv);
+	if (err) {
+		umount2(mnt, MNT_FORCE);
+		return -err;
+	}
+	srv->mnt = mnt;
+	return fuse_raw_wait(srv, FUSE_INIT, 0);
+}
+
+/*
+ * Abort the connection, unmount, and join the request loop, after a
+ * successful fuse_raw_mount().
+ */
+void fuse_raw_umount(struct fuse_raw_server *srv)
+{
+	/* MNT_FORCE aborts the connection, which ends the request loop */
+	umount2(srv->mnt, MNT_FORCE);
+	pthread_join(srv->thread, NULL);
+	close(srv->fd);
+	close(srv->event_pipe[0]);
+	close(srv->event_pipe[1]);
+	free(srv->buf);
+}
+
+/*
+ * Wait for the server to receive @opcode for @nodeid: FUSE_INIT, FUSE_FORGET
+ * (also each entry of FUSE_BATCH_FORGET) or FUSE_RELEASE, after its reply.
+ * Events arrive in the order of the requests; this consumes the events up to
+ * the match. Returns 0, or -ETIMEDOUT after FUSE_RAW_WAIT_MS.
+ */
+int fuse_raw_wait(struct fuse_raw_server *srv, uint32_t opcode,
+		  uint64_t nodeid)
+{
+	struct pollfd pfd = { .fd = srv->event_pipe[0], .events = POLLIN };
+	struct fuse_raw_event ev;
+
+	do {
+		int n = poll(&pfd, 1, FUSE_RAW_WAIT_MS);
+
+		if (n < 0)
+			return -errno;
+		if (!n)
+			return -ETIMEDOUT;
+		if (read(srv->event_pipe[0], &ev, sizeof(ev)) != sizeof(ev))
+			return -EIO;
+	} while (ev.opcode != opcode || ev.nodeid != nodeid);
+	return 0;
+}
diff --git a/tools/testing/selftests/filesystems/fuse/fuse_raw_server.h b/tools/testing/selftests/filesystems/fuse/fuse_raw_server.h
new file mode 100644
index 0000000000000..0f9383fa24bd1
--- /dev/null
+++ b/tools/testing/selftests/filesystems/fuse/fuse_raw_server.h
@@ -0,0 +1,98 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * A FUSE server for selftests that reads requests from /dev/fuse and
+ * replies with raw protocol structs, so a test controls every byte that
+ * the kernel sees.
+ */
+#ifndef __SELFTEST_FUSE_RAW_SERVER_H__
+#define __SELFTEST_FUSE_RAW_SERVER_H__
+
+#include <pthread.h>
+#include <stdint.h>
+#include <linux/fuse.h>
+
+#define FUSE_RAW_NR_OPCODES	64
+#define FUSE_RAW_MAX_NODES	16
+#define FUSE_RAW_MAX_WRITE	(128 * 1024)
+/* Entry and attribute timeout of the reply helpers, in seconds */
+#define FUSE_RAW_VALID		3600
+/* Timeout of fuse_raw_wait(), in milliseconds */
+#define FUSE_RAW_WAIT_MS	10000
+
+struct fuse_raw_server;
+
+struct fuse_raw_req {
+	struct fuse_raw_server *srv;
+	const struct fuse_in_header *ih;
+	/* The request arguments, after the header */
+	const void *in;
+};
+
+typedef void (*fuse_raw_handler)(struct fuse_raw_req *req);
+
+/* An entry of the optional inode and dentry table */
+struct fuse_raw_node {
+	uint64_t nodeid;
+	uint64_t parent;
+	uint32_t mode;
+	uint64_t size;
+	char name[64];
+};
+
+struct fuse_raw_server {
+	/*
+	 * Set by the test before fuse_raw_mount(). The library replies to
+	 * FUSE_INIT and takes FUSE_FORGET and FUSE_BATCH_FORGET, and an
+	 * opcode without a handler gets -ENOSYS.
+	 */
+	const fuse_raw_handler *ops;	/* FUSE_RAW_NR_OPCODES entries */
+	void *priv;			/* for the handlers */
+	uint32_t minor;			/* 0: the lower of kernel and uapi */
+	uint64_t init_flags;		/* bits 32-63 go to flags2 */
+	uint32_t max_write;		/* 0: FUSE_RAW_MAX_WRITE */
+
+	/* Set by the library */
+	int fd;
+	uint32_t kernel_minor;		/* from the kernel's FUSE_INIT */
+	int nr[FUSE_RAW_NR_OPCODES];	/* requests received, by opcode */
+	struct fuse_raw_node node[FUSE_RAW_MAX_NODES];
+	int nr_nodes;
+	const char *mnt;
+	pthread_t thread;
+	int event_pipe[2];
+	char *buf;
+	size_t bufsize;
+};
+
+int fuse_raw_unshare(void);
+int fuse_raw_open(struct fuse_raw_server *srv);
+int fuse_raw_mount(struct fuse_raw_server *srv, const char *mnt,
+		   const char *opts);
+void fuse_raw_umount(struct fuse_raw_server *srv);
+int fuse_raw_wait(struct fuse_raw_server *srv, uint32_t opcode,
+		  uint64_t nodeid);
+
+void fuse_raw_reply(struct fuse_raw_req *req, const void *data, size_t len);
+void fuse_raw_reply_err(struct fuse_raw_req *req, int error);
+void fuse_raw_reply_ok(struct fuse_raw_req *req);
+void fuse_raw_fill_attr(struct fuse_attr *attr, uint64_t ino, uint32_t mode,
+			uint64_t size);
+void fuse_raw_fill_entry(struct fuse_entry_out *out, uint64_t nodeid,
+			 uint32_t mode, uint64_t size);
+void fuse_raw_reply_entry(struct fuse_raw_req *req, uint64_t nodeid,
+			  uint32_t mode, uint64_t size);
+void fuse_raw_reply_attr(struct fuse_raw_req *req, uint64_t ino,
+			 uint32_t mode, uint64_t size);
+void fuse_raw_reply_open(struct fuse_raw_req *req, uint32_t open_flags);
+int fuse_raw_inval_entry(struct fuse_raw_server *srv, uint64_t parent,
+			 const char *name);
+
+struct fuse_raw_node *fuse_raw_node_add(struct fuse_raw_server *srv,
+					uint64_t parent, const char *name,
+					uint32_t mode);
+struct fuse_raw_node *fuse_raw_node_find(struct fuse_raw_server *srv,
+					 uint64_t parent, const char *name);
+struct fuse_raw_node *fuse_raw_node_get(struct fuse_raw_server *srv,
+					uint64_t nodeid);
+
+#endif /* __SELFTEST_FUSE_RAW_SERVER_H__ */
-- 
2.50.1

