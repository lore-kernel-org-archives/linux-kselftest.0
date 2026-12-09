Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841338;
	b=HRmNQ5OWFKLiyp+nQYA06oifZbefzePm1qOVxlaaS7NOYIPyhwQUkelMMOSHVx2BWdBR
	 BLbbBHy2MmwD72il2vmsWhOoRxEKQeMXRzxr6++aspXRwO5SuW5fbOz4dzDQkmVqY7A2I
	 ddfZ9+LArT2yYkl/FgMXBL0pdYMaNgZhu81UohGbKWqPBOwkMwJ7MZPgzw2FUF57kdl+h
	 JjEDvNn+2Uj/gD5UaH2hPVC2bjVR7Ha//VKvLCPGIIxpU3so+pUF+TWFDa5mJZwf/sv1S
	 3mTU7x9bYzTqKiqyxgnGosXP8JG0PvVvj+YcB07yBpMvxYo6aiaYv7vMmg+9vGic3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1Oxt8YrkQ+09US9bKvHt2gw9I8u7GnszsvAmUnsaqh0=;
	b=lc6q5lrmoueB/WcCrjjeya1UJHqW+dUuZK2t1LajLlVvyz/NtorqyWw0DRbB03QNVUtb
	 cYqwTWzQGna+Dz5Bno9gfnbZJcxV8GegBsrZr0rav/bNATHPIQyyTS463iirIteRXEV5D
	 65JkAplqH43lmLDMtspwNh/z7wm5Xes9yBgORxKvLvqD8fc2lqAl0vBkY6hgUO27CjcUX
	 Sma1tT4Ih6ohqzZk8++T9j9i11znY0i34C0f+NbNg0fsKZFca4UPMVL1pep7+CLilx/c/
	 uIcc3UQ43cwb+7RnAlb1AcH4Vyjx+UT7BaVzPX9EtVUQmzvgz0thn2wevTWQZ2W6tBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VLY5Zd53;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC72606A33C
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 18:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC72606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VLY5Zd53
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-703be215729so552941eaf.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 10:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841337; x=1797446137; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Oxt8YrkQ+09US9bKvHt2gw9I8u7GnszsvAmUnsaqh0=;
        b=VLY5Zd53SY+i+r/1j1MNrhK6rUeQYI5E1LXI7lAzOvuEV+iuxbi62RySNE07dgszm2
         zYalueZUdASqI2iuZqck937INPCZ/gP0sgUJIJuvSpz7cc5LDziFvF2knyTxDkVIPbR5
         kRyKY49IMcpoGR/vQQD2kzZI54R0lATjSqQG1mMKhvYgjzK7IAo2ZbOg5i4l6KRF0CUy
         bd3Q8qRbIkiZsMNGPqwHoagENWZCC03Sn5DpylngvrAjaarwHygt5yYfyLd7CW1fGOIo
         RHXyBu2F8nuY7GWSsaklKgFze83hRu40izb46+1Xgt5BrArJz9KD87k1cQ+nn29b157B
         fDyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841337; x=1797446137;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Oxt8YrkQ+09US9bKvHt2gw9I8u7GnszsvAmUnsaqh0=;
        b=Auux2WAd49DD6BmpJ33R2OfnVra9X9f8bsxItqAqZnuppeieZjzuHWwRFo4N5zr5OC
         FfJIj55/q5b4VHGJac2C399/+BTxlYqjdwyANPc7ztH6HqWiPBCKBlRm28qktb3YeSsw
         t6sOdpl3pzU++As10+Stlqn3uOw/kCqgyzAmcZ+FOrl3HazPvwM9oTazB2sOOXTf0NVX
         wPbohparMoNjMH3+dO96yPDU5Q+kCe7G7Tq4DcnqQtyQQgdBeXInGKfAT0W/GOPYMWaB
         k8ddq8oQdDZB7OMA2HhuNtUjXZEBZ4sBvBplFydloLR6pGRhDN1C/rT/izWggCM5mZ3X
         1iyg==
X-Forwarded-Encrypted: i=1; AL+hErEtX36ZIOIuYi01UyT/O2aMm8hw4fnOBtSB+nD1blP8R0+VnpnD7IrUYBLj4AT2BI/lz/RHM48VHQTRJGgB7Ak=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IYPosPJkTk/Gg2UE9liNZfX8FzvgZR1lIOuki/0tyEMfw7Uxo
	jptzE9Cn8w3TMDY0mykHmrYVXkv2d1S9q4nKH1wH23yWe2MpoeH/di2+3hEd3nVMd6w=
X-Gm-Gg: AZFdTZc2sGy95fOsHZQZLJTbI8VLfh4Tf0HLMhDP935yyuS3+bXnQ4eGRD8bVYudDmW
	XKQiYnL8Cj2olq5dBk9MBByILWpJejzc8u0H3Yu6lViud1uWp1CoQVEkJOpo4MT1VFOGw7iCfHH
	ksn5vq4MGoOCynzM3ttmTn4R+WE0rnDMQ83z4uMxxv/MMlyKVeXwMI6EmFtJlufYNAtwg+mdi/F
	IKHt1xXJ7GKoECY7uH1WGYw/pjQMBVa1IemWyYziHGtB3Uz9ApdZFm4HZBB2+/fk26vxOCJ5Ioe
	9qSZns4aq23ei+wNtDbWcJE1SrWV8sdBlTgXg+Vp2CvVJmRJu2MBfyKMI0xhoaCnxBOZHG+qFhK
	9yK/auC+VyfvhjUtetADEaefwRsD5rsKu0Ka5zlfBvBsaEfmFxN6OoFv3riEhrtJK90hdqTNtX0
	hM72YQEa9pYtHm91EwYSyOpmcJGA168M8OMPZ3duppB+z74uXsSa2e0Xa6qZoF0P3cBtbbLIAbL
	Effh89UVWqLuPuhnV0VbtEF/6j/WBa1a0QsrGZtnC3fV1vVYPoBtbz6dlLFrBeW1HW4EP/7lbth
	xyChdTXz8Cx8udHEKse6YHs30u6xljuoN9Pq+LDUCkqpJsWuxFsjgIjEkcCIDGsGApurswUyXej
	PKkatj61VsoBgUYZpHPKzU+h8mZWELbrX/sOfZYUcUHWmfgg=
X-Received: by 2002:a05:6820:1c87:b0:6f6:96f1:1b5 with SMTP id 006d021491bc7-71c299a24c0mr2698792eaf.18.1796841336989;
        Wed, 09 Dec 2026 10:35:36 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac68b6esm2974259eaf.4.2026.12.09.10.35.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Wed, 09 Dec 2026 11:35:28 -0700
Subject: [PATCH v2 6/6] selftests/tty: test that io_uring doesn't sleep on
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
Message-Id: <20261209-nowait-tty-v2-6-7a3d24c4a141@kernel.dk>
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
In-Reply-To: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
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
index 000000000000..42a8edd17571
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
+ * waits for VMIN bytes until the inter-byte timer expires.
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
+	EXPECT_GT(res, 0);
+	EXPECT_LE(res, 4);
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

