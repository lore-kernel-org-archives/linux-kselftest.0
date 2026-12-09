Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835412;
	b=g6Rzr/A7tK6XAUPgyQ8EySHC4M59LHDpXjzwjyCoWZxb71jhMvMbqvn1loYqz0O9n09M
	 JyKE73jNUhNyidc1+lLw9CJfhrOlJAqRKrLGFl5pBRpCWDjpuwKzrNzaTW6S7MAuCTFN+
	 pJIs0DYrR+ejIKw5qb9fHwNnHap9cu5dwc0exDBfs1f7BR8RT/phsaEAdbxcA5MtpB/4B
	 yNu/DM6/KgJYvobktyiiBchDVAaczcpgU0hJuTEz8o4/GkvU8wPs5Bo44WMNAsm+GFmmJ
	 kKVVV+BPyXdvNbAgZ9T1XTTjVA8K/PzAkcdfh0hgibxmRmBEofKIoGESlwR1kQtS+3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835412;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YGjVZvCW8EqujtAwvYVU7kxkdbymY4TOXIYfymSdVAU=;
	b=Tp7etYalAfRq+C6Ri0oXoOMvZRABYEx4TVcv0iawycNZvW4XO3oFLpAVrQC4cia3V9ML
	 edB4R/CsIs3DsfNmTfrPbKw5+Mjh5/Uc4KCmobO+vYpmFJqgVF1PgebopUwsJdNxY4dSW
	 SLu9qtX5LQfYc8MclDoodZ24HWgC99TvP7GXYZ79+Ti7CHejgDA+B+QS6cqLIvQOOQaTO
	 nyco0pVIYxHbzvgaLSUjPVY6drF1PEY6sm4n0Hc5nXsfGq2pz0o/OawvoLC2iHD6LRSrm
	 sQ+TcKC5wUEeu9BSmeGmCbFxPiwHNremORQzmqJhCEvucOQK8iET6cC9K4DERVZtSMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=CRsnIsJl;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F0B606A6A8;
	Wed,  9 Dec 2026 16:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F0B606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=CRsnIsJl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796835402;
	bh=YGjVZvCW8EqujtAwvYVU7kxkdbymY4TOXIYfymSdVAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CRsnIsJlEW/q2rOLK95qc2SB4lojdbLIealiH44aztt1GeRE8qKrES8atNEzmxEkW
	 Hmablg5MhI5q62H2f6ChEfMcA18G6sN2R0/5k+PAPxT0yE0iWWpKnB0CM9kb9j11cA
	 bTUbWtEUa7G/SYRIuvefnyDxrW3qDCr2dris0CtvpFuJ9nYaZ98FdB4mBR9ZDWzl4N
	 tfcEoze3tOoYmmOmot44+Ha/Kpvsvd7G7Rcgn0MLE9ie5+iAtWLUrBIUgOTRYkAkoX
	 sf5DONq8ndUzmDHdbn4wounga0t4mDTpCzFZzU+nWLuk0/KBCDL7uh6yyaInzkVcK0
	 Feznp+OWqe1Vw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jl26y4pp2zd1v;
	Wed, 09 Dec 2026 11:56:42 -0500 (EST)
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
Subject: [PATCH v3 7/8] selftests/futex: Wait for the waiter to block in futex_wait and futex_waitv
Date: Wed,  9 Dec 2026 11:56:36 -0500
Message-ID: <20261209165638.570115-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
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
takes more than 10ms to start and to block, futex_wake() finds no task
and returns 0, and the case fails. In futex_wait the waiter also gives
up after 30ms. So a waker that sleeps longer than that finds no task
either.

In testing, three cases failed now and then: private_futex, anon_page
and private_waitv. This was on PREEMPT_RT QEMU guests of 8 vCPUs with
locktorture running, on v7.4-rc1 with and without the rtmutex fixes. A
probe measured both delays there. A new thread took more than 10ms to
start in 0.5% of the tries. usleep(10ms) slept more than 30ms in 2% of
them. Run as SCHED_IDLE tasks on a CPU shared with four busy loops,
futex_waitv failed in 5 runs of 15.

Fix this by calling futex_wake() every millisecond until it wakes a
task, for up to 5 seconds. Add futex_wake_blocked() for that. Give the
waiter a timeout of 10 seconds, so that it outlasts the waker. A waiter
that never blocks still fails the case, after 5 seconds.

Also join the waiter thread in the two futex_waitv cases. They returned
while it could still run. The harness then ends the test process, and
the check which the waiter makes could be lost.

With this patch, futex_waitv passed 15 runs of 15 in the SCHED_IDLE
setup.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../selftests/futex/functional/futex_wait.c   | 22 ++++++++-----------
 .../selftests/futex/functional/futex_waitv.c  | 21 +++++++++++-------
 .../selftests/futex/include/futextest.h       | 21 ++++++++++++++++++
 3 files changed, 43 insertions(+), 21 deletions(-)

diff --git a/tools/testing/selftests/futex/functional/futex_wait.c b/tools/testing/selftests/futex/functional/futex_wait.c
index 5292f5d2c3b5..f7e64b56ba4f 100644
--- a/tools/testing/selftests/futex/functional/futex_wait.c
+++ b/tools/testing/selftests/futex/functional/futex_wait.c
@@ -14,8 +14,10 @@
 #include "futextest.h"
 #include "kselftest_harness.h"
 
-#define timeout_ns  30000000
-#define WAKE_WAIT_US 10000
+/* The waker gives the waiter this long to block. */
+#define WAKE_TIMEOUT_MS 5000
+/* The waiter gives up after this long. It must outlast the waker. */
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
index 4858d5faeecf..d00a93f56cbe 100644
--- a/tools/testing/selftests/futex/functional/futex_waitv.c
+++ b/tools/testing/selftests/futex/functional/futex_waitv.c
@@ -20,7 +20,10 @@
 #include "futex2test.h"
 #include "kselftest_harness.h"
 
-#define WAKE_WAIT_US 10000
+/* The waker gives the waiter this long to block. */
+#define WAKE_TIMEOUT_MS 5000
+/* The waiter gives up after this long. It must outlast the waker. */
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
index df33f31d6994..25a8d591c5b9 100644
--- a/tools/testing/selftests/futex/include/futextest.h
+++ b/tools/testing/selftests/futex/include/futextest.h
@@ -118,6 +118,27 @@ futex_wake(futex_t *uaddr, int nr_wake, int opflags)
 	return futex(uaddr, FUTEX_WAKE, nr_wake, NULL, NULL, 0, opflags);
 }
 
+/**
+ * futex_wake_blocked() - wake one task once it is blocked on uaddr
+ * @timeout_ms:	how long to wait for a task to block, in milliseconds
+ *
+ * A thread that was just started may not be blocked on uaddr yet. Call
+ * futex_wake() every millisecond until it wakes a task, or until
+ * @timeout_ms have passed. Return what the last futex_wake() returned.
+ */
+static inline int
+futex_wake_blocked(futex_t *uaddr, int opflags, int timeout_ms)
+{
+	int res;
+
+	for (;;) {
+		res = futex_wake(uaddr, 1, opflags);
+		if (res || timeout_ms-- <= 0)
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

