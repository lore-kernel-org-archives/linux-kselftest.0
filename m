Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292598;
	b=guBBS9lZPSV5aFG8VrIG5wbiC5yvcd1Jrd6h3rSqXygVO4oXWTKVw1hhh5tFTzdam5Ur
	 6OW+7Qi8lQZm1tgE7TbEcbb/I3sgt3QWTzN6Ox47SX8bpEo4s4yZzFbrg6hcRAwgmMQs3
	 CK1a/SW391aKrcw725gIXwR39np7ysg1WB4wtStUzLR5fZu7dd7WfPdjSZJy+KOYcXL71
	 yQEzDHTj4cWPD8Q7frp/x/8ChPIVGS2Bh3x892IMizISdAiG7H8rw4AJIptiE9C2QI5Pk
	 EkbrKJogWncgjFRiOzQ/5D+3ZI5LQwcZ4YAVxZuJnMxiqfayJ89EcLPvsi2nZAnUA6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ryR66gBpYdRHoOR7WynxMXKLxjZfWL60N1YNKUkWZXg=;
	b=r5X5gvGvdqQTGqviTLafMn8+glO+7H/mLnjRKt+LD9QIafrL0h+BB16IBK/byNsuhySt
	 D2CJnkmLBPx8HtlaojspEb3cQ9IOMQqy8sGwMAUCO0uAy0zwafvdWo/gTLU95f0D15zHp
	 Co5SAqkgoo63E+CiTirvndCGnLFl1U/AZw2N7YA5WijByT4+DhLp4Zp/ZVUowGkQWHeOC
	 JfsLtMqPuNXTxK1BQ7xDXwscR+zOxE1KoqFJcfCeS3B1dzosLqCNcLabFKG9Ajz3SMWAO
	 CosUEbGQAvqpbtWj4wOfwz4wje+U0zdHGjA0QGiW/EyijToLIkuiBLFws2jFDeUo28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tKXLkvBc;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0256E606A324
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0256E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tKXLkvBc
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b324c772so39423a12.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292597; x=1797897397; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ryR66gBpYdRHoOR7WynxMXKLxjZfWL60N1YNKUkWZXg=;
        b=tKXLkvBcZw5+uMirqgZFVl1KvV0s5YAiw6wyqrXPX7euhSFV9/QgUNWfwjPx4RWkd2
         mR0avaYhPwiDHaxMeoi6ozQ97ZxjOHRPxnAcm8+ZXEA+U/hbTRDgbL0+IOSNaEA8gmky
         83DUbJio3+RzBXz0gvV4wwokUonhXeqAFIx0N+cMnYhEhrxPTRD5TkgYI1GcYJwJUTiL
         FVix1Yb68hrF6GHhA1ZOiG6Z8oRcq7BAiT9zgAc2LtP1ccgKYT1dfxl2SuoVqnEcHLry
         oz+dYGT4sGv4FxD1lwmJrDhQWWDS7sSfStHkNnT8z/agpBmLNYEGd1LVp77YyqTAy2HU
         jBlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292597; x=1797897397;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ryR66gBpYdRHoOR7WynxMXKLxjZfWL60N1YNKUkWZXg=;
        b=0Xzmq8J/q2ackK0X0Kr6F983R+rS2qy98n0UNCZaqrdqvbe1wX8dKNSg25ZP6/UOdh
         CRH/2Ohw5oo3e/BYZU+Za1efCXZW02ve2kQsjdxsmaPQ4Ki9EvEf8ENf6n55ExQgicRH
         f2RPIjin5hK1nioFT6ijDqXmib1GvbTEJrKr1hSvO35dmcKpbkEOaEzEQILtgu2jpH7i
         ULKVKplbTvNgXucoHBEhTgWWTubHxx7GJXdDrUn0fra9509Wk1hQ3QLiTmR0/mvR5C5f
         1qtLJMtOhaNoA6MWpyfFNVMnQfSvtdHW3dTVdRfZBRrTObeGEEQv9WwzfW5MV3mTC5ix
         ye+w==
X-Forwarded-Encrypted: i=1; AL+hErGXrm2Cma80caRVJYQUGSNHKqs4kykTaB9+z9MbRSco+U0DPEXo5twQzrc0B+xfUN7UXpBcC6zzPVzPtVOyvkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmf9vCUIwMRLDsYCTHCkzeNT1dFLA/Ve+jvP9bogzPafl3cDY3
	+XGlkVh4w+lKqhOjld6K5DM4cYudE+b8LMjRsjAySBQ8sAJ24JZDT7odus97oC7q1QA=
X-Gm-Gg: AZFdTZf317IyB7V8EW57HB3e3aZi9AOa70n6967qcb5cXCFsjNxOg65345E1grX40hc
	pGvEeaZhrjgV3JQkNsh4GZ/FkWaS4ITEs4eIEGXE2B3NYStFaluKlkHSRl4+RWY32+8nkDEpjGW
	1kF1Bog11lzMteTOhQkG1WxykxVRJ+6QtXN5/KkXHX/xXjbqdFrRahuDwJvn1pRw34uXVTgq5a5
	rBpzalt47EcTWa/ZjLlzEzGFhNusVJ4wBwty55AwLmoo5kx1X3oAZgbvY2zJzkzJj0oeTFHpFOk
	jxL0IlN+iLoXhwP6yz6lSBiWlBV4g5oaUYjet9DwM2LQz9+Ba5HVNqRr761ZDySQ8pGQacVjwJa
	231UYhdGFInEjWub8LKBy0zZUUN8kIgzx/9qlZshi+7XbpqQi8Be/TT7rtmDYNEgUsdBf0Jrpi5
	GDP09ogVQxBiAg6voZG81opgZGqp25dINpKT9YRJ8Z8gFCvlKid2eQrDup7AOe31OLYdVxNC7GY
	k72n9di2IEaoX5vaCipERJyygeQP4paTkludUGxtDT7nG/e7K9OIPP9k8vpt+6Vkp6hVaEXEmSa
	kXC8PPCbhnL01UeD4OKApogbrJevnYi/KHQ/PkDHTsUi7DYVD/TQY+V/VXcNqOK/MovOnbO9z4n
	gB5jBgOXXaRaKG9nHsHZx6gKP/0yYComuGmqJmOMgovm1z0U0
X-Received: by 2002:a17:90b:314c:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b8e9fee66dmr6186218a91.30.1797292597094;
        Mon, 14 Dec 2026 15:56:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9d12sm380935ad.63.2026.12.14.15.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:56:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 14 Dec 2026 16:56:30 -0700
Subject: [PATCH v3 6/6] selftests/tty: test that io_uring doesn't sleep on
 a pty
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-nowait-tty-v3-6-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
In-Reply-To: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-serial@vger.kernel.org, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2

From: Daan De Meyer <daan@amutable.com>

io_uring issues a read or write to a blocking tty inline once poll
reports the tty ready. Let's check that io_uring_enter() returns at once
for a write larger than the room in a pty, for a write without any room,
and for a non-canonical read with VMIN and VTIME set. Without IOCB_NOWAIT
support in the tty layer, the first and the last test sleep in
io_uring_enter() until a SIGALRM interrupts them.

Also check that a read with VMIN set and no VTIME doesn't complete with
less than VMIN, as it's done on a blocking file.

Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Daan De Meyer <daan@amutable.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[axboe: add read_with_vmin, don't rely on a sleep in write_without_room,
 skip on -EACCES, use KHDR_INCLUDES]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   4 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 296 ++++++++++++++++++++++++
 4 files changed, 300 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/tty/.gitignore b/tools/testing/selftests/tty/.gitignore
index 2453685d2493..47ab63f51f07 100644
--- a/tools/testing/selftests/tty/.gitignore
+++ b/tools/testing/selftests/tty/.gitignore
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
+tty_io_uring_test
 tty_tiocsti_test
 tty_tstamp_update
diff --git a/tools/testing/selftests/tty/Makefile b/tools/testing/selftests/tty/Makefile
index 7f6fbe5a0cd5..426a6b51dd1d 100644
--- a/tools/testing/selftests/tty/Makefile
+++ b/tools/testing/selftests/tty/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
-CFLAGS = -O2 -Wall
-TEST_GEN_PROGS := tty_tstamp_update tty_tiocsti_test
+CFLAGS = -O2 -Wall $(KHDR_INCLUDES)
+TEST_GEN_PROGS := tty_tstamp_update tty_tiocsti_test tty_io_uring_test
 LDLIBS += -lcap
 
 include ../lib.mk
diff --git a/tools/testing/selftests/tty/config b/tools/testing/selftests/tty/config
index c6373aba6636..7e63e1cf3e8f 100644
--- a/tools/testing/selftests/tty/config
+++ b/tools/testing/selftests/tty/config
@@ -1 +1,2 @@
+CONFIG_IO_URING=y
 CONFIG_LEGACY_TIOCSTI=y
diff --git a/tools/testing/selftests/tty/tty_io_uring_test.c b/tools/testing/selftests/tty/tty_io_uring_test.c
new file mode 100644
index 000000000000..9f50006c679d
--- /dev/null
+++ b/tools/testing/selftests/tty/tty_io_uring_test.c
@@ -0,0 +1,296 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * io_uring issues a read or write to a blocking tty inline once poll
+ * reports the tty ready. The inline attempt must not sleep in
+ * io_uring_enter(), even when the request can't complete at once.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/io_uring.h>
+#include <signal.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <termios.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+#define WRITE_SIZE (64 * 1024)
+
+struct uring {
+	int fd;
+	unsigned int *sq_tail, *sq_mask, *sq_array;
+	unsigned int *cq_head, *cq_tail, *cq_mask;
+	struct io_uring_sqe *sqes;
+	struct io_uring_cqe *cqes;
+};
+
+static int uring_setup(struct uring *r)
+{
+	struct io_uring_params p = {};
+	void *sq, *cq;
+
+	r->fd = syscall(__NR_io_uring_setup, 4, &p);
+	if (r->fd < 0)
+		return -errno;
+
+	sq = mmap(NULL, p.sq_off.array + p.sq_entries * sizeof(unsigned int),
+		  PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE, r->fd,
+		  IORING_OFF_SQ_RING);
+	cq = mmap(NULL, p.cq_off.cqes + p.cq_entries * sizeof(struct io_uring_cqe),
+		  PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE, r->fd,
+		  IORING_OFF_CQ_RING);
+	r->sqes = mmap(NULL, p.sq_entries * sizeof(struct io_uring_sqe),
+		       PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE, r->fd,
+		       IORING_OFF_SQES);
+	if (sq == MAP_FAILED || cq == MAP_FAILED || r->sqes == MAP_FAILED)
+		return -ENOMEM;
+
+	r->sq_tail = sq + p.sq_off.tail;
+	r->sq_mask = sq + p.sq_off.ring_mask;
+	r->sq_array = sq + p.sq_off.array;
+	r->cq_head = cq + p.cq_off.head;
+	r->cq_tail = cq + p.cq_off.tail;
+	r->cq_mask = cq + p.cq_off.ring_mask;
+	r->cqes = cq + p.cq_off.cqes;
+	return 0;
+}
+
+static void uring_queue(struct uring *r, int op, int fd, void *buf,
+			unsigned int len)
+{
+	unsigned int tail = *r->sq_tail, idx = tail & *r->sq_mask;
+	struct io_uring_sqe *sqe = &r->sqes[idx];
+
+	memset(sqe, 0, sizeof(*sqe));
+	sqe->opcode = op;
+	sqe->fd = fd;
+	sqe->addr = (unsigned long)buf;
+	sqe->len = len;
+	sqe->off = -1;
+	r->sq_array[idx] = idx;
+	__atomic_store_n(r->sq_tail, tail + 1, __ATOMIC_RELEASE);
+}
+
+static bool uring_reap(struct uring *r, int *res)
+{
+	unsigned int head = *r->cq_head;
+
+	if (head == __atomic_load_n(r->cq_tail, __ATOMIC_ACQUIRE))
+		return false;
+	*res = r->cqes[head & *r->cq_mask].res;
+	__atomic_store_n(r->cq_head, head + 1, __ATOMIC_RELEASE);
+	return true;
+}
+
+static double now(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec + ts.tv_nsec / 1e9;
+}
+
+static void on_alarm(int sig)
+{
+}
+
+/*
+ * Submit the queued request without waiting for it. A kernel that sleeps
+ * in the tty would block here forever, so a SIGALRM interrupts the sleep
+ * after two seconds.
+ */
+static double uring_submit_timed(struct uring *r)
+{
+	struct sigaction sa = { .sa_handler = on_alarm };
+	double start, elapsed;
+	int ret;
+
+	sigaction(SIGALRM, &sa, NULL);
+	alarm(2);
+	start = now();
+	ret = syscall(__NR_io_uring_enter, r->fd, 1, 0, 0, NULL, 0);
+	elapsed = now() - start;
+	alarm(0);
+	return ret == 1 ? elapsed : -1;
+}
+
+FIXTURE(pty) {
+	int master;
+	int slave;
+	struct uring ring;
+	char buf[WRITE_SIZE];
+};
+
+FIXTURE_SETUP(pty)
+{
+	struct termios t;
+	int ret;
+
+	self->master = posix_openpt(O_RDWR | O_NOCTTY);
+	ASSERT_GE(self->master, 0);
+	ASSERT_EQ(grantpt(self->master), 0);
+	ASSERT_EQ(unlockpt(self->master), 0);
+	self->slave = open(ptsname(self->master), O_RDWR | O_NOCTTY);
+	ASSERT_GE(self->slave, 0);
+
+	ASSERT_EQ(tcgetattr(self->slave, &t), 0);
+	cfmakeraw(&t);
+	ASSERT_EQ(tcsetattr(self->slave, TCSANOW, &t), 0);
+
+	memset(self->buf, 'x', sizeof(self->buf));
+
+	ret = uring_setup(&self->ring);
+	if (ret == -ENOSYS || ret == -EPERM || ret == -EACCES)
+		SKIP(return, "io_uring is not available");
+	ASSERT_EQ(ret, 0);
+}
+
+FIXTURE_TEARDOWN(pty)
+{
+	close(self->ring.fd);
+	close(self->slave);
+	close(self->master);
+}
+
+/* Drain the master until the request completes, for up to five seconds. */
+static bool drain_until_complete(int master, struct uring *r, int *res)
+{
+	static char sink[WRITE_SIZE];
+	double start = now();
+
+	fcntl(master, F_SETFL, O_NONBLOCK);
+	while (now() - start < 5) {
+		if (read(master, sink, sizeof(sink)) < 0 && errno != EAGAIN)
+			return false;
+		syscall(__NR_io_uring_enter, r->fd, 0, 0, IORING_ENTER_GETEVENTS,
+			NULL, 0);
+		if (uring_reap(r, res))
+			return true;
+		usleep(10000);
+	}
+	return false;
+}
+
+/* The write is larger than the room in the pty and the master isn't read. */
+TEST_F(pty, write_larger_than_room)
+{
+	double elapsed;
+	int res;
+
+	uring_queue(&self->ring, IORING_OP_WRITE, self->slave, self->buf,
+		    WRITE_SIZE);
+	elapsed = uring_submit_timed(&self->ring);
+	ASSERT_GE(elapsed, 0);
+	EXPECT_LT(elapsed, 1);
+
+	ASSERT_TRUE(drain_until_complete(self->master, &self->ring, &res));
+	EXPECT_GT(res, 0);
+	EXPECT_LE(res, WRITE_SIZE);
+}
+
+/* Without room, the write waits for the master to be read. */
+TEST_F(pty, write_without_room)
+{
+	double elapsed;
+	int nb, res, i;
+
+	nb = open(ptsname(self->master), O_RDWR | O_NOCTTY | O_NONBLOCK);
+	ASSERT_GE(nb, 0);
+	/*
+	 * The tty flip buffer work moves written data to the master after
+	 * write() returns. That frees room in the pty a moment later, and the
+	 * io_uring write below then completes at once. Fill the pty again if
+	 * that happens, the master ends up full and the room stays gone.
+	 */
+	for (i = 0; i < 100; i++) {
+		while (write(nb, self->buf, sizeof(self->buf)) > 0)
+			;
+		ASSERT_EQ(errno, EAGAIN);
+
+		uring_queue(&self->ring, IORING_OP_WRITE, self->slave,
+			    self->buf, 16);
+		elapsed = uring_submit_timed(&self->ring);
+		ASSERT_GE(elapsed, 0);
+		EXPECT_LT(elapsed, 1);
+		if (!uring_reap(&self->ring, &res))
+			break;
+		EXPECT_GT(res, 0);
+		usleep(10000);
+	}
+	close(nb);
+	ASSERT_LT(i, 100);
+
+	ASSERT_TRUE(drain_until_complete(self->master, &self->ring, &res));
+	EXPECT_EQ(res, 16);
+}
+
+/*
+ * With VTIME set, poll reports input after one byte, while a blocking read
+ * waits for VMIN bytes until the inter-byte timer expires. The read must not
+ * complete with the one byte, the rest arrives well before the timer expires.
+ */
+TEST_F(pty, read_with_vmin_and_vtime)
+{
+	struct termios t;
+	double elapsed;
+	int res;
+
+	ASSERT_EQ(tcgetattr(self->slave, &t), 0);
+	t.c_cc[VMIN] = 4;
+	t.c_cc[VTIME] = 20;
+	ASSERT_EQ(tcsetattr(self->slave, TCSANOW, &t), 0);
+	ASSERT_EQ(write(self->master, "a", 1), 1);
+	usleep(100000);
+
+	uring_queue(&self->ring, IORING_OP_READ, self->slave, self->buf, 4);
+	elapsed = uring_submit_timed(&self->ring);
+	ASSERT_GE(elapsed, 0);
+	EXPECT_LT(elapsed, 1);
+
+	ASSERT_EQ(write(self->master, "bcd", 3), 3);
+	ASSERT_TRUE(drain_until_complete(self->master, &self->ring, &res));
+	EXPECT_EQ(res, 4);
+}
+
+/*
+ * Without VTIME, a blocking read waits for all of VMIN, and poll doesn't
+ * report input before that either. The read must not complete with less.
+ */
+TEST_F(pty, read_with_vmin)
+{
+	struct termios t;
+	double elapsed;
+	int res;
+
+	ASSERT_EQ(tcgetattr(self->slave, &t), 0);
+	t.c_cc[VMIN] = 4;
+	t.c_cc[VTIME] = 0;
+	ASSERT_EQ(tcsetattr(self->slave, TCSANOW, &t), 0);
+	ASSERT_EQ(write(self->master, "a", 1), 1);
+	usleep(100000);
+
+	uring_queue(&self->ring, IORING_OP_READ, self->slave, self->buf, 4);
+	elapsed = uring_submit_timed(&self->ring);
+	ASSERT_GE(elapsed, 0);
+	EXPECT_LT(elapsed, 1);
+	EXPECT_FALSE(uring_reap(&self->ring, &res));
+
+	ASSERT_EQ(write(self->master, "bc", 2), 2);
+	usleep(100000);
+	syscall(__NR_io_uring_enter, self->ring.fd, 0, 0, IORING_ENTER_GETEVENTS,
+		NULL, 0);
+	EXPECT_FALSE(uring_reap(&self->ring, &res));
+
+	ASSERT_EQ(write(self->master, "d", 1), 1);
+	ASSERT_TRUE(drain_until_complete(self->master, &self->ring, &res));
+	EXPECT_EQ(res, 4);
+	EXPECT_EQ(memcmp(self->buf, "abcd", 4), 0);
+}
+
+TEST_HARNESS_MAIN

-- 
2.55.0

