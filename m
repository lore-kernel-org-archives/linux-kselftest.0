Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614213;
	b=WhrsECHSinFtHS1MEWifmXWGXR9QkFQNASL8ebL78w1ARJtS8vJ89u8t9yB36wj5jd7b
	 lr7mEUryAsz7e6N/vyXZQ2bmCeO4CmWXWvxE1AXq8VIOXcnKABFX02dPhwlsYUsuC9u13
	 MR1QMPPj1TTAw5guAny7ZvLsJg+HhUFd0TAK5O+qra+dtNiZXFmWGzdM+m8/sr0m5B7Ij
	 FAeojdK6wIDhn5Cbgr/mqsTAyNd1qi/l7LXtcoF0g+a4PPY80Hn93E01Pffm6DjNFgmrQ
	 hAZzzrAXJnule2hqdqRXl4SC/rBZk6xi2Jc+cWqj0NFrT4JPrE+VvZlu1J+uS8tloTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614213;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ym0nQvc1wwyTyV15WS4OIrSET4Qjv2mLZWNqG1HnwSs=;
	b=vS6zKp15WGeNCUFxAdK2yB2vgB/LzCMe1/Cw9a/vTmL+9HyFYYgEprt0RzIYeLkzfwJN
	 2u9RJPnik16YOhdcnjSTlcW1OonMca4mphe5YHbAuq4PQHyp/ITnBuH8z/m15YFwTBGxq
	 9QUb/VpzsleKdhF7pHL9qTgC8hg1mtDaNNNHe8PGToX8rlpeQ8dXwaaOOc5L+zDxdSq5a
	 BPsBJ+58UkKNXZaW0ql4FXNeflH5X1y8+VC4OKaA6zE3GVaZ4n/zn/BUBeK2aCdakHCyl
	 0Hzzv1/oholkGWDoWxkQj4qyzXYoguvcpfhpeippuPn0cZVEA25TXOUfEZ35i8FUgsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hMac1UZS;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B872160A2627;
	Fri, 18 Dec 2026 17:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B872160A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hMac1UZS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614210;
	bh=ym0nQvc1wwyTyV15WS4OIrSET4Qjv2mLZWNqG1HnwSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hMac1UZSCuarr3q8+4WH8mwytVFUbCWqJbl5mhjUKDavJ6IFu7zM17HO7/G5sEfno
	 rWJSmH2h38XUHxNsHbSSIjQ2XkIs35RvjUOMKOcEsd5sSmxmXlkjtvruEF8BuyLXQZ
	 Bs4uqGEilBu1cyg36guCuiB/ddj83MXM4cpKzBrqySIET5OlS7BJCze8OF5o6y5aSo
	 Nc9uablA3dSaKZrrXeyrE1uuUJWpVTeVWft5HoNhKHTwWFmhK2PzzIEEG5IbjlyFYv
	 X8+fWRyNolukEu/mmCGpGNXDVtxd1rGCKEjmkAp4QhHOyWrtqW5VCw1GjninhC8PGf
	 2/+QQrot4TUvQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ8243HLzh68;
	Fri, 18 Dec 2026 12:16:50 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v17 41/51] selftests/sched: Test parameter changes in deadline_bw_test
Date: Fri, 18 Dec 2026 12:16:33 -0500
Message-ID: <83fb7dd5857ec7b4e7cbd776b63bc3fac8212d54.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

Add 18 cases to deadline_bw_test, for "sched/deadline: Keep the debt
of a task across a change of parameters". The comment above each case
gives its scenario.

These 10 cases fail on tip sched/core. They pass from that fix:
- change_running_new_params
- constrained_gap_change_running
- change_constrained_new_params
- setattr_blocked_new_period
- period_grown_untouched
- deadline_widened_asleep
- period_shrunk_throttled
- period_shrunk_throttled_started
- runtime_raised_waited
- params_swap_overload

constrained_gap_change_running waits more than a period after H is
ready, before it starts T. The wakeup of H then starts a new period with
all its runtime. Without the wait, a delay of the main thread could cut
that runtime, and the case could fail.

params_swap_overload builds Example 1 of Tang, Anderson and Abeni
(RTNS 2021). The case moves a runtime of 70ms back and forth between
two tasks with sched_setattr(). Admission control grants them 71% of
the CPU.
Without the debt fix, they take nearly all of it.

The other eight cases check that the next period after a change starts
neither too early nor too late, as the debt fix sets it. They pass on
tip sched/core and with the whole series.

return_case() gets two modes, where the task changes its own
parameters while it runs and stays in SCHED_DEADLINE.
change_running_new_params and change_constrained_new_params use them.

run_p_cases() now waits after each case until total_bw and this_bw are
back to their values before the case, or lower, for up to 10s. Each
case runs in a one-CPU partition root made anew, which rebuilds the
accounting. A task that exits before its 0-lag time stays counted
across that rebuild, until that time. With a debt, this lasts for
seconds. random_mix compares the bandwidth at its start and at its
end. Without the wait, it failed in most runs right after
params_swap_overload.

With the whole series, every case of deadline_bw_test that runs
passes, PREEMPT_RT included. The runs were in x86 guests of 8 CPUs,
with and without isolcpus=domain on one CPU, and also without
CONFIG_CPUSETS. 21 cases skip in all of them: they need a setup that
these runs lack, such as two isolated CPUs. No kernel warning is
logged.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../sched/deadline/deadline_bw_test.c         | 1641 ++++++++++++++++-
 1 file changed, 1627 insertions(+), 14 deletions(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index a7037dd07e60..6318111b491f 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -35,7 +35,9 @@
  *
  * The cases of p_cases[] run next, with P, a partition root of the last
  * housekeeping CPU. P is made anew for each case. Making it rebuilds the
- * accounting, which clears what an earlier case left.
+ * accounting, which clears what an earlier case leaked. The rebuild keeps
+ * the bandwidth of a task that exited before its 0-lag time: run_p_cases()
+ * waits for that time after each case.
  *
  * The cases of hp_cases[] run after them, without P. These are the
  * hotplug cases, and the cases with no_hp set, which take no CPU
@@ -57,6 +59,7 @@
 #include <fcntl.h>
 #include <limits.h>
 #include <pthread.h>
+#include <sys/klog.h>
 #include <sched.h>
 #include <semaphore.h>
 #include <signal.h>
@@ -2074,9 +2077,12 @@ static atomic_int ret_first_period_ms;
  *   SCHED_DEADLINE, while it runs.
  * - 1: the thread sleeps. The main thread switches it to SCHED_OTHER and
  *   back.
- * - 2: the thread sleeps. The main thread changes it to 8ms in 20ms,
+ * - 2: the thread changes its own parameters while it runs. It stays in
+ *   SCHED_DEADLINE.
+ * - 3: as 2, to a constrained deadline: 8ms in 20ms, every 100ms.
+ * - 4: the thread sleeps. The main thread changes it to 8ms in 20ms,
  *   every 100ms.
- * The new parameters are 10ms every 100ms, except in mode 2. Then
+ * The new parameters are 10ms every 100ms, except in modes 3 and 4. Then
  * spin until 100ms have passed. Store in ret_first_period_ms the CPU time
  * used in those 100ms, in ms. Return NULL, or 1 on an error.
  */
@@ -2093,11 +2099,13 @@ static void *returner(void *arg)
 		return (void *)1;
 	}
 	spin_ns(20 * NSEC_PER_MSEC);
-	if (mode) {
+	if (mode == 1 || mode == 4) {
 		sem_post(&ret_ready);
 		sem_wait_sig(&ret_go);
+	} else if (mode == 3) {
+		err = set_constrained(0, 8 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, PERIOD);
 	} else {
-		err = set_other(0);
+		err = mode ? 0 : set_other(0);
 		if (!err)
 			err = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
 	}
@@ -2116,7 +2124,7 @@ static void *returner(void *arg)
 /*
  * Run a return case: returner() with @mode as its argument. The thread
  * must get about 10ms of CPU time in the 100ms after the change, 8ms in
- * mode 2. That is its new runtime, not the 30ms left from the old
+ * modes 3 and 4. That is its new runtime, not the 30ms left from the old
  * one. The case fails above 20ms.
  */
 static int return_case(long mode)
@@ -2134,7 +2142,7 @@ static int return_case(long mode)
 		ksft_print_msg("the task thread could not start\n");
 		return KSFT_FAIL;
 	}
-	if (mode) {
+	if (mode == 1 || mode == 4) {
 		if (sem_wait_for(&ret_ready, 5000)) {
 			/* The thread may get there late. Let it end. */
 			sem_post(&ret_go);
@@ -2147,7 +2155,7 @@ static int return_case(long mode)
 			err = set_other(ret_tid);
 		if (!err && mode == 1)
 			err = set_deadline(ret_tid, 10 * NSEC_PER_MSEC, PERIOD);
-		if (!err && mode == 2)
+		if (!err && mode == 4)
 			err = set_constrained(ret_tid, 8 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC,
 					      PERIOD);
 		sem_post(&ret_go);
@@ -2191,16 +2199,1242 @@ static int return_asleep_new_params(void)
 	return return_case(1);
 }
 
+/* The same, for a task that changes its parameters within the class. */
+static int change_running_new_params(void)
+{
+	return return_case(2);
+}
+
 /*
- * A task of 50ms every 100ms has 30ms left, and sleeps. The main thread
- * changes it to 8ms in 20ms, every 100ms. Its deadline stays 80ms ahead.
- * A check by density alone would keep the 30ms: over those 80ms, the new
- * density allows 32ms. The task must keep no more than its new 8ms. The
+ * A running task of 50ms every 100ms has 30ms left. It changes itself to
+ * 8ms in 20ms, every 100ms. Its deadline stays 80ms ahead. A check by
+ * density alone would keep the 30ms: over those 80ms, the new density
+ * allows 32ms. The task must keep no more than its new 8ms.
+ */
+static int change_constrained_new_params(void)
+{
+	return return_case(3);
+}
+
+/*
+ * The same, for a task that the main thread changes while it sleeps. The
  * check is at its wakeup.
  */
 static int wake_constrained_new_params(void)
 {
-	return return_case(2);
+	return return_case(4);
+}
+
+static sem_t shrink_ready;
+static _Atomic pid_t shrink_tid;
+static _Atomic unsigned long long shrink_t0;
+static _Atomic long long shrink_back_ms;
+
+/*
+ * Run as T of wake_after_deadline_shrunk(). Its comment has the steps.
+ * Store in shrink_back_ms the time at which T runs after its sleep.
+ * Return NULL, or 1 on an error.
+ */
+static void *shrink_t(void *arg)
+{
+	struct timespec ts;
+	uint64_t t0, end;
+	int err;
+
+	shrink_tid = gettid_();
+	err = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+	t0 = now_ns();
+	shrink_t0 = t0;
+	/* A tid of 0 tells the main thread that T was refused. */
+	if (err)
+		shrink_tid = 0;
+	sem_post(&shrink_ready);
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	spin_ns(NSEC_PER_MSEC);
+	end = t0 + 110 * NSEC_PER_MSEC;
+	ts.tv_sec = end / NSEC_PER_SEC;
+	ts.tv_nsec = end % NSEC_PER_SEC;
+	while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL) == EINTR)
+		;
+	shrink_back_ms = (now_ns() - t0) / NSEC_PER_MSEC;
+	if (set_other(0))
+		ksft_print_msg("T cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Shorten the relative deadline of a task asleep past its deadline:
+ * 1. T makes itself a deadline task of 10ms every 100ms, at 0ms. Its
+ *    deadline is 100ms. It runs 1ms, and sleeps until 110ms.
+ * 2. At 105ms, the main thread changes T to 10ms in 20ms, every 100ms.
+ * 3. T wakes up at 110ms.
+ *
+ * T must run again at 180ms, not at its wakeup. Its job ran, and counts as
+ * a job of the new parameters with the same deadline. That job was
+ * released at 100 - 20 = 80ms, so T's next period starts at
+ * 80 + 100 = 180ms. A new period at the wakeup would start only 30ms after
+ * the release of the job that ran. That is less than a period of the new
+ * parameters. The case fails if T runs before 170ms or at 200ms or later.
+ */
+static int wake_after_deadline_shrunk(void)
+{
+	void *t_ret = NULL;
+	int err, ret = KSFT_FAIL;
+	uint64_t at;
+	pthread_t t;
+
+	if (sem_init(&shrink_ready, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	shrink_back_ms = -1;
+	if (pthread_create(&t, NULL, shrink_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		goto out;
+	}
+	if (sem_wait_for(&shrink_ready, 5000) || !shrink_tid) {
+		join(t);
+		goto out;
+	}
+	at = shrink_t0 + 105 * NSEC_PER_MSEC;
+	while (now_ns() < at)
+		sleep_ns(NSEC_PER_MSEC);
+	if (proc_state_of(shrink_tid) != 'S') {
+		ksft_print_msg("T is not asleep at 105ms\n");
+		join(t);
+		goto out;
+	}
+	err = set_constrained(shrink_tid, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC,
+			      PERIOD);
+	if (err) {
+		ksft_print_msg("T could not change asleep: %s\n", strerror(-err));
+		join(t);
+		goto out;
+	}
+	pthread_join(t, &t_ret);
+	if (t_ret || shrink_back_ms < 0)
+		goto out;	/* T said why */
+	if (shrink_back_ms < 170 || shrink_back_ms >= 200) {
+		ksft_print_msg("T ran again at %lld ms, not at 180\n",
+			       (long long)shrink_back_ms);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&shrink_ready);
+	return ret;
+}
+
+static sem_t widen_ready;
+static _Atomic pid_t widen_tid;
+static _Atomic unsigned long long widen_t0;
+static _Atomic long long widen_used_us;
+
+/*
+ * Run as T of deadline_widened_asleep(). Its comment has the steps.
+ * Store in widen_used_us the CPU time that T gets from 30ms to 95ms.
+ * Return NULL, or 1 on an error.
+ */
+static void *widen_t(void *arg)
+{
+	struct timespec ts;
+	uint64_t t0, end, cpu0;
+	int err;
+
+	widen_tid = gettid_();
+	err = set_constrained(0, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, PERIOD);
+	t0 = now_ns();
+	widen_t0 = t0;
+	/* A tid of 0 tells the main thread that T was refused. */
+	if (err)
+		widen_tid = 0;
+	sem_post(&widen_ready);
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	spin_ns(8 * NSEC_PER_MSEC);
+	end = t0 + 30 * NSEC_PER_MSEC;
+	ts.tv_sec = end / NSEC_PER_SEC;
+	ts.tv_nsec = end % NSEC_PER_SEC;
+	while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL) == EINTR)
+		;
+	cpu0 = thread_time_ns();
+	while (now_ns() < t0 + 95 * NSEC_PER_MSEC)
+		;
+	widen_used_us = (thread_time_ns() - cpu0) / NSEC_PER_USEC;
+	if (set_other(0))
+		ksft_print_msg("T cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Widen the relative deadline of a task asleep in its period:
+ * 1. T becomes a deadline task of 10ms in 20ms, every 100ms, at 0ms. It
+ *    spins 8ms and sleeps until 30ms.
+ * 2. At 25ms, the main thread changes T to 10ms every 100ms. T's deadline
+ *    is now 100ms. T sleeps, so it keeps no runtime. It waits for its next
+ *    period, at 100ms.
+ * 3. T wakes up at 30ms and spins until 95ms.
+ *
+ * T must get no CPU time before 95ms. If its deadline stayed at 20ms, it
+ * would have passed at the wakeup. T would then get a new period of 10ms.
+ * The case fails if T gets 5ms of CPU time or more.
+ */
+static int deadline_widened_asleep(void)
+{
+	void *t_ret = NULL;
+	int err, ret = KSFT_FAIL;
+	uint64_t at;
+	pthread_t t;
+
+	if (sem_init(&widen_ready, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	widen_used_us = -1;
+	if (pthread_create(&t, NULL, widen_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		goto out;
+	}
+	if (sem_wait_for(&widen_ready, 5000) || !widen_tid) {
+		join(t);
+		goto out;
+	}
+	at = widen_t0 + 25 * NSEC_PER_MSEC;
+	while (now_ns() < at)
+		sleep_ns(NSEC_PER_MSEC);
+	if (proc_state_of(widen_tid) != 'S') {
+		ksft_print_msg("T is not asleep at 25ms\n");
+		join(t);
+		goto out;
+	}
+	err = set_deadline(widen_tid, 10 * NSEC_PER_MSEC, PERIOD);
+	if (err) {
+		ksft_print_msg("T could not change asleep: %s\n", strerror(-err));
+		join(t);
+		goto out;
+	}
+	pthread_join(t, &t_ret);
+	if (t_ret || widen_used_us < 0)
+		goto out;	/* T said why */
+	if (widen_used_us >= 5000) {
+		ksft_print_msg("T got %lld us before its deadline, with no runtime left\n",
+			       (long long)widen_used_us);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&widen_ready);
+	return ret;
+}
+
+/*
+ * The kernel prints this when a refill finds a deadline long passed. It
+ * prints it once per boot, so a case can see it only if no earlier test
+ * caused it.
+ */
+#define DL_LAG_MSG	"sched: DL replenish lagged too much"
+
+/*
+ * Return 1 if the kernel log holds @s, 0 if it does not, or -1 if it
+ * cannot be read.
+ */
+static int klog_has(const char *s)
+{
+	int len = klogctl(10, NULL, 0);		/* SYSLOG_ACTION_SIZE_BUFFER */
+	char *buf;
+	int n, ret;
+
+	if (len <= 0)
+		return -1;
+	buf = malloc(len + 1);
+	if (!buf)
+		return -1;
+	n = klogctl(3, buf, len);		/* SYSLOG_ACTION_READ_ALL */
+	ret = -1;
+	if (n >= 0) {
+		buf[n] = '\0';
+		ret = !!strstr(buf, s);
+	}
+	free(buf);
+	return ret;
+}
+
+static sem_t shorten_ready;
+static _Atomic pid_t shorten_tid;
+static _Atomic unsigned long long shorten_t0;
+static _Atomic long long shorten_back_ms;
+
+/*
+ * Run as T of period_shrunk_throttled(). Its comment has the steps. Store
+ * in shorten_back_ms the time at which T runs after its yield. Return
+ * NULL, or 1 on an error.
+ */
+static void *shorten_t(void *arg)
+{
+	uint64_t t0;
+	int err;
+
+	shorten_tid = gettid_();
+	err = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+	t0 = now_ns();
+	shorten_t0 = t0;
+	/* A tid of 0 tells the main thread that T was refused. */
+	if (err)
+		shorten_tid = 0;
+	sem_post(&shorten_ready);
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	spin_ns(8 * NSEC_PER_MSEC);
+	sched_yield();
+	shorten_back_ms = (now_ns() - t0) / NSEC_PER_MSEC;
+	if (set_other(0))
+		ksft_print_msg("T cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Shorten the period of a task throttled until its next period:
+ * 1. T becomes a deadline task of 10ms every 100ms, at 0ms. It runs 8ms
+ *    and yields. Its replenishment timer is armed at 100ms.
+ * 2. At @at_ms, the main thread changes T to 10ms every @period_ms.
+ *
+ * T must run again at @back_ms. T ran ahead of its share: its 0-lag time
+ * is at 80ms. The change keeps that debt, and repays it at the new
+ * bandwidth. T's next period starts once the debt is repaid, and the
+ * timer must be armed again there. The case fails if T runs again more
+ * than 5ms before @back_ms, or 30ms or more after it.
+ *
+ * A timer left at 100ms would refill T late. If T's deadline is then more
+ * than a new period behind, the refill prints
+ * "sched: DL replenish lagged too much". The case fails if that message is
+ * logged. It skips if the message was logged before: the kernel prints it
+ * once.
+ */
+static int shorten_case(int at_ms, int period_ms, int back_ms)
+{
+	void *t_ret = NULL;
+	int err, had, ret = KSFT_FAIL;
+	uint64_t at;
+	pthread_t t;
+
+	had = klog_has(DL_LAG_MSG);
+	if (had) {
+		ksft_print_msg(had < 0 ? "the kernel log cannot be read\n" :
+			       "the lag message was logged before this case\n");
+		return KSFT_SKIP;
+	}
+	if (sem_init(&shorten_ready, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	shorten_back_ms = -1;
+	if (pthread_create(&t, NULL, shorten_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		goto out;
+	}
+	if (sem_wait_for(&shorten_ready, 5000) || !shorten_tid) {
+		join(t);
+		goto out;
+	}
+	at = shorten_t0 + at_ms * NSEC_PER_MSEC;
+	while (now_ns() < at)
+		sleep_ns(NSEC_PER_MSEC);
+	err = set_deadline(shorten_tid, 10 * NSEC_PER_MSEC, period_ms * NSEC_PER_MSEC);
+	if (err) {
+		ksft_print_msg("T could not change throttled: %s\n", strerror(-err));
+		join(t);
+		goto out;
+	}
+	pthread_join(t, &t_ret);
+	if (t_ret || shorten_back_ms < 0)
+		goto out;	/* T said why */
+	if (shorten_back_ms < back_ms - 5 || shorten_back_ms >= back_ms + 30) {
+		ksft_print_msg("T ran again at %lld ms, not at its next period at %d\n",
+			       (long long)shorten_back_ms, back_ms);
+		goto out;
+	}
+	if (klog_has(DL_LAG_MSG) == 1) {
+		ksft_print_msg("the refill logged \"%s\"\n", DL_LAG_MSG);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&shorten_ready);
+	return ret;
+}
+
+/*
+ * Shorten the period of a throttled task: shorten_case() with a change at
+ * 30ms to a period of 50ms. T then owes 5ms, repaid at 20% in 25ms. T
+ * must run again at 55ms.
+ */
+static int period_shrunk_throttled(void)
+{
+	return shorten_case(30, 50, 55);
+}
+
+/*
+ * Shorten the period of a throttled task, later in its period:
+ * shorten_case() with a change at 60ms to a period of 20ms. T then owes
+ * 2ms, repaid at 50% in 4ms. T must run again at 64ms.
+ */
+static int period_shrunk_throttled_started(void)
+{
+	return shorten_case(60, 20, 64);
+}
+
+/* The kinds of period_rule_case() */
+enum { PR_SHRUNK, PR_GROWN, PR_UNTOUCHED, PR_RAISED };
+
+static sem_t pr_h_ready, pr_h_go;
+static atomic_int pr_h_err;
+static int pr_kind;
+static _Atomic long long pr_pre_cpu_ms, pr_mark_ms, pr_done_ms;
+
+/*
+ * Run as H of period_rule_case(). Become a deadline task with a deadline
+ * earlier than T's, and wait for pr_h_go. Then keep the CPU: 5ms with
+ * PR_UNTOUCHED, 60ms with PR_RAISED. Return NULL, or 1 on an error.
+ */
+static void *pr_h(void *arg)
+{
+	int err;
+
+	if (pr_kind == PR_UNTOUCHED)
+		err = set_constrained(0, 6 * NSEC_PER_MSEC, 10 * NSEC_PER_MSEC, PERIOD);
+	else
+		err = set_constrained(0, 62 * NSEC_PER_MSEC, 65 * NSEC_PER_MSEC, PERIOD);
+	pr_h_err = err;
+	sem_post(&pr_h_ready);
+	if (err) {
+		ksft_print_msg("H refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	sem_wait_sig(&pr_h_go);
+	spin_ns((pr_kind == PR_UNTOUCHED ? 5 : 60) * NSEC_PER_MSEC);
+	if (set_other(0))
+		ksft_print_msg("H cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Run as T of period_rule_case(). The comments of the cases have the
+ * steps. Store the times of T's marks in pr_mark_ms and pr_done_ms, and
+ * the CPU time T used before its change in pr_pre_cpu_ms. Return NULL, or
+ * 1 on an error.
+ */
+static void *pr_t(void *arg)
+{
+	uint64_t ms = NSEC_PER_MSEC, t0, c0;
+	int err;
+
+	if (pr_kind == PR_RAISED)
+		err = set_deadline(0, 10 * ms, PERIOD);
+	else
+		err = set_constrained(0, 10 * ms, 20 * ms,
+				      pr_kind == PR_SHRUNK ? PERIOD : PERIOD / 2);
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		sem_post(&pr_h_go);
+		return (void *)1;
+	}
+	t0 = now_ns();
+	c0 = thread_time_ns();
+	switch (pr_kind) {
+	case PR_SHRUNK:
+	case PR_GROWN:
+		spin_ns(3 * ms);
+		break;
+	case PR_UNTOUCHED:
+		/* H preempts T here, for 5ms. */
+		sem_post(&pr_h_go);
+		while (now_ns() - t0 < 4 * ms)
+			;
+		break;
+	case PR_RAISED:
+		spin_ns(2 * ms);
+		/* H preempts T here, for 60ms. */
+		sem_post(&pr_h_go);
+		while (now_ns() - t0 < 55 * ms)
+			;
+		break;
+	}
+	pr_pre_cpu_ms = (thread_time_ns() - c0) / ms;
+	if (pr_kind == PR_RAISED)
+		err = set_deadline(0, 15 * ms, PERIOD);
+	else
+		err = set_constrained(0, 10 * ms, 20 * ms,
+				      pr_kind == PR_SHRUNK ? PERIOD / 2 : PERIOD);
+	if (err) {
+		ksft_print_msg("T could not change: %s\n", strerror(-err));
+		set_other(0);
+		return (void *)1;
+	}
+	switch (pr_kind) {
+	case PR_SHRUNK:
+		spin_ns(9 * ms);
+		break;
+	case PR_GROWN:
+		spin_ns(4 * ms);
+		pr_mark_ms = (now_ns() - t0) / ms;
+		spin_ns(5 * ms);
+		break;
+	case PR_UNTOUCHED:
+		spin_ns(9 * ms);
+		break;
+	case PR_RAISED:
+		spin_ns(12 * ms);
+		break;
+	}
+	pr_done_ms = (now_ns() - t0) / ms;
+	if (set_other(0))
+		ksft_print_msg("T cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Run a case where T changes its own parameters while it runs. P has one
+ * CPU.
+ *
+ * With PR_UNTOUCHED and PR_RAISED, T reaches its change with more runtime
+ * left than its density allows in the time left before its deadline. A
+ * wakeup at that time would cut that runtime with PR_UNTOUCHED: the change
+ * must cut it too. A wakeup would start a new period with PR_RAISED: the
+ * change must not.
+ *
+ * To get there, a deadline task H first keeps T off the CPU: H has the
+ * earlier deadline. H sleeps more than its period before T wakes it: its
+ * wakeup then starts a new period.
+ */
+static int period_rule_case(int kind)
+{
+	int with_h = kind == PR_UNTOUCHED || kind == PR_RAISED;
+	void *h_ret = NULL, *t_ret = NULL;
+	int ret = KSFT_FAIL;
+	pthread_t h, t;
+
+	if (sem_init(&pr_h_ready, 0, 0) || sem_init(&pr_h_go, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	pr_kind = kind;
+	pr_pre_cpu_ms = -1;
+	pr_mark_ms = -1;
+	pr_done_ms = -1;
+	if (with_h) {
+		if (pthread_create(&h, NULL, pr_h, NULL)) {
+			ksft_print_msg("the H thread could not start\n");
+			goto out;
+		}
+		if (sem_wait_for(&pr_h_ready, 5000) || pr_h_err) {
+			sem_post(&pr_h_go);
+			join(h);
+			goto out;	/* H said why */
+		}
+		sleep_ns(PERIOD + 10 * NSEC_PER_MSEC);
+	}
+	if (pthread_create(&t, NULL, pr_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		t_ret = (void *)1;
+	} else {
+		pthread_join(t, &t_ret);
+	}
+	if (with_h) {
+		sem_post(&pr_h_go);	/* if T never woke H */
+		pthread_join(h, &h_ret);
+	}
+	if (t_ret || h_ret || pr_done_ms < 0)
+		goto out;	/* the thread said why */
+	switch (kind) {
+	case PR_SHRUNK:
+		if (pr_done_ms < 45 || pr_done_ms >= 80) {
+			ksft_print_msg("T ended at %lld ms: its next period is at about 51.5\n",
+				       (long long)pr_done_ms);
+			goto out;
+		}
+		break;
+	case PR_GROWN:
+		if (pr_mark_ms >= 30) {
+			ksft_print_msg("T used 7ms of its runtime by %lld ms\n",
+				       (long long)pr_mark_ms);
+			goto out;
+		}
+		if (pr_done_ms < 95 || pr_done_ms >= 130) {
+			ksft_print_msg("T ended at %lld ms: its next period is at 100\n",
+				       (long long)pr_done_ms);
+			goto out;
+		}
+		break;
+	case PR_UNTOUCHED:
+		if (pr_pre_cpu_ms > 2) {
+			ksft_print_msg("T used %lld ms before its change: H did not delay it\n",
+				       (long long)pr_pre_cpu_ms);
+			goto out;
+		}
+		if (pr_done_ms < 95 || pr_done_ms >= 130) {
+			ksft_print_msg("T ended at %lld ms: its next period is at 100\n",
+				       (long long)pr_done_ms);
+			goto out;
+		}
+		break;
+	case PR_RAISED:
+		if (pr_pre_cpu_ms > 6) {
+			ksft_print_msg("T used %lld ms before its change: H did not delay it\n",
+				       (long long)pr_pre_cpu_ms);
+			goto out;
+		}
+		if (pr_done_ms < 110 || pr_done_ms >= 140) {
+			ksft_print_msg("T ended at %lld ms: its next period is at about 115\n",
+				       (long long)pr_done_ms);
+			goto out;
+		}
+		break;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&pr_h_ready);
+	sem_destroy(&pr_h_go);
+	return ret;
+}
+
+/*
+ * Shorten the period of a running task:
+ * 1. T becomes a deadline task of 10ms in 20ms, every 100ms, at 0ms. It
+ *    spins 3ms.
+ * 2. T changes its period to 50ms, and spins 9ms more. It runs out of
+ *    runtime at about 10ms.
+ *
+ * T keeps its job and its 7ms of runtime left. At 3ms, T has used 2.7ms
+ * more than its share of 10%. The new bandwidth is 20%. At that rate, the
+ * debt and the 7ms take 48.5ms. So T's next period starts at about
+ * 51.5ms, and T ends its spin at about 53.5ms. The case fails if T ends
+ * before 45ms, or at 80ms or later.
+ */
+static int period_shrunk_running(void)
+{
+	return period_rule_case(PR_SHRUNK);
+}
+
+/*
+ * Lengthen the period of a running task:
+ * 1. T becomes a deadline task of 10ms in 20ms, every 50ms, at 0ms. It
+ *    spins 3ms.
+ * 2. T changes its period to 100ms, and spins 4ms more. It then spins
+ *    5ms more, and runs out of runtime at about 10ms.
+ *
+ * The job in progress keeps its deadline, at 20ms. So T must reach 7ms of
+ * CPU time without a wait. T's next period starts at 100ms, and T ends at
+ * about 102ms. The case fails if T reaches 7ms of CPU time at 30ms or
+ * later. It also fails if T ends before 95ms, or at 130ms or later.
+ */
+static int period_grown_running(void)
+{
+	return period_rule_case(PR_GROWN);
+}
+
+/*
+ * Lengthen the period of a task that has not run yet in its period:
+ * 1. H, a deadline task of 6ms in 10ms, every 100ms, sleeps.
+ * 2. T becomes a deadline task of 10ms in 20ms, every 50ms, at 0ms, and
+ *    wakes H. H has the earlier deadline. It runs for 5ms.
+ * 3. T runs from 5ms, with its 10ms of runtime and 15ms to its deadline.
+ *    It changes its period to 100ms, and spins 9ms.
+ *
+ * T keeps its job. Its density, 10ms in 20ms, allows 7.5ms in the 15ms
+ * left before its deadline. So its runtime is cut to 7.5ms. Its next
+ * period is its release plus the new period, at 100ms. T runs 7.5ms,
+ * waits, and ends at about 101ms. The case fails if T ends before 95ms,
+ * or at 130ms or later.
+ */
+static int period_grown_untouched(void)
+{
+	return period_rule_case(PR_UNTOUCHED);
+}
+
+/*
+ * Raise the runtime of a task late in its period:
+ * 1. H, a deadline task of 62ms in 65ms, every 100ms, sleeps.
+ * 2. T becomes a deadline task of 10ms every 100ms, at 0ms. It spins 2ms,
+ *    and wakes H. H has the earlier deadline. It runs for 60ms.
+ * 3. T runs from about 62ms, with 8ms left. It raises its runtime to
+ *    15ms, and spins 12ms.
+ *
+ * T used 2ms by 62ms, less than its share: it has no debt. It keeps its
+ * job and its 8ms. At the new 15% of the CPU, those 8ms take 53ms. So its
+ * next period starts at about 115ms. T runs its 8ms, waits, and ends at
+ * about 119ms. The case fails if T ends before 110ms, or at 140ms or later.
+ */
+static int runtime_raised_waited(void)
+{
+	return period_rule_case(PR_RAISED);
+}
+
+static atomic_int flip_stop;
+static _Atomic pid_t flip_tid;
+static _Atomic long long flip_cpu_ms;
+static sem_t flip_ready;
+
+/*
+ * Run as T of params_flip_no_gain(). Become a deadline task of 10ms
+ * every 100ms, and spin until flip_stop. Store the CPU time used in
+ * flip_cpu_ms. Return NULL, or 1 on an error.
+ */
+static void *flip_t(void *arg)
+{
+	uint64_t c0;
+	int err;
+
+	flip_tid = gettid_();
+	err = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+	/* A tid of 0 tells the main thread that T was refused. */
+	if (err)
+		flip_tid = 0;
+	sem_post(&flip_ready);
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	c0 = thread_time_ns();
+	while (!flip_stop)
+		;
+	flip_cpu_ms = (thread_time_ns() - c0) / NSEC_PER_MSEC;
+	if (set_other(0))
+		ksft_print_msg("T cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Flip the parameters of a task that never sleeps:
+ * 1. T becomes a deadline task of 10ms every 100ms, and spins.
+ * 2. For 500ms, the main thread changes T every 3ms. It alternates
+ *    between 2ms every 20ms and 10ms every 100ms. Both are 10% of a CPU.
+ *    P has one CPU, so the main thread mostly runs while T is throttled.
+ *
+ * No change may give T runtime. T must get about 10% of the 500ms, plus
+ * its first 10ms. The case fails if T gets 90ms of CPU time or more, or
+ * if the kernel logs "sched: DL replenish lagged too much". It skips if
+ * that message was logged before: the kernel prints it once.
+ */
+static int params_flip_no_gain(void)
+{
+	void *t_ret = NULL;
+	int err = 0, had, i, ret = KSFT_FAIL;
+	uint64_t end;
+	pthread_t t;
+
+	had = klog_has(DL_LAG_MSG);
+	if (had) {
+		ksft_print_msg(had < 0 ? "the kernel log cannot be read\n" :
+			       "the lag message was logged before this case\n");
+		return KSFT_SKIP;
+	}
+	if (sem_init(&flip_ready, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	flip_stop = 0;
+	flip_cpu_ms = -1;
+	if (pthread_create(&t, NULL, flip_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		goto out;
+	}
+	if (sem_wait_for(&flip_ready, 5000) || !flip_tid) {
+		flip_stop = 1;
+		join(t);
+		goto out;
+	}
+	end = now_ns() + 500 * NSEC_PER_MSEC;
+	for (i = 0; !err && now_ns() < end; i++) {
+		sleep_ns(3 * NSEC_PER_MSEC);
+		if (i & 1)
+			err = set_deadline(flip_tid, 10 * NSEC_PER_MSEC, PERIOD);
+		else
+			err = set_deadline(flip_tid, 2 * NSEC_PER_MSEC, PERIOD / 5);
+	}
+	flip_stop = 1;
+	pthread_join(t, &t_ret);
+	if (err) {
+		ksft_print_msg("T could not change: %s\n", strerror(-err));
+		goto out;
+	}
+	if (t_ret || flip_cpu_ms < 0)
+		goto out;	/* T said why */
+	if (flip_cpu_ms >= 90) {
+		ksft_print_msg("T got %lld ms of CPU time in 500ms, with 10%% of a CPU\n",
+			       (long long)flip_cpu_ms);
+		goto out;
+	}
+	if (klog_has(DL_LAG_MSG) == 1) {
+		ksft_print_msg("a refill logged \"%s\"\n", DL_LAG_MSG);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&flip_ready);
+	return ret;
+}
+
+static sem_t vic_b_ready, vic_go;
+static atomic_int vic_stop, vic_b_err;
+static _Atomic unsigned long long vic_t0;
+static _Atomic long long vic_b_done_ms;
+
+/*
+ * Run as B of period_shrunk_no_burst(). Become a deadline task of 40ms
+ * every 100ms, and wait for vic_go. Then spin 39ms, and store in
+ * vic_b_done_ms the time at which the spin ends. Return NULL, or 1 on an
+ * error.
+ */
+static void *vic_b(void *arg)
+{
+	int err = set_deadline(0, 40 * NSEC_PER_MSEC, PERIOD);
+
+	vic_b_err = err;
+	sem_post(&vic_b_ready);
+	if (err) {
+		ksft_print_msg("B refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	sem_wait_sig(&vic_go);
+	if (!vic_stop) {
+		spin_ns(39 * NSEC_PER_MSEC);
+		vic_b_done_ms = (now_ns() - vic_t0) / NSEC_PER_MSEC;
+	}
+	if (set_other(0))
+		ksft_print_msg("B cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Run as A of period_shrunk_no_burst(). Its comment has the steps. Return
+ * NULL, or 1 on an error.
+ */
+static void *vic_a(void *arg)
+{
+	int err = set_deadline(0, 40 * NSEC_PER_MSEC, PERIOD);
+
+	if (err) {
+		ksft_print_msg("A refused as a deadline task: %s\n", strerror(-err));
+		vic_stop = 1;
+		sem_post(&vic_go);
+		return (void *)1;
+	}
+	vic_t0 = now_ns();
+	sem_post(&vic_go);
+	spin_ns(39 * NSEC_PER_MSEC + NSEC_PER_MSEC / 2);
+	err = set_deadline(0, 400 * NSEC_PER_USEC, NSEC_PER_MSEC);
+	if (err)
+		ksft_print_msg("A could not change: %s\n", strerror(-err));
+	while (!vic_stop)
+		;
+	if (set_other(0))
+		ksft_print_msg("A cannot leave SCHED_DEADLINE\n");
+	return err ? (void *)1 : NULL;
+}
+
+/*
+ * A task that used its runtime shortens its period, at the same
+ * bandwidth. P has one CPU:
+ * 1. B, a deadline task of 40ms every 100ms, sleeps for more than its
+ *    period.
+ * 2. A becomes a deadline task of 40ms every 100ms, at 0ms, and wakes B.
+ *    B's wakeup starts a period, with a deadline just after A's.
+ * 3. A spins 39.5ms. It then changes to 0.4ms every 1ms, and spins on.
+ * 4. B runs when A is throttled, and spins 39ms.
+ *
+ * A ran about 24ms ahead of its share. Repaid at its new bandwidth, that
+ * debt puts A's next period at about 99ms, and B ends at about 79ms. If
+ * the change gave A a new period at once, A would run 0.4ms of every 1ms
+ * from 40ms, with deadlines before B's. B would end at about 105ms, after
+ * its deadline. The case fails if B ends at 95ms or later.
+ */
+static int period_shrunk_no_burst(void)
+{
+	void *a_ret = NULL, *b_ret = NULL;
+	int ret = KSFT_FAIL;
+	pthread_t a, b;
+
+	if (sem_init(&vic_b_ready, 0, 0) || sem_init(&vic_go, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	vic_stop = 0;
+	vic_b_done_ms = -1;
+	if (pthread_create(&b, NULL, vic_b, NULL)) {
+		ksft_print_msg("the B thread could not start\n");
+		goto out;
+	}
+	if (sem_wait_for(&vic_b_ready, 5000) || vic_b_err) {
+		vic_stop = 1;
+		sem_post(&vic_go);
+		join(b);
+		goto out;	/* B said why */
+	}
+	sleep_ns(PERIOD + 10 * NSEC_PER_MSEC);
+	if (pthread_create(&a, NULL, vic_a, NULL)) {
+		ksft_print_msg("the A thread could not start\n");
+		vic_stop = 1;
+		sem_post(&vic_go);
+		join(b);
+		goto out;
+	}
+	pthread_join(b, &b_ret);
+	vic_stop = 1;
+	pthread_join(a, &a_ret);
+	if (a_ret || b_ret || vic_b_done_ms < 0)
+		goto out;	/* the thread said why */
+	if (vic_b_done_ms >= 95) {
+		ksft_print_msg("B ended at %lld ms: A ran in new periods before 99ms\n",
+			       (long long)vic_b_done_ms);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&vic_b_ready);
+	sem_destroy(&vic_go);
+	return ret;
+}
+
+static sem_t cmix_b_ready, cmix_go;
+static atomic_int cmix_stop, cmix_b_err;
+static _Atomic unsigned long long cmix_t0;
+static _Atomic long long cmix_b_done_ms;
+
+/*
+ * Run as B of constrained_after_job(). Become a deadline task of 150ms
+ * every 200ms, and wait for cmix_go. Then spin 148ms, and store in
+ * cmix_b_done_ms the time at which the spin ends. Return NULL, or 1 on an
+ * error.
+ */
+static void *cmix_b(void *arg)
+{
+	int err = set_deadline(0, 150 * NSEC_PER_MSEC, 200 * NSEC_PER_MSEC);
+
+	cmix_b_err = err;
+	sem_post(&cmix_b_ready);
+	if (err) {
+		ksft_print_msg("B refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	sem_wait_sig(&cmix_go);
+	if (!cmix_stop) {
+		spin_ns(148 * NSEC_PER_MSEC);
+		cmix_b_done_ms = (now_ns() - cmix_t0) / NSEC_PER_MSEC;
+	}
+	if (set_other(0))
+		ksft_print_msg("B cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Run as A of constrained_after_job(). Its comment has the steps. Return
+ * NULL, or 1 on an error.
+ */
+static void *cmix_a(void *arg)
+{
+	int err = set_deadline(0, 15 * NSEC_PER_MSEC, PERIOD);
+
+	if (err) {
+		ksft_print_msg("A refused as a deadline task: %s\n", strerror(-err));
+		cmix_stop = 1;
+		sem_post(&cmix_go);
+		return (void *)1;
+	}
+	cmix_t0 = now_ns();
+	sem_post(&cmix_go);
+	spin_ns(14 * NSEC_PER_MSEC + NSEC_PER_MSEC / 2);
+	err = set_constrained(0, 18 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC,
+			      120 * NSEC_PER_MSEC);
+	if (err)
+		ksft_print_msg("A could not change: %s\n", strerror(-err));
+	while (!cmix_stop)
+		;
+	if (set_other(0))
+		ksft_print_msg("A cannot leave SCHED_DEADLINE\n");
+	return err ? (void *)1 : NULL;
+}
+
+/*
+ * A task that used most of its runtime moves to a constrained deadline,
+ * at the same bandwidth. P has one CPU:
+ * 1. B makes itself a deadline task of 150ms every 200ms. It sleeps for
+ *    more than its period.
+ * 2. A makes itself a deadline task of 15ms every 100ms, at 0ms, and
+ *    wakes B. A's deadline is 100ms. B's wakeup starts a period, with a
+ *    deadline at 200ms.
+ * 3. A spins 14.5ms. It then changes itself to 18ms in 20ms, every
+ *    120ms, and spins on.
+ * 4. A is throttled at 15ms, when its runtime runs out. B then runs, and
+ *    spins 148ms.
+ *
+ * A's job of the old parameters counts as a whole job of the new ones.
+ * It keeps its deadline of 100ms, so it counts as released at
+ * 100 - 20 = 80ms. A's next job then starts at 80 + 120 = 200ms, and B
+ * ends at about 163ms. If A's next job started at 120ms, its deadline at
+ * 140ms would come before B's. A would preempt B for 18ms, and B would
+ * end at about 181ms. The case fails if B ends at 172ms or later.
+ */
+static int constrained_after_job(void)
+{
+	void *a_ret = NULL, *b_ret = NULL;
+	int ret = KSFT_FAIL;
+	pthread_t a, b;
+
+	if (sem_init(&cmix_b_ready, 0, 0) || sem_init(&cmix_go, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	cmix_stop = 0;
+	cmix_b_done_ms = -1;
+	if (pthread_create(&b, NULL, cmix_b, NULL)) {
+		ksft_print_msg("the B thread could not start\n");
+		goto out;
+	}
+	if (sem_wait_for(&cmix_b_ready, 5000) || cmix_b_err) {
+		cmix_stop = 1;
+		sem_post(&cmix_go);
+		join(b);
+		/*
+		 * A and B take 90% of P's CPU. The default limits leave
+		 * just that: 95% for deadline tasks, less 5% for the fair
+		 * server. On EBUSY, the case still fails and does not
+		 * skip: a leak of bandwidth by an earlier case also causes
+		 * EBUSY.
+		 */
+		goto out;	/* B said why */
+	}
+	sleep_ns(210 * NSEC_PER_MSEC);
+	if (pthread_create(&a, NULL, cmix_a, NULL)) {
+		ksft_print_msg("the A thread could not start\n");
+		cmix_stop = 1;
+		sem_post(&cmix_go);
+		join(b);
+		goto out;
+	}
+	pthread_join(b, &b_ret);
+	cmix_stop = 1;
+	pthread_join(a, &a_ret);
+	if (a_ret || b_ret || cmix_b_done_ms < 0)
+		goto out;	/* the thread said why */
+	if (cmix_b_done_ms >= 172) {
+		ksft_print_msg("B ended at %lld ms: A's next job came before 200ms\n",
+			       (long long)cmix_b_done_ms);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&cmix_b_ready);
+	sem_destroy(&cmix_go);
+	return ret;
+}
+
+static _Atomic long long grow_back_ms;
+
+/*
+ * Run as T of deadline_grows_running(). Its comment has the steps. Store
+ * in grow_back_ms how late T runs after its sleep. Return NULL, or 1 on
+ * an error.
+ */
+static void *grow_t(void *arg)
+{
+	struct timespec ts;
+	uint64_t end;
+	int err;
+
+	err = set_constrained(0, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, PERIOD);
+	if (!err) {
+		sched_yield();
+		err = set_constrained(0, 10 * NSEC_PER_MSEC, 50 * NSEC_PER_MSEC,
+				      PERIOD);
+	}
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		set_other(0);
+		return (void *)1;
+	}
+	sched_yield();
+	end = now_ns() + 30 * NSEC_PER_MSEC;
+	ts.tv_sec = end / NSEC_PER_SEC;
+	ts.tv_nsec = end % NSEC_PER_SEC;
+	while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL) == EINTR)
+		;
+	grow_back_ms = (now_ns() - end) / NSEC_PER_MSEC;
+	if (set_other(0))
+		ksft_print_msg("T cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Lengthen the relative deadline of a task that its replenishment timer
+ * refills:
+ * 1. T becomes a deadline task of 10ms in 20ms, every 100ms, and yields.
+ *    The timer refills it at the start of its next period.
+ * 2. T changes itself to 10ms in 50ms, every 100ms, and yields again.
+ * 3. The timer refills T at the start of its next period. T then sleeps
+ *    30ms. It wakes up before its new deadline, 50ms into the period.
+ *
+ * T must run at once. With the old relative deadline, its deadline would
+ * be 20ms into the period, and the wakeup would throttle T until the next
+ * period. The case fails if T runs 20ms or more after its wakeup.
+ */
+static int deadline_grows_running(void)
+{
+	void *t_ret = NULL;
+	pthread_t t;
+
+	grow_back_ms = -1;
+	if (pthread_create(&t, NULL, grow_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		return KSFT_FAIL;
+	}
+	pthread_join(t, &t_ret);
+	if (t_ret || grow_back_ms < 0)
+		return KSFT_FAIL;	/* T said why */
+	if (grow_back_ms >= 20) {
+		ksft_print_msg("T ran %lld ms after its wakeup\n",
+			       (long long)grow_back_ms);
+		return KSFT_FAIL;
+	}
+	return KSFT_PASS;
+}
+
+static sem_t gap_h_ready, gap_h_go, gap_h_end;
+static atomic_int gap_h_err;
+static _Atomic long long gap_used_ms, gap_back_ms;
+
+/*
+ * Run as H of constrained_gap_change_running(). Become a deadline task of
+ * 40ms in 45ms, every 100ms, and wait for gap_h_go. Then spin for 35ms of
+ * CPU time, and wait for gap_h_end. Return NULL, or 1 on an error.
+ */
+static void *gap_h(void *arg)
+{
+	int err = set_constrained(0, 40 * NSEC_PER_MSEC, 45 * NSEC_PER_MSEC, PERIOD);
+
+	gap_h_err = err;
+	sem_post(&gap_h_ready);
+	if (err) {
+		ksft_print_msg("H refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	sem_wait_sig(&gap_h_go);
+	spin_ns(35 * NSEC_PER_MSEC);
+	sem_wait_sig(&gap_h_end);
+	if (set_other(0))
+		ksft_print_msg("H cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Run as T of constrained_gap_change_running(). Its comment has the
+ * steps. Store in gap_used_ms the CPU time T used until 55ms, and in
+ * gap_back_ms the time at which T runs again after its change. Return
+ * NULL, or 1 on an error.
+ */
+static void *gap_t(void *arg)
+{
+	uint64_t t0, c0;
+	int err;
+
+	err = set_constrained(0, 40 * NSEC_PER_MSEC, 50 * NSEC_PER_MSEC, PERIOD);
+	if (err) {
+		ksft_print_msg("T refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	t0 = now_ns();
+	c0 = thread_time_ns();
+	sem_post(&gap_h_go);
+	while (now_ns() - t0 < 55 * NSEC_PER_MSEC)
+		;
+	gap_used_ms = (thread_time_ns() - c0) / NSEC_PER_MSEC;
+	err = set_constrained(0, 39 * NSEC_PER_MSEC, 50 * NSEC_PER_MSEC, PERIOD);
+	gap_back_ms = (now_ns() - t0) / NSEC_PER_MSEC;
+	if (err)
+		ksft_print_msg("T could not change: %s\n", strerror(-err));
+	if (set_other(0))
+		ksft_print_msg("T cannot leave SCHED_DEADLINE\n");
+	return err ? (void *)1 : NULL;
+}
+
+/*
+ * Change the parameters of a running task past its deadline, before its
+ * next period. P has one CPU:
+ * 1. H, a deadline task of 40ms in 45ms, every 100ms, waits more than a
+ *    period. Its wakeup then starts a new period, with all its runtime.
+ * 2. T becomes a deadline task of 40ms in 50ms, every 100ms, and wakes H.
+ *    H has the earlier deadline. It runs for 35ms.
+ * 3. T runs from 35ms. At 50ms it is past its deadline, with runtime
+ *    left.
+ * 4. At 55ms, T changes its runtime to 39ms. The change throttles it
+ *    until its next period, at 100ms.
+ *
+ * T must then leave the CPU until 100ms. Its CPU time cannot show that.
+ * The kernel charges CPU time to a deadline task only while the task is on
+ * its dl_rq. A throttled task is not, so a throttled T that kept the CPU
+ * would show no CPU time. So T reads the clock when sched_setattr()
+ * returns. A throttled T returns only once it runs again. The case fails
+ * if it returns before 90ms.
+ */
+static int constrained_gap_change_running(void)
+{
+	void *h_ret = NULL, *t_ret = NULL;
+	int ret = KSFT_FAIL;
+	pthread_t h, t;
+
+	if (sem_init(&gap_h_ready, 0, 0) || sem_init(&gap_h_go, 0, 0) ||
+	    sem_init(&gap_h_end, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		return KSFT_FAIL;
+	}
+	gap_used_ms = -1;
+	gap_back_ms = -1;
+	if (pthread_create(&h, NULL, gap_h, NULL)) {
+		ksft_print_msg("the H thread could not start\n");
+		goto out;
+	}
+	if (sem_wait_for(&gap_h_ready, 5000) || gap_h_err) {
+		sem_post(&gap_h_go);
+		sem_post(&gap_h_end);
+		join(h);
+		goto out;	/* H said why */
+	}
+	sleep_ns(PERIOD + 10 * NSEC_PER_MSEC);
+	if (pthread_create(&t, NULL, gap_t, NULL)) {
+		ksft_print_msg("the T thread could not start\n");
+		sem_post(&gap_h_go);
+		sem_post(&gap_h_end);
+		join(h);
+		goto out;
+	}
+	pthread_join(t, &t_ret);
+	sem_post(&gap_h_go);	/* if T never woke H */
+	sem_post(&gap_h_end);
+	pthread_join(h, &h_ret);
+	if (t_ret || h_ret || gap_back_ms < 0)
+		goto out;	/* the thread said why */
+	if (gap_used_ms > 30) {
+		ksft_print_msg("T used %lld ms of its first 55: H did not delay it\n",
+			       (long long)gap_used_ms);
+		goto out;
+	}
+	if (gap_back_ms < 90) {
+		ksft_print_msg("T ran again at %lld ms, throttled until 100\n",
+			       (long long)gap_back_ms);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&gap_h_ready);
+	sem_destroy(&gap_h_go);
+	sem_destroy(&gap_h_end);
+	return ret;
 }
 
 /*
@@ -2690,7 +3924,7 @@ static pthread_mutex_t pi_lock2;
 static sem_t holder_go;
 static atomic_int holder_holds, chain_waits, donor_done, x_waits, l2_takes;
 static atomic_int chain_rank, x_rank;
-static _Atomic pid_t x_tid;
+static _Atomic pid_t x_tid, fair_tid;
 
 /* The holder thread: take pi_lock2, and hold it until holder_go. */
 static void *l2_holder(void *arg)
@@ -2848,6 +4082,7 @@ static int pi_init_lock2(void)
 	x_rank = -1;
 	donor_tid = 0;
 	x_tid = 0;
+	fair_tid = 0;
 	return 0;
 }
 
@@ -2946,6 +4181,141 @@ static int deboost_blocked_keeps_order(void)
 	return ret;
 }
 
+static int dl_waiter_spin_ms;
+
+/*
+ * Run as W of setattr_blocked_case(). Become a deadline task of 400ms
+ * every 1s, and spin dl_waiter_spin_ms of CPU time. Then take pi_lock2,
+ * and store in chain_rank how many threads took it first. Leave the class
+ * at the end. Return NULL, or 1 on an error.
+ */
+static void *dl_waiter(void *arg)
+{
+	int err;
+
+	fair_tid = gettid_();
+	err = set_deadline(0, 400 * NSEC_PER_MSEC, NSEC_PER_SEC);
+	if (err) {
+		ksft_print_msg("a waiter refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	spin_ns(dl_waiter_spin_ms * NSEC_PER_MSEC);
+	chain_waits = 1;
+	err = take_l2_ranked(&chain_rank);
+	if (set_other(0))
+		ksft_print_msg("a waiter cannot leave SCHED_DEADLINE\n");
+	return err ? (void *)1 : NULL;
+}
+
+static int setattr_blocked_case(int reenter);
+
+/*
+ * Check the order of the waiters of pi_lock2 when sched_setattr() changes
+ * the parameters of one of them while it waits. The holder has pi_lock2:
+ * 1. W, a deadline task of 400ms every 1s, waits on pi_lock2. Its
+ *    deadline is about 1s ahead.
+ * 2. The other waiter, a deadline task of 5ms every 50ms, waits on
+ *    pi_lock2. Its deadline is about 50ms ahead.
+ * 3. The main thread gives W 1ms every 10ms. W has not run, so it owes
+ *    nothing: it starts a new period at once. Its deadline is 10ms ahead.
+ * 4. The holder drops pi_lock2.
+ *
+ * W must take pi_lock2 first. W is blocked, so it is not queued at step 3.
+ * Its new period must still start then. Otherwise the waiter node of W
+ * keeps the deadline 1s ahead, and the other waiter takes pi_lock2 first.
+ */
+static int setattr_blocked_new_period(void)
+{
+	return setattr_blocked_case(0);
+}
+
+/*
+ * The same, when W leaves the class and comes back while it waits. W must
+ * now take pi_lock2 after the other waiter. W comes back with a debt, which
+ * puts its deadline about 200ms after step 3. A new period at once, as a
+ * wakeup would start, would let W take it first.
+ *
+ * W first spins 100ms: 60ms more than its share. Its 0-lag time is then
+ * 250ms after its start, about 150ms after the end of its spin. At step 3,
+ * the main thread switches W to SCHED_OTHER, then back to SCHED_DEADLINE
+ * with 3ms every 10ms. W comes back before its 0-lag time, so it keeps its
+ * debt, about 60ms. Paid at 30%, the debt and the 3ms of runtime that W
+ * keeps take about 200ms.
+ */
+static int setattr_blocked_reenter(void)
+{
+	return setattr_blocked_case(1);
+}
+
+/*
+ * Run setattr_blocked_new_period(), or setattr_blocked_reenter() if
+ * @reenter is set.
+ */
+static int setattr_blocked_case(int reenter)
+{
+	void *w_ret = NULL, *x_ret = NULL;
+	int ret = KSFT_FAIL, have_w = 0, have_x = 0, err;
+	pthread_t h, w, x;
+
+	if (pi_init())
+		return KSFT_SKIP;
+	if (pi_init_lock2()) {
+		pi_fini();
+		return KSFT_SKIP;
+	}
+	if (pthread_create(&h, NULL, l2_holder, NULL)) {
+		ksft_print_msg("the holder thread could not start\n");
+		goto out_fini;
+	}
+	if (wait_for(5000, holder_holds) || holder_holds != 1) {
+		ksft_print_msg("the holder never took pi_lock2\n");
+		goto out;
+	}
+	dl_waiter_spin_ms = reenter ? 100 : 0;
+	have_w = !pthread_create(&w, NULL, dl_waiter, NULL);
+	if (!have_w || wait_for(1000, chain_waits && proc_state_of(fair_tid) == 'S')) {
+		ksft_print_msg("the waiter W never waited on pi_lock2\n");
+		goto out;
+	}
+	have_x = !pthread_create(&x, NULL, early_waiter, NULL);
+	if (!have_x || wait_for(1000, x_waits && proc_state_of(x_tid) == 'S')) {
+		ksft_print_msg("the other waiter never waited on pi_lock2\n");
+		goto out;
+	}
+	err = reenter ? set_other(fair_tid) : 0;
+	if (err) {
+		ksft_print_msg("W cannot leave SCHED_DEADLINE: %s\n", strerror(-err));
+		goto out;
+	}
+	err = set_deadline(fair_tid, (reenter ? 3 : 1) * NSEC_PER_MSEC, 10 * NSEC_PER_MSEC);
+	if (err) {
+		ksft_print_msg("new parameters for W refused: %s\n", strerror(-err));
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_post(&holder_go);	/* pi_lock2 goes to its top waiter */
+	if (have_x && pthread_join(x, &x_ret))
+		ret = KSFT_FAIL;
+	if (have_w && pthread_join(w, &w_ret))
+		ret = KSFT_FAIL;
+	join(h);
+	if (w_ret || x_ret) {
+		ret = KSFT_FAIL;	/* the thread said why */
+	} else if (ret == KSFT_PASS && !reenter && chain_rank > x_rank) {
+		ksft_print_msg("W took pi_lock2 after the other waiter\n");
+		ret = KSFT_FAIL;
+	} else if (ret == KSFT_PASS && reenter && chain_rank < x_rank) {
+		ksft_print_msg("W took pi_lock2 before the other waiter\n");
+		ret = KSFT_FAIL;
+	}
+out_fini:
+	pthread_mutex_destroy(&pi_lock2);
+	sem_destroy(&holder_go);
+	pi_fini();
+	return ret;
+}
+
 /*
  * The threads of pi_chain_donor_leaves(): O, M, W, Z and Y. leave_tid[]
  * holds their tids. leave_y_ns is the CPU time Y gets in O's window, or
@@ -6690,6 +8060,165 @@ static int params_waking(void)
 	return ret;
 }
 
+/* Two tasks that pass a large runtime back and forth */
+
+#define SW_BIG		(70 * NSEC_PER_MSEC)
+#define SW_SMALL	NSEC_PER_MSEC
+#define SW_MARGIN	(10 * NSEC_PER_MSEC)	/* raise a task of 1ms below this */
+#define SW_SETTLE	(500 * NSEC_PER_MSEC)
+#define SW_WINDOW	(2 * NSEC_PER_SEC)
+#define SW_MAX_SHARE	85			/* fail at this % of P's CPU */
+
+/*
+ * sw_state[i] is 1 once task i is in P, and -1 if it could not enter.
+ * sw_state[2 + i] is the CPU time it used, in us.
+ */
+static atomic_int *sw_state;
+
+/*
+ * Fork task @i of params_swap_overload() into P. It spins, and writes
+ * the CPU time it used to sw_state[2 + @i]. Return its pid, or -1.
+ */
+static pid_t sw_task(int i)
+{
+	pid_t pid = fork_child("a task of the swap");
+	uint64_t c0;
+
+	if (pid)
+		return pid;
+	if (enter(cg_p, getpid())) {
+		sw_state[i] = -1;
+		_exit(1);
+	}
+	c0 = thread_time_ns();
+	sw_state[i] = 1;
+	for (;;)
+		sw_state[2 + i] = (thread_time_ns() - c0) / NSEC_PER_USEC;
+}
+
+/*
+ * Pass a runtime of 70ms back and forth between two tasks, as in
+ * Example 1 of "On the Defectiveness of SCHED_DEADLINE w.r.t. Tardiness
+ * and Affinities, and a Partial Fix", Tang, Anderson and Abeni, RTNS
+ * 2021. P has one CPU. A and B are processes in P that spin. The main
+ * process, outside P, changes their parameters with sched_setattr():
+ * 1. It makes A a deadline task of 70ms every 100ms. This releases a
+ *    job of 70ms. It then cuts the runtime of A to 1ms.
+ * 2. It does the same with B.
+ * 3. For 2.5s, it polls the runtime left of A and B in /proc. It cuts a
+ *    task of 70ms to 1ms when more than 35ms is left: the task was
+ *    refilled. It raises a task of 1ms to 70ms when less than 10ms is
+ *    left and the other task is of 1ms too. The next job of the raised
+ *    task then gets 70ms.
+ *
+ * Admission control sees at most 71% of the CPU, plus the fair server.
+ * If a change keeps the runtime of the job in progress, every job gets
+ * 70ms. A and B then ask for 140% of the CPU, and get the whole CPU. A
+ * change must cap the runtime left at the new runtime, and keep the debt
+ * of the task. A and B then get no more than their 71%. The case fails if
+ * they get 85% of the CPU or more in the last 2s.
+ *
+ * The paper uses 94ms. P cannot admit 94ms and 1ms: its limit is 95%,
+ * and its fair server takes 5% of it. In the paper, the tardiness also
+ * grows without bound. Here it does not: a change of a task past its
+ * deadline starts a new period. So the case measures the CPU time of A
+ * and B, not their deadlines.
+ */
+static int params_swap_overload(void)
+{
+	uint64_t param[2] = { SW_SMALL, SW_SMALL }, start, t, t0 = 0, t1;
+	int cpu0[2] = { 0, 0 }, err = 0, i, changes = 0, ret = KSFT_FAIL;
+	pid_t pid[2] = { -1, -1 };
+	long long used[2];
+
+	sw_state = mv_state + 8;
+	for (i = 0; i < 4; i++)
+		sw_state[i] = 0;
+	pid[0] = sw_task(0);
+	pid[1] = sw_task(1);
+	if (pid[0] < 0 || pid[1] < 0)
+		goto out;
+	if (wait_for(5000, sw_state[0] && sw_state[1]) ||
+	    sw_state[0] < 0 || sw_state[1] < 0) {
+		ksft_print_msg("the tasks could not enter P\n");
+		goto out;
+	}
+	for (i = 0; i < 2 && !err; i++) {
+		err = set_deadline(pid[i], SW_BIG, PERIOD);
+		if (!err)
+			err = set_deadline(pid[i], SW_SMALL, PERIOD);
+	}
+	if (err) {
+		/*
+		 * EBUSY is a failure too, as in constrained_after_job(): a
+		 * leak of bandwidth by an earlier case also causes EBUSY.
+		 */
+		ksft_print_msg("no room for a task of 70ms in P: %s\n", strerror(-err));
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	start = now_ns();
+	while (!err && (t = now_ns()) < start + SW_SETTLE + SW_WINDOW) {
+		if (!t0 && t >= start + SW_SETTLE) {
+			t0 = t;
+			cpu0[0] = sw_state[2];
+			cpu0[1] = sw_state[3];
+		}
+		for (i = 0; i < 2 && !err; i++) {
+			long long left = dl_runtime_left(pid[i]);
+			uint64_t to;
+
+			if (param[i] == SW_BIG && left > (long long)SW_BIG / 2)
+				to = SW_SMALL;
+			else if (param[i] == SW_SMALL && left < (long long)SW_MARGIN &&
+				 param[!i] == SW_SMALL)
+				to = SW_BIG;
+			else
+				continue;
+			err = set_deadline(pid[i], to, PERIOD);
+			param[i] = to;
+			changes++;
+		}
+		sleep_ns(100 * NSEC_PER_USEC);
+	}
+	t1 = now_ns();
+	used[0] = sw_state[2] - cpu0[0];
+	used[1] = sw_state[3] - cpu0[1];
+	if (err) {
+		ksft_print_msg("a change refused: %s\n", strerror(-err));
+		goto out;
+	}
+	/* If the main process stalls past the end of the window, t0 stays 0. */
+	if (!t0) {
+		ksft_print_msg("the window was not measured\n");
+		ret = KSFT_SKIP;
+		goto out;
+	}
+	if (100000 * (used[0] + used[1]) >= SW_MAX_SHARE * (long long)(t1 - t0)) {
+		ksft_print_msg("A %lld%%, B %lld%% of the CPU, %d changes\n",
+			       100000 * used[0] / (long long)(t1 - t0),
+			       100000 * used[1] / (long long)(t1 - t0), changes);
+		ksft_print_msg("A and B got %d%% or more, with 71%% admitted\n",
+			       SW_MAX_SHARE);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	reap(pid[0]);
+	reap(pid[1]);
+	/*
+	 * A task can die with a debt, if it ran past its runtime. It then
+	 * keeps its bandwidth past its deadline, until the debt is repaid
+	 * at its bandwidth. At 1ms every 100ms, that takes 100 times the
+	 * debt: 1s for a debt of one tick at HZ=100. run_p_cases() waits
+	 * for that only if sched_debug shows total_bw. If it does not,
+	 * wait here.
+	 */
+	if (total_bw_of(top_cpu(1)) < 0)
+		sleep_ns(2 * NSEC_PER_SEC);
+	return ret;
+}
+
 /* A random mix of the transitions above */
 
 #define MIX_WORKERS	6
@@ -12454,13 +13983,30 @@ static const struct p_case {
 	{ "deboost_keeps_own_runtime", deboost_keeps_own_runtime, MEASURED_IN_P },
 	{ "return_running_new_params", return_running_new_params, MEASURED_IN_P },
 	{ "return_asleep_new_params", return_asleep_new_params, MEASURED_IN_P },
+	{ "change_running_new_params", change_running_new_params, MEASURED_IN_P },
+	{ "change_constrained_new_params", change_constrained_new_params, MEASURED_IN_P },
 	{ "wake_constrained_new_params", wake_constrained_new_params, MEASURED_IN_P },
+	{ "constrained_gap_change_running", constrained_gap_change_running, MEASURED_IN_P },
 	{ "reenter_pi_blocked_in_gap", reenter_pi_blocked_in_gap, MEASURED_IN_P },
 	{ "reenter_asleep_in_gap", reenter_asleep_in_gap, MEASURED_IN_P },
 	{ "reenter_asleep_late_in_gap", reenter_asleep_late_in_gap, MEASURED_IN_P },
 	{ "reenter_runnable_in_gap", reenter_runnable_in_gap, MEASURED_IN_P },
 	{ "reenter_yielded_in_gap", reenter_yielded_in_gap, MEASURED_IN_P },
+	{ "wake_after_deadline_shrunk", wake_after_deadline_shrunk, MEASURED_IN_P },
+	{ "deadline_grows_running", deadline_grows_running, MEASURED_IN_P },
+	{ "deadline_widened_asleep", deadline_widened_asleep, MEASURED_IN_P },
+	{ "period_shrunk_throttled", period_shrunk_throttled, MEASURED_IN_P },
+	{ "period_shrunk_throttled_started", period_shrunk_throttled_started, MEASURED_IN_P },
+	{ "period_shrunk_running", period_shrunk_running, MEASURED_IN_P },
+	{ "period_grown_running", period_grown_running, MEASURED_IN_P },
+	{ "period_grown_untouched", period_grown_untouched, MEASURED_IN_P },
+	{ "runtime_raised_waited", runtime_raised_waited, MEASURED_IN_P },
+	{ "params_flip_no_gain", params_flip_no_gain, MEASURED_IN_P },
+	{ "period_shrunk_no_burst", period_shrunk_no_burst, MEASURED_IN_P },
+	{ "constrained_after_job", constrained_after_job, MEASURED_IN_P },
 	{ "deboost_blocked_keeps_order", deboost_blocked_keeps_order, MEASURED_IN_P },
+	{ "setattr_blocked_new_period", setattr_blocked_new_period, MEASURED_IN_P },
+	{ "setattr_blocked_reenter", setattr_blocked_reenter, MEASURED_IN_P },
 	{ "pi_chain_donor_leaves", pi_chain_donor_leaves, MEASURED_IN_P },
 	{ "move_asleep", move_asleep, FROM_OUTSIDE },
 	{ "move_throttled", move_throttled, FROM_OUTSIDE },
@@ -12512,6 +14058,7 @@ static const struct p_case {
 	{ "server_states", server_states, FROM_OUTSIDE },
 	{ "server_reclaim", server_reclaim, MEASURED_IN_P },
 	{ "params_waking", params_waking, FROM_OUTSIDE },
+	{ "params_swap_overload", params_swap_overload, FROM_OUTSIDE },
 	{ "random_mix", random_mix, FROM_OUTSIDE },
 	{ "move_normalized", move_normalized, FROM_OUTSIDE },
 };
@@ -13804,6 +15351,35 @@ static const struct hp_case {
 
 #define N_HP_CASES	((int)ARRAY_SIZE(hp_cases))
 
+/*
+ * Return the this_bw of the runqueue of @cpu, or -1 if sched_debug does
+ * not show it.
+ */
+static long this_bw_of(int cpu)
+{
+	long this_bw, running_bw;
+
+	return rq_bw_of(cpu, &this_bw, &running_bw) ? -1 : this_bw;
+}
+
+/*
+ * Return 1 if total_bw, and the this_bw of the three CPUs that
+ * random_mix() checks, are at @bw0 and @this0[] or lower. Return 0 if
+ * not. Skip a value of -1: sched_debug does not show it.
+ */
+static int bw_settled(long long bw0, const long this0[3])
+{
+	int k;
+
+	if (bw0 >= 0 && total_bw_of(top_cpu(1)) > bw0)
+		return 0;
+	for (k = 0; k < 3; k++) {
+		if (this0[k] >= 0 && this_bw_of(top_cpu(k + 1)) > this0[k])
+			return 0;
+	}
+	return 1;
+}
+
 /* Run the cases of p_cases[], each with a P made anew. */
 static void run_p_cases(void)
 {
@@ -13828,6 +15404,13 @@ static void run_p_cases(void)
 	}
 	for (i = 0; i < N_P_CASES; i++) {
 		const struct p_case *c = &p_cases[i];
+		/* Read sched_debug only for a case that runs: it is slow. */
+		long long bw0 = ok ? total_bw_of(top_cpu(1)) : -1;
+		long this0[3];
+		int k, late;
+
+		for (k = 0; k < 3; k++)
+			this0[k] = ok ? this_bw_of(top_cpu(k + 1)) : -1;
 
 		if (ok && make_p()) {
 			remove_p();
@@ -13847,6 +15430,36 @@ static void run_p_cases(void)
 			ret = c->fn();
 		remove_p();
 		server_restore();
+		/*
+		 * Wait for up to 10s until total_bw, and the this_bw of the
+		 * three CPUs that random_mix() checks, are back to their
+		 * values before the case. The next case then starts from the
+		 * same bandwidth.
+		 *
+		 * A task of the case can keep its bandwidth counted after
+		 * it exits, until its 0-lag time. A debt puts that time
+		 * later.
+		 *
+		 * this_bw can keep a bandwidth that total_bw no longer
+		 * counts. A task moved to another cpuset while it sleeps
+		 * leaves its bandwidth in the this_bw of its old CPU until
+		 * it wakes up or dies.
+		 *
+		 * A lower value ends the wait too. A case that dropped a
+		 * bandwidth leaves total_bw lower until the next rebuild.
+		 * Waiting for the old value would then take the whole 10s.
+		 */
+		late = wait_for_step(10000, 10 * NSEC_PER_MSEC, bw_settled(bw0, this0));
+		if (late && bw0 >= 0 && total_bw_of(top_cpu(1)) > bw0)
+			ksft_print_msg("%s: total_bw %lld after the case, %lld before\n",
+				       c->name, total_bw_of(top_cpu(1)), bw0);
+		for (k = 0; late && k < 3; k++) {
+			int cpu = top_cpu(k + 1);
+
+			if (this0[k] >= 0 && this_bw_of(cpu) > this0[k])
+				ksft_print_msg("%s: this_bw of CPU %d %ld after the case, %ld before\n",
+					       c->name, cpu, this_bw_of(cpu), this0[k]);
+		}
 		report(c->name, ret);
 	}
 	if (added && write_file(root, "cgroup.subtree_control", "-cpuset"))
-- 
2.47.3

