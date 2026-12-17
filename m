Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532976;
	b=Hg7m5OwTIdeeOUggRLNJNFro6iarrwhHmB5ShboNtuwX++gHatTYaKs2NbldwB5KjUpW
	 sp9AdHBijUI6xqEelZpAXeuvvp4fjnAchNRUd3PF8VimQHKtyqjMdRlkmjYc8Zce6vgjL
	 FNUuQWd4exWHTgFCx4zfWbKHXhGRas7e3kAYeYXysJmxSMLqK3TjTG5W/49LbOQBZ7gl+
	 sd+Zhl3iQPQY53rnIG+Hx6Bb1BBmtnzsvywr30wSxrdLYJKoJOfdZJinBuSAzxcU4tqwY
	 cGbaYU6/2Re+gjl3YAsakV3kbJnODuluHEzzQkm1jPMUNR/ft1AxTwlpZzzFBLTaAtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532976;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FdXzlYUeJZa8lTmRHoskZEjwRjH2McVk1VqohDxWMyE=;
	b=XpgEI4+VNP0V0URMy8qtY7SWzHtGoyAPcrpTcRRtSZaa8Z/Uc09q19d9FUnIYpBQqEJ3
	 SpYgzyy/Z90lyGHoAj7BCwECOgLfHT9ym9THYlXtjg64iUiGcKTeOnqur0urRRzjoHpI5
	 8leuv1BWvryOo5KLi/qTmSJQ9LB87pOPxnIYK/8KKTg3DhLQ/EtyZNbJ6FCQsmXBaRRxp
	 8MmcLEAmJ/179zP6DmrsMRTkDcWnshN3zxoM+odXRmH4BZ7p/DjknJmJIbhYHwVotvSO8
	 ZY7xOfzhnf2z1LxLTpdt0q3BzHCZ/UkEkLPHxBmiMF4TtpzgOz7EqgPUO3kAnbdnodg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YGpugO9Z;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B29606A69F;
	Thu, 17 Dec 2026 18:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B29606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YGpugO9Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797532974;
	bh=FdXzlYUeJZa8lTmRHoskZEjwRjH2McVk1VqohDxWMyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YGpugO9ZNXqHf3vJvfqo7R/+7k8KnxwTVwAz+huTy5qOuDpIiQ+Cer44o9hmho1mu
	 qIDV2kpSbQvulu4zyIrSkFDWvfNMm5JLG6TjcyOUzheelthWPbzdyRINIFqS6nI058
	 M13Bw9aB44/onV2LF+nlDjcjJqKAGhKlg143knIix/XC8STnyUX2MQGsXQ5xju+1f3
	 SIigNMwwS+3V5cliC14P/kWpfzQjy3fYv4yVQTjGsRHxYPMVgrV5RnvISHfah40/HL
	 3515yzH1T+6TbsV/IyToB0shx79oUmAyi/8SZpSyY3p8PxRx93zszvtvWzmvWhqg65
	 E68EKjsv+hi3Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr05p0zPNzhGw;
	Thu, 17 Dec 2026 13:42:54 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	rostedt@goodmis.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	dvhart@infradead.org,
	dave@stgolabs.net,
	andrealmeid@igalia.com,
	shuah@kernel.org,
	juri.lelli@redhat.com,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 7/8] selftests/futex: Wait for the waiter to block in futex_wait and futex_waitv
Date: Thu, 17 Dec 2026 13:42:50 -0500
Message-ID: <20261217184253.949709-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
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

The futex_wait and futex_waitv tests start a waiter thread, sleep 10ms,
and call futex_wake() once. They expect it to wake one task.

But nothing tells the waker that the waiter is blocked. If the thread
takes more than 10ms to start and block, futex_wake() finds no task. It
returns 0 and the case fails. In futex_wait the waiter also gives up
after 30ms. So a waker that sleeps longer than that finds no task
either.

In testing, three cases failed now and then: private_futex, anon_page
and private_waitv. This was on v7.4-rc1 as is, in PREEMPT_RT QEMU guests
of 8 vCPUs loaded by locktorture. Both delays were measured there: a new
thread took more than 10ms to start, and usleep(10000) lasted more than
30ms. In a second setup, futex_waitv ran as SCHED_IDLE tasks on a CPU
shared with four busy loops. It failed in 5 runs of 15.

Fix this by calling futex_wake() every millisecond until it wakes a
task, for up to 5 seconds. Add futex_wake_blocked() for that. Give the
waiter a timeout of 10 seconds, so that it does not give up before the
waker. A waiter that never blocks still fails the case, after 5
seconds.

Also join the waiter thread in the two futex_waitv cases, as futex_wait
does. They returned while the waiter could still run. The harness then
ends the test process, and loses a failure which the waiter reports
after that.

With this patch, futex_waitv passed 15 runs of 15 in the second setup.

Fixes: c3d128581f64 ("selftests: futex: Add futex wait test")
Fixes: 5e59c1d1c78c ("selftests: futex: Add sys_futex_waitv() test")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../selftests/futex/functional/futex_wait.c   | 22 ++++++--------
 .../selftests/futex/functional/futex_waitv.c  | 21 +++++++++-----
 .../selftests/futex/include/futextest.h       | 29 +++++++++++++++++++
 3 files changed, 51 insertions(+), 21 deletions(-)

diff --git a/tools/testing/selftests/futex/functional/futex_wait.c b/tools/testing/selftests/futex/functional/futex_wait.c
index 5292f5d2c3b5..df3be2806a0f 100644
--- a/tools/testing/selftests/futex/functional/futex_wait.c
+++ b/tools/testing/selftests/futex/functional/futex_wait.c
@@ -14,8 +14,10 @@
 #include "futextest.h"
 #include "kselftest_harness.h"
 
-#define timeout_ns  30000000
-#define WAKE_WAIT_US 10000
+/* The waker gives the waiter this long to block. */
+#define WAKE_TIMEOUT_MS 5000
+/* The waiter gives up after this long, which must exceed WAKE_TIMEOUT_MS. */
+#define WAIT_TIMEOUT_S 10
 #define SHM_PATH "futex_shm_file"
 
 void *futex;
@@ -32,8 +34,8 @@ static void *waiterfn(void *arg)
 	struct timespec to;
 	int res;
 
-	to.tv_sec = 0;
-	to.tv_nsec = timeout_ns;
+	to.tv_sec = WAIT_TIMEOUT_S;
+	to.tv_nsec = 0;
 
 	res = futex_wait(futex, 0, &to, args->flags);
 	if (res) {
@@ -61,10 +63,8 @@ TEST(private_futex)
 	ASSERT_EQ(pthread_create(&waiter, NULL, waiterfn, args), 0)
 		TH_LOG("pthread_create failed");
 
-	usleep(WAKE_WAIT_US);
-
 	TH_LOG("Calling private futex_wake on futex: %p", futex);
-	res = futex_wake(futex, 1, FUTEX_PRIVATE_FLAG);
+	res = futex_wake_blocked(futex, FUTEX_PRIVATE_FLAG, WAKE_TIMEOUT_MS);
 	EXPECT_EQ(res, 1)
 		TH_LOG("futex_wake private returned: %d %s", res, res < 0 ? strerror(errno) : "");
 
@@ -106,10 +106,8 @@ TEST(anon_page)
 	ASSERT_EQ(pthread_create(&waiter, NULL, waiterfn, args), 0)
 		TH_LOG("pthread_create failed");
 
-	usleep(WAKE_WAIT_US);
-
 	TH_LOG("Calling shared (page anon) futex_wake on futex: %p", futex);
-	res = futex_wake(futex, 1, 0);
+	res = futex_wake_blocked(futex, 0, WAKE_TIMEOUT_MS);
 	EXPECT_EQ(res, 1) {
 		TH_LOG("futex_wake shared (page anon) returned: %d %s",
 		       res, res < 0 ? strerror(errno) : "");
@@ -161,10 +159,8 @@ TEST(file_backed)
 	ASSERT_EQ(pthread_create(&waiter, NULL, waiterfn, args), 0)
 		TH_LOG("pthread_create failed");
 
-	usleep(WAKE_WAIT_US);
-
 	TH_LOG("Calling shared (file backed) futex_wake on futex: %p", futex);
-	res = futex_wake(shm, 1, 0);
+	res = futex_wake_blocked(shm, 0, WAKE_TIMEOUT_MS);
 	EXPECT_EQ(res, 1) {
 		TH_LOG("futex_wake shared (file backed) returned: %d %s",
 		       res, res < 0 ? strerror(errno) : "");
diff --git a/tools/testing/selftests/futex/functional/futex_waitv.c b/tools/testing/selftests/futex/functional/futex_waitv.c
index 4858d5faeecf..68cbbb9c01f1 100644
--- a/tools/testing/selftests/futex/functional/futex_waitv.c
+++ b/tools/testing/selftests/futex/functional/futex_waitv.c
@@ -20,7 +20,10 @@
 #include "futex2test.h"
 #include "kselftest_harness.h"
 
-#define WAKE_WAIT_US 10000
+/* The waker gives the waiter this long to block. */
+#define WAKE_TIMEOUT_MS 5000
+/* The waiter gives up after this long, which must exceed WAKE_TIMEOUT_MS. */
+#define WAIT_TIMEOUT_S 10
 #define NR_FUTEXES 30
 static struct futex_waitv waitv[NR_FUTEXES];
 u_int32_t futexes[NR_FUTEXES] = {0};
@@ -36,7 +39,7 @@ void *waiterfn(void *arg)
 	ASSERT_EQ(clock_gettime(CLOCK_MONOTONIC, &to), 0)
 		TH_LOG("gettime64 failed");
 
-	to.tv_sec++;
+	to.tv_sec += WAIT_TIMEOUT_S;
 
 	res = futex_waitv(waitv, NR_FUTEXES, 0, &to, CLOCK_MONOTONIC);
 	if (res < 0) {
@@ -69,11 +72,12 @@ TEST(private_waitv)
 	ASSERT_EQ(pthread_create(&waiter, NULL, waiterfn, _metadata), 0)
 		TH_LOG("pthread_create failed");
 
-	usleep(WAKE_WAIT_US);
-
-	res = futex_wake(u64_to_ptr(waitv[NR_FUTEXES - 1].uaddr), 1, FUTEX_PRIVATE_FLAG);
+	res = futex_wake_blocked(u64_to_ptr(waitv[NR_FUTEXES - 1].uaddr),
+				 FUTEX_PRIVATE_FLAG, WAKE_TIMEOUT_MS);
 	EXPECT_EQ(res, 1)
 		TH_LOG("futex_wake private returned: %d %s", res, res < 0 ? strerror(errno) : "");
+
+	pthread_join(waiter, NULL);
 }
 
 TEST(shared_waitv)
@@ -107,12 +111,13 @@ TEST(shared_waitv)
 	ASSERT_EQ(pthread_create(&waiter, NULL, waiterfn, _metadata), 0)
 		TH_LOG("pthread_create failed");
 
-	usleep(WAKE_WAIT_US);
-
-	res = futex_wake(u64_to_ptr(waitv[NR_FUTEXES - 1].uaddr), 1, 0);
+	res = futex_wake_blocked(u64_to_ptr(waitv[NR_FUTEXES - 1].uaddr), 0,
+				 WAKE_TIMEOUT_MS);
 	EXPECT_EQ(res, 1)
 		TH_LOG("futex_wake shared returned: %d %s", res, res < 0 ? strerror(errno) : "");
 
+	pthread_join(waiter, NULL);
+
 	for (i = 0; i < NR_FUTEXES; i++)
 		shmdt(u64_to_ptr(waitv[i].uaddr));
 }
diff --git a/tools/testing/selftests/futex/include/futextest.h b/tools/testing/selftests/futex/include/futextest.h
index df33f31d6994..bc76b5a2dbad 100644
--- a/tools/testing/selftests/futex/include/futextest.h
+++ b/tools/testing/selftests/futex/include/futextest.h
@@ -17,6 +17,7 @@
 #ifndef _FUTEXTEST_H
 #define _FUTEXTEST_H
 
+#include <time.h>
 #include <unistd.h>
 #include <sys/syscall.h>
 #include <sys/types.h>
@@ -118,6 +119,34 @@ futex_wake(futex_t *uaddr, int nr_wake, int opflags)
 	return futex(uaddr, FUTEX_WAKE, nr_wake, NULL, NULL, 0, opflags);
 }
 
+/**
+ * futex_wake_blocked() - wake one task once it is blocked on uaddr
+ * @timeout_ms:	how long to wait for a task to block, in milliseconds
+ *
+ * A thread that was just started may not be blocked on uaddr yet. Call
+ * futex_wake() every millisecond until it wakes a task or fails, or until
+ * @timeout_ms have passed on CLOCK_MONOTONIC. Return 1 if it woke a task,
+ * 0 on timeout, or -1 with errno set.
+ */
+static inline int
+futex_wake_blocked(futex_t *uaddr, int opflags, int timeout_ms)
+{
+	struct timespec start, now;
+	int res;
+
+	clock_gettime(CLOCK_MONOTONIC, &start);
+	for (;;) {
+		res = futex_wake(uaddr, 1, opflags);
+		if (res)
+			return res;
+		clock_gettime(CLOCK_MONOTONIC, &now);
+		if ((now.tv_sec - start.tv_sec) * 1000 +
+		    (now.tv_nsec - start.tv_nsec) / 1000000 >= timeout_ms)
+			return res;
+		usleep(1000);
+	}
+}
+
 /**
  * futex_wait_bitset() - block on uaddr with bitset
  * @bitset:	bitset to be used with futex_wake_bitset
-- 
2.47.3

