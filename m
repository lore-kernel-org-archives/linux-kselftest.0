Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628319;
	b=JJzrqwzByOmbUWQ+RIfOGrgECVUQGbPbct+4E1hTlbB5l8Hs8PMZ0vrdCVNQK6VZEMRP
	 0MJI88IaAQOK6iTZLsUtIcJjv+tc0NqYv4wNp7ykNJwU5sHMTDAQJkaxkt/iYei5oNoAW
	 nKTv6CWVAJUN/QvD7y4CFEKRMf6klpS+U+2TuFHTqN+l7Kpn5hy/z9pjo8aOQz9icXHgk
	 ehaUWmVynz3KMMZ8jlUWpFGZT2oWXxdI5qpX18fLxys35h1+fXJZFdyo9FxPFaxnLu4HS
	 7TMdxmhIAACNERKIjR3A8qzjTHx7i9cmH5bKjpgYmqflwnI6ym6E5T4tOxCetEsFINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628319;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ONlDmth+MAEcS+Z4Dxt+mKZ8ns6s3uYYoHE++JAcQzE=;
	b=itNe1/trYdRoMUDRVLGeRjIfPrwV68RgPcTHiWbVTnvNiYaIBrvrkr4/D8qWFDy8qUsq
	 l2D1DdD4OlJC5dHws2ktyQYeQlq75bPq4jTnwZwPBWOk4DvehjZV+I0YEEpAGEW5qi8JC
	 1tvslcgGDxGYVfqtTF5v8a8pVNSZXzBqHFIOc6Gzu5Yt3KCxiMNelTNIMOt0t6x6m9TYN
	 ZOOIvQuzjexgheCSqezekw9O/o1aTf9JtSKEg3x5pVMqrZWdzKtwjp2UimkoEUQv+7nQ2
	 TtgaLm4hv4/6Gy6XXrZxlx4w4XQHOpJbM9mRw+HJ1CoD+MbG9Q00mCzNG3CvM/Db6MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="Rfy/EpPZ";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF4060A2617;
	Fri, 18 Dec 2026 21:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF4060A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Rfy/EpPZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628314;
	bh=ONlDmth+MAEcS+Z4Dxt+mKZ8ns6s3uYYoHE++JAcQzE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Rfy/EpPZ4GSCwyFTVtyo2i6p6MKK/3uSDkpM2y7+6tVFgNlOoQ4se4XFDDi5ISN5a
	 Ej3YZJ/3CwekNnfdVTRQqGuyx+7g+iBzVON7k5FnItefR8ERQKg7vw4vzmbCxlumPV
	 i4Skl9wZyQZfBW5RaH4mPirUaxDee3B0ZK3UpyDMzrVknqOe5Ppu7gj8uq7tlEbmFJ
	 flgbM7QGTmZOWcZAj5eSsqDuebSLJXUU2+ie7EPH7GEyBqAGECFUdnXG+uzQvsasK/
	 KjUegYRtncf1sIt7NevmzBD+0vFGNO5MOyux8RT2QgzonLmUsrtIVBz/s6/ocyF1qO
	 Gx/Yy5rZ+Dr6A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMG4XX3zjBc;
	Fri, 18 Dec 2026 16:11:54 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH 14/14] selftests/sched: Test more deadline boosts in deadline_bw_test
Date: Fri, 18 Dec 2026 16:11:51 -0500
Message-ID: <784d8d33004d30d844455f02f14138c70186d666.1797623146.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797623146.git.mathieu.desnoyers@efficios.com>
References: <cover.1797623146.git.mathieu.desnoyers@efficios.com>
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

Add 18 cases to deadline_bw_test for the fixes for boosted owners that
change their parameters, or that are throttled. The comment above each
case gives its scenario.

Twelve of these cases fail on the deadline series, in each of two VMs
of 8 CPUs. Each one passes with the fix named after it:
- "sched/deadline: Fit the period of a boosted task to new parameters":
  - deboost_out_new_params
  - deboost_new_params_reboost
- "sched/deadline: Boost an owner that cannot run on its own
  reservation":
  - pi_owner_asleep_in_gap
  - pi_owner_throttled
  - pi_owner_throttled_asleep
  - pi_owner_held_new_params
  - pi_owner_throttled_rival
  - pi_owner_swap_donor
  - pi_owner_donor_changes
- "sched/deadline: Boost an owner throttled after its waiter blocked":
  - pi_owner_runs_out_later
  - pi_owner_wakes_in_gap_later
  - pi_owner_handed_off

The other six cases pass on the deadline series. They check behaviour
that the fixes must keep:
- change_boosted_new_params: the deboost checks the runtime left of an
  owner against its new parameters.
- deboost_asleep_new_params: the deboost does not start a new period
  for an owner that sleeps. Its wakeup does.
- pi_owner_held_long: an owner stays boosted past its own next period.
- pi_owner_reboost_loop, pi_owners_reboost_loop and
  pi_owner_reboost_periods: a waiter boosts a throttled owner over and
  over. Each owner must get at most the waiter's runtime in each period
  of the waiter.

pi_owner_asleep_in_gap and pi_owner_wakes_in_gap_later wait for the
third period of the owner before they return. The owner keeps its
bandwidth until then, and probe() must run after the owner released it.

With the fixes of this series, every case of deadline_bw_test but
pi_chain_top_moves_rt passes in 4 VMs of 8 CPUs. That case also needs
"locking/rtmutex: Do not stop the chain walk at an owner whose top
waiter changed", from the rtmutex series.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../sched/deadline/deadline_bw_test.c         | 1921 ++++++++++++++++-
 1 file changed, 1909 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index fbec98c59a3a..c074fb4de9e9 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -2480,6 +2480,8 @@ static int deboost_out_asleep_after_refill(void)
 static sem_t inas_ready, inas_locked, inas_out, inas_read, inas_wake;
 static atomic_int inas_locking;
 static _Atomic pid_t inas_d_tid, inas_o_tid;
+/* When D starts its timed wait on pi_lock, and when the wait ends. */
+static _Atomic uint64_t inas_t_lock, inas_t_out;
 
 /*
  * Run as the donor D of deboost_in_asleep_after_refill(). Become a
@@ -2510,8 +2512,10 @@ static void *inas_donor(void *arg)
 	ts.tv_nsec += 30 * 1000000L;
 	ts.tv_sec += ts.tv_nsec / 1000000000L;
 	ts.tv_nsec %= 1000000000L;
+	inas_t_lock = now_ns();
 	inas_locking = 1;
 	err = pthread_mutex_timedlock(&pi_lock, &ts);
+	inas_t_out = now_ns();
 	sem_post(&inas_out);
 	sem_wait_sig(&inas_read);
 	if (!err)
@@ -2656,6 +2660,197 @@ static int deboost_in_asleep_after_refill(void)
 	return ret;
 }
 
+static sem_t nps_wake;
+static _Atomic pid_t nps_o_tid;
+static _Atomic uint64_t nps_t0;
+
+/*
+ * Run as the owner O of deboost_out_new_params(). Its comment has the
+ * steps. Return NULL, or 1 on an error.
+ */
+static void *nps_owner(void *arg)
+{
+	uint64_t t0;
+	int err;
+
+	nps_o_tid = gettid_();
+	err = set_deadline(0, 5 * NSEC_PER_MSEC, PERIOD);
+	nps_t0 = now_ns();
+	if (err || take_pi_lock()) {
+		if (err)
+			ksft_print_msg("the owner refused as a deadline task: %s\n",
+				       strerror(-err));
+		sem_post(&inas_locked);
+		set_other(0);
+		return (void *)1;
+	}
+	sem_post(&inas_locked);
+	t0 = now_ns();
+	while (!inas_locking || proc_state_of(inas_d_tid) != 'S') {
+		if (now_ns() - t0 > NSEC_PER_SEC) {
+			ksft_print_msg("the donor did not block on the lock\n");
+			drop_pi_lock();
+			set_other(0);
+			return (void *)1;
+		}
+	}
+	spin_ns(4 * NSEC_PER_MSEC);
+	sem_wait_sig(&nps_wake);
+	drop_pi_lock();
+	set_other(0);
+	return NULL;
+}
+
+/*
+ * A boosted task changes its parameters before any refill, then leaves
+ * the class at its deboost. O and D share the CPU of P:
+ * 1. D becomes a deadline task of 2ms every 50ms, and waits.
+ * 2. O becomes a deadline task of 5ms every 100ms, at 0ms. It takes
+ *    pi_lock.
+ * 3. D waits 30ms for pi_lock. Its deadline is the earlier one: it boosts
+ *    O.
+ * 4. O runs 4ms, within its own runtime, and sleeps, boosted. Its 0-lag
+ *    time is at 100 - 1 * 100 / 5 = 80ms.
+ * 5. The main thread changes O to 5ms every 200ms, then switches O to
+ *    SCHED_OTHER. The boost keeps O in the class.
+ * 6. D times out at about 30ms. O leaves the class at its deboost.
+ *
+ * At the deboost, at 30ms, O has used 4ms. Its old bandwidth of 5% gave
+ * it 1.5ms by then. So O has a debt of 2.5ms. The new bandwidth of 2.5%
+ * repays that at 130ms. O's bandwidth must stay in total_bw until then.
+ * Mixing the runtime and the deadline of the old parameters with the new
+ * ones would put its 0-lag time at 200 - 1 * 200 / 5 = 160ms.
+ *
+ * O also runs while it waits for D to block, so it uses more than 4ms.
+ * With U used and a deboost at T, the debt is repaid at 40 * U - T, and
+ * the mixed 0-lag time is 40 * U. So the case reads the runtime O used,
+ * and the bounds of T from D. It reads total_bw 15ms before the earliest
+ * repay time, and 15ms after the latest. The first read comes at 115ms or
+ * before, the second at 145ms or after. These times hold only while O
+ * stays within its runtime of 5ms. On a loaded host, O can use more, and
+ * the case skips.
+ */
+static int deboost_out_new_params(void)
+{
+	long long base, with_o = -1, early = -1, late = -1, used = -1;
+	long long early_at = 115 * NSEC_PER_MSEC, late_at = 145 * NSEC_PER_MSEC;
+	void *o_ret = NULL, *d_ret = NULL;
+	int err, out = 0, ret = KSFT_FAIL, skip = 0;
+	pthread_t o, d;
+
+	if (total_bw_of(top_cpu(1)) < 0) {
+		ksft_print_msg("sched_debug tells of no total_bw\n");
+		return KSFT_SKIP;
+	}
+	if (pi_init())
+		return KSFT_SKIP;
+	if (sem_init(&inas_ready, 0, 0) || sem_init(&inas_locked, 0, 0) ||
+	    sem_init(&inas_out, 0, 0) || sem_init(&inas_read, 0, 0) ||
+	    sem_init(&nps_wake, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		pi_fini();
+		return KSFT_SKIP;
+	}
+	inas_locking = 0;
+	inas_d_tid = 0;
+	nps_o_tid = 0;
+	if (pthread_create(&d, NULL, inas_donor, NULL)) {
+		ksft_print_msg("the donor thread could not start\n");
+		goto out;
+	}
+	if (sem_wait_for(&inas_ready, 5000)) {
+		sem_post(&inas_locked);
+		sem_post(&inas_read);
+		join(d);
+		goto out;
+	}
+	base = total_bw_of(top_cpu(1));	/* with D, without O */
+	if (pthread_create(&o, NULL, nps_owner, NULL)) {
+		ksft_print_msg("the owner thread could not start\n");
+		sem_post(&inas_locked);
+		sem_post(&inas_read);
+		join(d);
+		goto out;
+	}
+	if (wait_for(1000, inas_locking && proc_state_of(inas_d_tid) == 'S' &&
+		     nps_o_tid && proc_state_of(nps_o_tid) == 'S')) {
+		ksft_print_msg("the owner did not sleep boosted\n");
+	} else {
+		clockid_t cid;
+		struct timespec ts;
+
+		if (!pthread_getcpuclockid(o, &cid) && !clock_gettime(cid, &ts))
+			used = ts.tv_sec * NSEC_PER_SEC + ts.tv_nsec;
+		else
+			ksft_print_msg("no runtime of the owner: %s\n", strerror(errno));
+		err = set_deadline(nps_o_tid, 5 * NSEC_PER_MSEC, 2 * PERIOD);
+		if (!err)
+			with_o = total_bw_of(top_cpu(1));
+		if (!err)
+			err = set_other(nps_o_tid);
+		if (!err && sem_getvalue(&inas_out, &out))
+			out = -1;
+		if (err)
+			ksft_print_msg("the owner cannot change its parameters: %s\n",
+				       strerror(-err));
+		else if (out)
+			ksft_print_msg("the donor timed out before the change\n");
+		else if (sem_wait_for(&inas_out, 5000))
+			ksft_print_msg("the donor did not time out\n");
+		else if (used > 5 * NSEC_PER_MSEC) {
+			/* The repay time below holds only within O's runtime. */
+			ksft_print_msg("the owner ran %lld us, past its runtime of 5ms: %s\n",
+				       used / NSEC_PER_USEC, "the host is too loaded");
+			skip = 1;
+		} else if (used >= 0) {
+			long long t_lo = inas_t_lock + 30 * NSEC_PER_MSEC - nps_t0;
+			long long t_hi = inas_t_out - nps_t0;
+
+			if (40 * used - t_hi - 15 * NSEC_PER_MSEC < early_at)
+				early_at = 40 * used - t_hi - 15 * NSEC_PER_MSEC;
+			if (40 * used - t_lo + 15 * NSEC_PER_MSEC > late_at)
+				late_at = 40 * used - t_lo + 15 * NSEC_PER_MSEC;
+			while ((long long)(now_ns() - nps_t0) < early_at)
+				sleep_ns(NSEC_PER_MSEC);
+			early = total_bw_of(top_cpu(1));
+			while ((long long)(now_ns() - nps_t0) < late_at)
+				sleep_ns(NSEC_PER_MSEC);
+			late = total_bw_of(top_cpu(1));
+		}
+	}
+	sem_post(&inas_read);
+	pthread_join(d, &d_ret);
+	sem_post(&nps_wake);
+	pthread_join(o, &o_ret);
+	if (skip && !o_ret && !d_ret) {
+		ret = KSFT_SKIP;
+		goto out;
+	}
+	if (o_ret || d_ret || late < 0)
+		goto out;	/* a thread said why */
+	if (early != with_o) {
+		ksft_print_msg("total_bw %lld at %lld ms, %lld expected: %s\n", early,
+			       early_at / NSEC_PER_MSEC, with_o,
+			       "O left before it repaid its debt");
+		goto out;
+	}
+	if (late != base) {
+		ksft_print_msg("total_bw %lld at %lld ms, %lld expected: %s\n", late,
+			       late_at / NSEC_PER_MSEC, base,
+			       "O stayed after it repaid its debt");
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&inas_ready);
+	sem_destroy(&inas_locked);
+	sem_destroy(&inas_out);
+	sem_destroy(&inas_read);
+	sem_destroy(&nps_wake);
+	pi_fini();
+	return ret;
+}
+
 static _Atomic uint32_t rq_cond, rq_pi;
 static atomic_int rq_order, rq_w_rank, rq_x_rank, rq_x_locking;
 static _Atomic pid_t rq_w_tid, rq_x_tid;
@@ -2817,10 +3012,13 @@ static atomic_int ret_first_period_ms;
  *   back.
  * - 2: the thread changes its own parameters while it runs. It stays in
  *   SCHED_DEADLINE.
- * - 3: as 2, to a constrained deadline: 8ms in 20ms, every 100ms.
- * - 4: the thread sleeps. The main thread changes it to 8ms in 20ms,
+ * - 3: as 2, while a donor boosts the thread. The thread takes pi_lock and
+ *   wakes the donor up. The donor blocks on pi_lock. The thread then
+ *   changes its parameters, and unlocks.
+ * - 4: as 2, to a constrained deadline: 8ms in 20ms, every 100ms.
+ * - 5: the thread sleeps. The main thread changes it to 8ms in 20ms,
  *   every 100ms.
- * The new parameters are 10ms every 100ms, except in modes 3 and 4. Then
+ * The new parameters are 10ms every 100ms, except in modes 4 and 5. Then
  * spin until 100ms have passed. Store in ret_first_period_ms the CPU time
  * used in those 100ms, in ms. Return NULL, or 1 on an error.
  */
@@ -2837,11 +3035,25 @@ static void *returner(void *arg)
 		return (void *)1;
 	}
 	spin_ns(20 * NSEC_PER_MSEC);
-	if (mode == 1 || mode == 4) {
+	if (mode == 1 || mode == 5) {
 		sem_post(&ret_ready);
 		sem_wait_sig(&ret_go);
-	} else if (mode == 3) {
+	} else if (mode == 4) {
 		err = set_constrained(0, 8 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, PERIOD);
+	} else if (mode == 3) {
+		if (take_pi_lock())
+			return (void *)1;
+		sem_post(&owner_go);
+		t0 = now_ns();
+		while (!refill_donor_locking || proc_state_of(donor_tid) != 'S') {
+			if (now_ns() - t0 > NSEC_PER_SEC) {
+				ksft_print_msg("the donor did not block on the lock\n");
+				drop_pi_lock();
+				return (void *)1;
+			}
+		}
+		err = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+		drop_pi_lock();
 	} else {
 		err = mode ? 0 : set_other(0);
 		if (!err)
@@ -2862,25 +3074,46 @@ static void *returner(void *arg)
 /*
  * Run a return case: returner() with @mode as its argument. The thread
  * must get about 10ms of CPU time in the 100ms after the change, 8ms in
- * modes 3 and 4. That is its new runtime, not the 30ms left from the old
+ * modes 4 and 5. That is its new runtime, not the 30ms left from the old
  * one. The case fails above 20ms.
  */
 static int return_case(long mode)
 {
+	void *t_ret = NULL, *d_ret = NULL;
 	int err, ret = KSFT_PASS;
-	void *t_ret = NULL;
-	pthread_t t;
+	pthread_t t, d;
 
 	if (sem_init(&ret_ready, 0, 0) || sem_init(&ret_go, 0, 0)) {
 		ksft_print_msg("sem_init: %s\n", strerror(errno));
 		return KSFT_FAIL;
 	}
 	ret_first_period_ms = -1;
+	if (mode == 3) {
+		/* The donor: a deadline task of 2ms every 10ms */
+		if (pi_init() || sem_init(&refill_donor_ready, 0, 0))
+			return KSFT_SKIP;
+		refill_donor_locking = 0;
+		donor_tid = 0;
+		if (pthread_create(&d, NULL, refill_donor, NULL)) {
+			ksft_print_msg("the donor thread could not start\n");
+			return KSFT_FAIL;
+		}
+		if (sem_wait_for(&refill_donor_ready, 5000) || donor_tid <= 0) {
+			ksft_print_msg("the donor is not ready\n");
+			sem_post(&owner_go);
+			join(d);
+			return KSFT_FAIL;
+		}
+	}
 	if (pthread_create(&t, NULL, returner, (void *)mode)) {
 		ksft_print_msg("the task thread could not start\n");
+		if (mode == 3) {
+			sem_post(&owner_go);
+			join(d);
+		}
 		return KSFT_FAIL;
 	}
-	if (mode == 1 || mode == 4) {
+	if (mode == 1 || mode == 5) {
 		if (sem_wait_for(&ret_ready, 5000)) {
 			/* The thread may get there late. Let it end. */
 			sem_post(&ret_go);
@@ -2893,7 +3126,7 @@ static int return_case(long mode)
 			err = set_other(ret_tid);
 		if (!err && mode == 1)
 			err = set_deadline(ret_tid, 10 * NSEC_PER_MSEC, PERIOD);
-		if (!err && mode == 4)
+		if (!err && mode == 5)
 			err = set_constrained(ret_tid, 8 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC,
 					      PERIOD);
 		sem_post(&ret_go);
@@ -2905,6 +3138,14 @@ static int return_case(long mode)
 		}
 	}
 	err = pthread_join(t, &t_ret);
+	if (mode == 3) {
+		if (t_ret)
+			sem_post(&owner_go);	/* the task never woke the donor up */
+		if (pthread_join(d, &d_ret) || d_ret)
+			ret = KSFT_FAIL;
+		pi_fini();
+		sem_destroy(&refill_donor_ready);
+	}
 	if (err) {
 		ksft_print_msg("pthread_join: %s\n", strerror(err));
 		ret = KSFT_FAIL;
@@ -2943,6 +3184,18 @@ static int change_running_new_params(void)
 	return return_case(2);
 }
 
+/*
+ * The same, for a task that changes its parameters while a donor boosts
+ * it. The donor is a deadline task of 2ms every 10ms. Its deadline is the
+ * earlier one, so the task runs on its own runtime while boosted. The
+ * unlock ends the boost. The runtime left must then be checked against
+ * the new parameters.
+ */
+static int change_boosted_new_params(void)
+{
+	return return_case(3);
+}
+
 /*
  * A running task of 50ms every 100ms has 30ms left. It changes itself to
  * 8ms in 20ms, every 100ms. Its deadline stays 80ms ahead. A check by
@@ -2951,7 +3204,7 @@ static int change_running_new_params(void)
  */
 static int change_constrained_new_params(void)
 {
-	return return_case(3);
+	return return_case(4);
 }
 
 /*
@@ -2960,7 +3213,7 @@ static int change_constrained_new_params(void)
  */
 static int wake_constrained_new_params(void)
 {
-	return return_case(4);
+	return return_case(5);
 }
 
 static sem_t shrink_ready;
@@ -4658,6 +4911,1632 @@ static int reenter_yielded_in_gap(void)
 	return reenter_runnable_case(1, 150);
 }
 
+static sem_t rb_donor_go;
+static atomic_int rb_abort, rb_donor_locking, rb_donor_done, rb_waiter_locking;
+static _Atomic pid_t rb_waiter_tid;
+static _Atomic long long rb_spin_ns;
+
+/*
+ * Run as the owner O of deboost_new_params_reboost(). Its comment has
+ * the steps. Store in rb_spin_ns the time that O's last spin, 20ms of CPU
+ * time, takes. Return NULL, or 1 on an error.
+ */
+static void *reboost_owner(void *arg)
+{
+	uint64_t t0;
+	int err;
+
+	owner_tid = gettid_();
+	if (take_pi_lock())
+		return (void *)1;
+	owner_holds = 2;
+	sem_wait_sig(&owner_go);
+	if (rb_abort) {
+		drop_pi_lock();
+		return NULL;
+	}
+	err = set_deadline(0, 50 * NSEC_PER_MSEC, PERIOD);
+	if (err) {
+		ksft_print_msg("the owner refused as a deadline task: %s\n",
+			       strerror(-err));
+		goto out;
+	}
+	sem_post(&rb_donor_go);
+	t0 = now_ns();
+	while (!rb_donor_locking || proc_state_of(donor_tid) != 'S') {
+		if (now_ns() - t0 > NSEC_PER_SEC) {
+			ksft_print_msg("the donor did not block on the lock\n");
+			err = -1;
+			goto out;
+		}
+	}
+	err = set_deadline(rb_waiter_tid, 2 * NSEC_PER_MSEC, PERIOD);
+	if (err) {
+		ksft_print_msg("the waiter refused as a deadline task: %s\n",
+			       strerror(-err));
+		goto out;
+	}
+	err = set_deadline(0, 5 * NSEC_PER_MSEC, PERIOD);
+	if (err) {
+		ksft_print_msg("the owner could not change: %s\n",
+			       strerror(-err));
+		goto out;
+	}
+	t0 = now_ns();
+	while (!rb_donor_done) {
+		if (now_ns() - t0 > NSEC_PER_SEC) {
+			ksft_print_msg("the donor did not time out\n");
+			err = -1;
+			goto out;
+		}
+	}
+	t0 = now_ns();
+	spin_ns(20 * NSEC_PER_MSEC);
+	rb_spin_ns = now_ns() - t0;
+out:
+	drop_pi_lock();
+	if (set_other(0))
+		ksft_print_msg("the owner cannot leave SCHED_DEADLINE\n");
+	return err ? (void *)1 : NULL;
+}
+
+/*
+ * Run as the donor D of deboost_new_params_reboost(). Become a deadline
+ * task of 5ms every 50ms, and sleep until rb_donor_go. Then wait 20ms for
+ * pi_lock. Return NULL if the wait timed out or the case gave up, or 1
+ * otherwise.
+ */
+static void *reboost_donor(void *arg)
+{
+	struct timespec ts;
+	int err;
+
+	err = set_deadline(0, 5 * NSEC_PER_MSEC, PERIOD / 2);
+	if (err) {
+		ksft_print_msg("the donor refused as a deadline task: %s\n",
+			       strerror(-err));
+		donor_tid = -1;
+		return (void *)1;
+	}
+	donor_tid = gettid_();
+	sem_wait_sig(&rb_donor_go);
+	if (rb_abort) {
+		set_other(0);
+		return NULL;
+	}
+	clock_gettime(CLOCK_REALTIME, &ts);
+	ts.tv_nsec += 20 * 1000000L;
+	ts.tv_sec += ts.tv_nsec / 1000000000L;
+	ts.tv_nsec %= 1000000000L;
+	rb_donor_locking = 1;
+	err = pthread_mutex_timedlock(&pi_lock, &ts);
+	rb_donor_done = 1;
+	if (!err)
+		pthread_mutex_unlock(&pi_lock);
+	if (set_other(0))
+		ksft_print_msg("the donor cannot leave SCHED_DEADLINE\n");
+	if (err != ETIMEDOUT) {
+		ksft_print_msg("the donor: %s, not a timeout\n",
+			       err ? strerror(err) : "got pi_lock");
+		return (void *)1;
+	}
+	return NULL;
+}
+
+/*
+ * Run as the waiter W of deboost_new_params_reboost(). Wait for pi_lock
+ * as a fair task. The owner makes W a deadline task during the wait.
+ * Return NULL, or 1 on an error.
+ */
+static void *reboost_waiter(void *arg)
+{
+	rb_waiter_tid = gettid_();
+	rb_waiter_locking = 1;
+	if (take_pi_lock())
+		return (void *)1;
+	drop_pi_lock();
+	if (set_other(0))
+		ksft_print_msg("the waiter cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+static int reboost_case(void);
+
+/*
+ * Check that a deboost boosts the owner again when the check of its new
+ * parameters moves its deadline after the one of its top waiter. The
+ * threads share the CPU of P:
+ *
+ *   owner O                     donor D               waiter W
+ *   fair                        5ms every 50ms        fair
+ *
+ *   takes pi_lock               sleeps
+ *                                                     blocks on pi_lock
+ *   becomes 50ms every 100ms
+ *   wakes D up
+ *                               preempts O
+ *                               waits 20ms for
+ *                                 pi_lock, boosts O
+ *   makes W 2ms every 100ms
+ *   changes itself to 5ms
+ *     every 100ms
+ *   spins
+ *                               times out: W is now
+ *                                 the top waiter
+ *   spins 20ms
+ *   unlocks
+ *                                                     takes pi_lock
+ *
+ * W gets its deadline after O does, so W's deadline is the later one.
+ * W blocks as a fair task: a deadline W could not preempt O to block.
+ *
+ * O has run about 20ms of its 50ms when D times out: 10ms more than its
+ * share. The deboost fits O's period to the new parameters. O keeps 5ms,
+ * and its next period starts once those 5ms and the 10ms of debt are
+ * paid at 5%: its deadline is about 300ms ahead. W's deadline is now the
+ * earlier one. W must boost O again. A boosted O is refilled from W, so
+ * its last spin takes about 20ms. Without the boost, O is throttled once
+ * its 5ms run out, until its new deadline. The case fails if the spin
+ * takes more than 50ms.
+ */
+static int deboost_new_params_reboost(void)
+{
+	return reboost_case();
+}
+
+/* Run deboost_new_params_reboost(). */
+static int reboost_case(void)
+{
+	void *o_ret = NULL, *d_ret = NULL, *w_ret = NULL;
+	int ret = KSFT_FAIL, have_d = 0, have_w = 0;
+	pthread_t o, d, w;
+
+	if (pi_init())
+		return KSFT_SKIP;
+	if (sem_init(&rb_donor_go, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		pi_fini();
+		return KSFT_FAIL;
+	}
+	donor_tid = 0;
+	rb_abort = 0;
+	rb_donor_locking = 0;
+	rb_donor_done = 0;
+	rb_waiter_locking = 0;
+	rb_waiter_tid = 0;
+	rb_spin_ns = -1;
+	if (pthread_create(&o, NULL, reboost_owner, NULL)) {
+		ksft_print_msg("the owner thread could not start\n");
+		goto out_fini;
+	}
+	if (wait_for(5000, owner_holds) || owner_holds != 2) {
+		ksft_print_msg("the owner never took pi_lock\n");
+		goto out;
+	}
+	have_d = !pthread_create(&d, NULL, reboost_donor, NULL);
+	if (!have_d || wait_for(1000, donor_tid &&
+				   proc_state_of(donor_tid) == 'S') ||
+	    donor_tid < 0) {
+		ksft_print_msg("the donor never slept\n");
+		goto out;
+	}
+	have_w = !pthread_create(&w, NULL, reboost_waiter, NULL);
+	if (!have_w || wait_for(1000, rb_waiter_locking &&
+				   proc_state_of(rb_waiter_tid) == 'S')) {
+		ksft_print_msg("the waiter never waited on pi_lock\n");
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	/* On a failure, the owner and the donor end without the steps. */
+	rb_abort = ret != KSFT_PASS;
+	sem_post(&owner_go);
+	if (pthread_join(o, &o_ret))
+		ret = KSFT_FAIL;
+	sem_post(&rb_donor_go);
+	if (have_d && pthread_join(d, &d_ret))
+		ret = KSFT_FAIL;
+	if (have_w && pthread_join(w, &w_ret))
+		ret = KSFT_FAIL;
+	if (o_ret || d_ret || w_ret) {
+		ret = KSFT_FAIL;	/* the thread said why */
+	} else if (ret == KSFT_PASS && rb_spin_ns > PERIOD / 2) {
+		ksft_print_msg("the spin took %lld ms: not boosted again\n",
+			       rb_spin_ns / (long long)NSEC_PER_MSEC);
+		ret = KSFT_FAIL;
+	}
+out_fini:
+	sem_destroy(&rb_donor_go);
+	pi_fini();
+	return ret;
+}
+
+static sem_t das_donor_ready, das_owner_locked;
+static atomic_int das_donor_locking;
+static _Atomic pid_t das_donor_tid;
+static _Atomic long long das_back_ms;
+
+/*
+ * Run as the donor D of deboost_asleep_new_params(). Become a deadline
+ * task of 1ms every 10ms. Once O holds pi_lock, wait 150ms for it. Return
+ * NULL if the wait timed out, or 1 otherwise.
+ */
+static void *das_donor(void *arg)
+{
+	struct timespec ts;
+	int err;
+
+	das_donor_tid = gettid_();
+	err = set_deadline(0, NSEC_PER_MSEC, 10 * NSEC_PER_MSEC);
+	sem_post(&das_donor_ready);
+	if (err) {
+		ksft_print_msg("the donor refused as a deadline task: %s\n", strerror(-err));
+		return (void *)1;
+	}
+	if (sem_wait_for(&das_owner_locked, 5000)) {
+		ksft_print_msg("the owner did not take the lock\n");
+		set_other(0);
+		return (void *)1;
+	}
+	clock_gettime(CLOCK_REALTIME, &ts);
+	ts.tv_nsec += 150 * 1000000L;
+	ts.tv_sec += ts.tv_nsec / 1000000000L;
+	ts.tv_nsec %= 1000000000L;
+	das_donor_locking = 1;
+	err = pthread_mutex_timedlock(&pi_lock, &ts);
+	if (!err)
+		pthread_mutex_unlock(&pi_lock);
+	if (set_other(0))
+		ksft_print_msg("the donor cannot leave SCHED_DEADLINE\n");
+	if (err != ETIMEDOUT) {
+		ksft_print_msg("the donor: %s, not a timeout\n",
+			       err ? strerror(err) : "got pi_lock");
+		return (void *)1;
+	}
+	return NULL;
+}
+
+/*
+ * Run as the owner O of deboost_asleep_new_params(). Its comment has the
+ * steps. Store in das_back_ms the time at which O runs after its sleep.
+ * Return NULL, or 1 on an error.
+ */
+static void *das_owner(void *arg)
+{
+	struct timespec ts;
+	uint64_t t0, end;
+	int err;
+
+	err = set_constrained(0, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, PERIOD);
+	t0 = now_ns();
+	if (err || take_pi_lock()) {
+		if (err)
+			ksft_print_msg("the owner refused as a deadline task: %s\n",
+				       strerror(-err));
+		sem_post(&das_owner_locked);
+		set_other(0);
+		return (void *)1;
+	}
+	sem_post(&das_owner_locked);
+	while (!das_donor_locking || proc_state_of(das_donor_tid) != 'S') {
+		if (now_ns() - t0 > NSEC_PER_SEC) {
+			ksft_print_msg("the donor did not block on the lock\n");
+			err = -1;
+			goto out;
+		}
+	}
+	err = set_constrained(0, 9 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC, PERIOD);
+	if (err) {
+		ksft_print_msg("the owner could not change: %s\n", strerror(-err));
+		goto out;
+	}
+	end = t0 + 190 * NSEC_PER_MSEC;
+	ts.tv_sec = end / NSEC_PER_SEC;
+	ts.tv_nsec = end % NSEC_PER_SEC;
+	while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL) == EINTR)
+		;
+	das_back_ms = (now_ns() - t0) / NSEC_PER_MSEC;
+out:
+	drop_pi_lock();
+	if (set_other(0))
+		ksft_print_msg("the owner cannot leave SCHED_DEADLINE\n");
+	return err ? (void *)1 : NULL;
+}
+
+/*
+ * Deboost a task that sleeps on a timer, after it changed its parameters
+ * while boosted. The threads share the CPU of P:
+ * 1. O becomes a deadline task of 10ms in 20ms, every 100ms, at 0ms. It
+ *    takes pi_lock.
+ * 2. D, a deadline task of 1ms every 10ms, waits 150ms for pi_lock. It
+ *    boosts O.
+ * 3. O changes itself to 9ms in 20ms, every 100ms. It sleeps until
+ *    190ms, holding pi_lock.
+ * 4. D times out at 150ms, while O sleeps.
+ * 5. O wakes up at 190ms. Its own period ended at 100ms. It must run at
+ *    once, in a new period.
+ *
+ * If the deboost checks O's new parameters while O sleeps, O starts a
+ * period at 150ms, with a deadline at 170ms. Its wakeup at 190ms is then
+ * between that deadline and the next period, at 250ms. It throttles O
+ * until 250ms. The case fails if O runs at 220ms or later.
+ */
+static int deboost_asleep_new_params(void)
+{
+	void *o_ret = NULL, *d_ret = NULL;
+	int ret = KSFT_FAIL;
+	pthread_t o, d;
+
+	if (pi_init())
+		return KSFT_SKIP;
+	if (sem_init(&das_donor_ready, 0, 0) || sem_init(&das_owner_locked, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		pi_fini();
+		return KSFT_FAIL;
+	}
+	das_donor_locking = 0;
+	das_donor_tid = 0;
+	das_back_ms = -1;
+	if (pthread_create(&d, NULL, das_donor, NULL)) {
+		ksft_print_msg("the donor thread could not start\n");
+		goto out;
+	}
+	if (sem_wait_for(&das_donor_ready, 5000)) {
+		sem_post(&das_owner_locked);
+		join(d);
+		goto out;
+	}
+	if (pthread_create(&o, NULL, das_owner, NULL)) {
+		ksft_print_msg("the owner thread could not start\n");
+		sem_post(&das_owner_locked);
+		join(d);
+		goto out;
+	}
+	pthread_join(o, &o_ret);
+	pthread_join(d, &d_ret);
+	if (o_ret || d_ret || das_back_ms < 0)
+		goto out;	/* the thread said why */
+	if (das_back_ms >= 220) {
+		ksft_print_msg("O ran again at %lld ms, after its wakeup at 190\n",
+			       (long long)das_back_ms);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&das_donor_ready);
+	sem_destroy(&das_owner_locked);
+	pi_fini();
+	return ret;
+}
+
+/* The kinds of owner_boost_case() */
+enum {
+	OB_GAP, OB_THROTTLED, OB_NEW_PARAMS, OB_RIVAL, OB_LONG,
+	OB_LATE_THROTTLE, OB_LATE_GAP,
+};
+
+static sem_t ob_locked, ob_go, ob_rival_go, ob_rival_ready;
+static _Atomic unsigned long long ob_t0;
+static _Atomic long long ob_got_ms;
+static _Atomic pid_t ob_w_tid;
+static int ob_throttled, ob_kind;
+static atomic_int ob_w_locking;
+
+/*
+ * Run as the owner O of owner_boost_case(). Become a deadline task, take
+ * pi_lock, and act by ob_kind:
+ * - OB_GAP and OB_LATE_GAP: 10ms in 20ms, every 500ms. Sleep until 40ms.
+ *   O then wakes past its deadline, before its next period.
+ * - the other kinds: 10ms every 100ms. O runs out of runtime at 10ms,
+ *   holding the lock. Then:
+ *   - OB_THROTTLED and OB_RIVAL: spin 15ms of CPU time.
+ *   - OB_LATE_THROTTLE: sleep until W blocks on pi_lock, then spin 15ms.
+ *   - OB_NEW_PARAMS: spin 12ms. Change O to 9ms every 100ms, and W to 5ms
+ *     every 310ms. Then spin 3ms.
+ *   - OB_LONG: spin 12ms, then sleep until 250ms.
+ * Then unlock. Return NULL, or 1 on an error.
+ */
+static void *ob_owner(void *arg)
+{
+	struct timespec ts;
+	uint64_t end;
+	int err, bad = 0;
+
+	if (ob_throttled)
+		err = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+	else
+		err = set_constrained(0, 10 * NSEC_PER_MSEC, 20 * NSEC_PER_MSEC,
+				      5 * PERIOD);
+	ob_t0 = now_ns();
+	if (err || take_pi_lock()) {
+		if (err)
+			ksft_print_msg("the owner refused as a deadline task: %s\n",
+				       strerror(-err));
+		sem_post(&ob_locked);
+		set_other(0);
+		return (void *)1;
+	}
+	sem_post(&ob_locked);
+	if (ob_kind == OB_NEW_PARAMS) {
+		spin_ns(12 * NSEC_PER_MSEC);
+		err = set_deadline(0, 9 * NSEC_PER_MSEC, PERIOD);
+		if (!err)
+			err = set_deadline(ob_w_tid, 5 * NSEC_PER_MSEC,
+					   3 * PERIOD + 10 * NSEC_PER_MSEC);
+		if (err) {
+			ksft_print_msg("the owner could not change the parameters: %s\n",
+				       strerror(-err));
+			bad = 1;
+		}
+		spin_ns(3 * NSEC_PER_MSEC);
+	} else if (ob_kind == OB_LONG) {
+		spin_ns(12 * NSEC_PER_MSEC);
+		end = ob_t0 + 250 * NSEC_PER_MSEC;
+		ts.tv_sec = end / NSEC_PER_SEC;
+		ts.tv_nsec = end % NSEC_PER_SEC;
+		while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL) == EINTR)
+			;
+	} else if (ob_kind == OB_LATE_THROTTLE) {
+		end = now_ns();
+		while (!ob_w_locking || proc_state_of(ob_w_tid) != 'S') {
+			if (now_ns() - end > NSEC_PER_SEC) {
+				ksft_print_msg("the waiter did not block on the lock\n");
+				bad = 1;
+				break;
+			}
+			sleep_ns(NSEC_PER_MSEC);
+		}
+		spin_ns(15 * NSEC_PER_MSEC);
+	} else if (ob_throttled) {
+		spin_ns(15 * NSEC_PER_MSEC);
+	} else {
+		end = ob_t0 + 40 * NSEC_PER_MSEC;
+		ts.tv_sec = end / NSEC_PER_SEC;
+		ts.tv_nsec = end % NSEC_PER_SEC;
+		while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL) == EINTR)
+			;
+	}
+	drop_pi_lock();
+	if (set_other(0))
+		ksft_print_msg("the owner cannot leave SCHED_DEADLINE\n");
+	return bad ? (void *)1 : NULL;
+}
+
+/*
+ * Run as the waiter W of owner_boost_case(). Wait for ob_go. Then
+ * become a deadline task of 5ms every 300ms, or of 2ms every 10ms with
+ * OB_RIVAL, and take pi_lock. Store in ob_got_ms the time at which W gets
+ * it. Return NULL, or 1 on an error.
+ */
+static void *ob_waiter(void *arg)
+{
+	int err;
+
+	ob_w_tid = gettid_();
+	sem_wait_sig(&ob_go);
+	if (ob_kind == OB_RIVAL)
+		err = set_deadline(0, 2 * NSEC_PER_MSEC, 10 * NSEC_PER_MSEC);
+	else
+		err = set_deadline(0, 5 * NSEC_PER_MSEC, 3 * PERIOD);
+	if (err) {
+		ksft_print_msg("the waiter refused as a deadline task: %s\n",
+			       strerror(-err));
+		if (ob_kind == OB_RIVAL)
+			sem_post(&ob_rival_go);	/* release the rival */
+		return (void *)1;
+	}
+	if (ob_kind == OB_RIVAL)
+		sem_post(&ob_rival_go);
+	ob_w_locking = 1;
+	if (take_pi_lock()) {
+		set_other(0);
+		return (void *)1;
+	}
+	ob_got_ms = (now_ns() - ob_t0) / NSEC_PER_MSEC;
+	drop_pi_lock();
+	if (set_other(0))
+		ksft_print_msg("the waiter cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Run as the rival C of pi_owner_throttled_rival(). Become a deadline
+ * task of 40ms in 60ms, every 100ms. Wait until W is about to block,
+ * then sleep until 13ms after O's start, and spin 40ms of CPU time.
+ * Return NULL, or 1 on an error.
+ */
+static void *ob_rival(void *arg)
+{
+	struct timespec ts;
+	uint64_t end;
+	int err;
+
+	err = set_constrained(0, 40 * NSEC_PER_MSEC, 60 * NSEC_PER_MSEC, PERIOD);
+	sem_post(&ob_rival_ready);	/* W may become a deadline task now */
+	if (err) {
+		ksft_print_msg("the rival refused as a deadline task: %s\n",
+			       strerror(-err));
+		return (void *)1;
+	}
+	sem_wait_sig(&ob_rival_go);
+	end = ob_t0 + 13 * NSEC_PER_MSEC;
+	ts.tv_sec = end / NSEC_PER_SEC;
+	ts.tv_nsec = end % NSEC_PER_SEC;
+	while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL) == EINTR)
+		;
+	spin_ns(40 * NSEC_PER_MSEC);
+	if (set_other(0))
+		ksft_print_msg("the rival cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Run an owner_boost case of @kind: ob_owner() and ob_waiter(), and
+ * ob_rival() with OB_RIVAL. W must get pi_lock within @limit_ms of O's
+ * start.
+ */
+static int owner_boost_case(int kind, int limit_ms)
+{
+	void *o_ret = NULL, *w_ret = NULL, *c_ret = NULL;
+	int throttled = kind != OB_GAP && kind != OB_LATE_GAP;
+	int ret = KSFT_FAIL, rival_late = 0;
+	pthread_t o, w, c;
+
+	if (pi_init())
+		return KSFT_SKIP;
+	if (kind == OB_LONG) {
+		int had = klog_has(DL_LAG_MSG);
+
+		if (had) {
+			ksft_print_msg(had < 0 ? "the kernel log cannot be read\n" :
+				       "the lag message was logged before this case\n");
+			pi_fini();
+			return KSFT_SKIP;
+		}
+	}
+	if (sem_init(&ob_locked, 0, 0) || sem_init(&ob_go, 0, 0) ||
+	    sem_init(&ob_rival_go, 0, 0) || sem_init(&ob_rival_ready, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		pi_fini();
+		return KSFT_FAIL;
+	}
+	ob_throttled = throttled;
+	ob_kind = kind;
+	ob_got_ms = -1;
+	ob_w_locking = 0;
+	if (pthread_create(&w, NULL, ob_waiter, NULL)) {
+		ksft_print_msg("the waiter thread could not start\n");
+		goto out;
+	}
+	if (pthread_create(&o, NULL, ob_owner, NULL)) {
+		ksft_print_msg("the owner thread could not start\n");
+		sem_post(&ob_go);
+		join(w);
+		goto out;
+	}
+	/* O holds pi_lock, and runs until it is throttled or asleep. */
+	if (sem_wait_for(&ob_locked, 5000)) {
+		sem_post(&ob_go);
+		join(o);
+		join(w);
+		goto out;
+	}
+	if (kind == OB_GAP)
+		sleep_ns(30 * NSEC_PER_MSEC);	/* O sleeps past its deadline */
+	if (kind == OB_RIVAL && pthread_create(&c, NULL, ob_rival, NULL)) {
+		ksft_print_msg("the rival thread could not start\n");
+		kind = OB_THROTTLED;
+		c_ret = (void *)1;
+	}
+	/*
+	 * Let W run only once C is a deadline task. Otherwise W could get
+	 * the lock before C competes with O, and a broken kernel would pass.
+	 */
+	if (kind == OB_RIVAL && sem_wait_for(&ob_rival_ready, 5000))
+		rival_late = 1;
+	sem_post(&ob_go);
+	pthread_join(o, &o_ret);
+	pthread_join(w, &w_ret);
+	if (kind == OB_RIVAL)
+		pthread_join(c, &c_ret);
+	if (rival_late) {
+		ksft_print_msg("the rival did not become a deadline task\n");
+		goto out;
+	}
+	if (o_ret || w_ret || c_ret || ob_got_ms < 0)
+		goto out;	/* the thread said why */
+	if (ob_got_ms >= limit_ms) {
+		ksft_print_msg("the waiter got the lock at %lld ms, not before %d\n",
+			       (long long)ob_got_ms, limit_ms);
+		goto out;
+	}
+	if (kind == OB_LONG && klog_has(DL_LAG_MSG) == 1) {
+		ksft_print_msg("the deboost logged \"%s\"\n", DL_LAG_MSG);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	/* In the gap cases, wait for the release of the bandwidth of O. */
+	if (!throttled)
+		wait_third_period(ob_t0);
+	sem_destroy(&ob_locked);
+	sem_destroy(&ob_go);
+	sem_destroy(&ob_rival_go);
+	sem_destroy(&ob_rival_ready);
+	pi_fini();
+	return ret;
+}
+
+/*
+ * A deadline waiter blocks on a lock whose owner sleeps past its deadline:
+ * 1. O becomes a deadline task of 10ms in 20ms, every 500ms, at 0ms. It
+ *    takes pi_lock and sleeps until 40ms.
+ * 2. At 30ms, W becomes a deadline task of 5ms every 300ms and blocks on
+ *    pi_lock. O's deadline, 20ms, is the earlier one.
+ * 3. O wakes up at 40ms, between its deadline and its next period, at
+ *    500ms. The wakeup would throttle it until then.
+ *
+ * W must boost O: O cannot run on its own reservation. O then runs at
+ * 40ms and unlocks. The case fails if W gets pi_lock at 200ms or later.
+ */
+static int pi_owner_asleep_in_gap(void)
+{
+	return owner_boost_case(OB_GAP, 200);
+}
+
+/*
+ * A deadline waiter blocks on a lock whose owner ran out of runtime:
+ * 1. O becomes a deadline task of 10ms every 100ms, at 0ms. It takes
+ *    pi_lock and spins 15ms of CPU time. It is throttled at 10ms, until
+ *    100ms.
+ * 2. W then becomes a deadline task of 5ms every 300ms and blocks on
+ *    pi_lock. O's deadline, 100ms, is the earlier one.
+ *
+ * W must boost O: O cannot run on its own reservation. O then runs its
+ * last 5ms on W's runtime and unlocks. The case fails if W gets pi_lock
+ * at 60ms or later.
+ */
+static int pi_owner_throttled(void)
+{
+	return owner_boost_case(OB_THROTTLED, 60);
+}
+
+/*
+ * A deadline waiter blocks on a lock whose owner can still run on its own
+ * reservation, and the owner then runs out of runtime:
+ * 1. O becomes a deadline task of 10ms every 100ms, at 0ms. It takes
+ *    pi_lock, and sleeps until W blocks on it.
+ * 2. W becomes a deadline task of 5ms every 300ms and blocks on pi_lock.
+ *    O's deadline, 100ms, is the earlier one: W does not boost O.
+ * 3. O spins 15ms of CPU time. It runs out of runtime after 10ms, with
+ *    pi_lock.
+ *
+ * W must boost O then: O cannot run on its own reservation until 100ms.
+ * O then runs its last 5ms on W's runtime and unlocks. The case fails if
+ * W gets pi_lock at 60ms or later.
+ */
+static int pi_owner_runs_out_later(void)
+{
+	return owner_boost_case(OB_LATE_THROTTLE, 60);
+}
+
+/*
+ * A deadline waiter blocks on a lock whose owner sleeps before its
+ * deadline:
+ * 1. O becomes a deadline task of 10ms in 20ms, every 500ms, at 0ms. It
+ *    takes pi_lock and sleeps until 40ms.
+ * 2. W becomes a deadline task of 5ms every 300ms and blocks on pi_lock,
+ *    before 20ms. O's deadline, 20ms, is the earlier one: W does not
+ *    boost O.
+ * 3. O wakes up at 40ms, between its deadline and its next period, at
+ *    500ms. The wakeup would throttle it until then.
+ *
+ * W must boost O at that wakeup. O then runs at 40ms and unlocks. The
+ * case fails if W gets pi_lock at 200ms or later.
+ */
+static int pi_owner_wakes_in_gap_later(void)
+{
+	return owner_boost_case(OB_LATE_GAP, 200);
+}
+
+static _Atomic unsigned long long ho_t0;
+static _Atomic long long ho_w_got_ms;
+static _Atomic pid_t ho_o_tid, ho_w_tid;
+static atomic_int ho_o_locking, ho_w_locking, ho_w_queued;
+
+/*
+ * Run as the owner O of pi_owner_handed_off(). Become a deadline task of
+ * 10ms every 100ms, and take pi_lock, which A holds. Once O has it, set
+ * ho_w_queued if W still waits for it. Spin 15ms of CPU time and unlock.
+ * Return NULL, or 1 on an error.
+ */
+static void *ho_owner(void *arg)
+{
+	int err;
+
+	ho_o_tid = gettid_();
+	err = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+	ho_t0 = now_ns();
+	if (err) {
+		ksft_print_msg("the owner refused as a deadline task: %s\n",
+			       strerror(-err));
+		return (void *)1;
+	}
+	ho_o_locking = 1;
+	if (take_pi_lock()) {
+		set_other(0);
+		return (void *)1;
+	}
+	ho_w_queued = ho_w_got_ms < 0 && proc_state_of(ho_w_tid) == 'S';
+	spin_ns(15 * NSEC_PER_MSEC);
+	drop_pi_lock();
+	if (set_other(0))
+		ksft_print_msg("the owner cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Run as the waiter W of pi_owner_handed_off(). Become a deadline task of
+ * 5ms every 300ms and take pi_lock. Store in ho_w_got_ms the time at
+ * which W gets it. Return NULL, or 1 on an error.
+ */
+static void *ho_waiter(void *arg)
+{
+	int err;
+
+	ho_w_tid = gettid_();
+	err = set_deadline(0, 5 * NSEC_PER_MSEC, 3 * PERIOD);
+	if (err) {
+		ksft_print_msg("the waiter refused as a deadline task: %s\n",
+			       strerror(-err));
+		return (void *)1;
+	}
+	ho_w_locking = 1;
+	if (take_pi_lock()) {
+		set_other(0);
+		return (void *)1;
+	}
+	ho_w_got_ms = (now_ns() - ho_t0) / NSEC_PER_MSEC;
+	drop_pi_lock();
+	if (set_other(0))
+		ksft_print_msg("the waiter cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * A variant of pi_owner_runs_out_later(): the owner gets the lock by a
+ * hand-off, with the waiter already queued on it. A, the main thread of
+ * the case, is a SCHED_OTHER task:
+ * 1. A takes pi_lock.
+ * 2. O becomes a deadline task of 10ms every 100ms, at 0ms. It blocks on
+ *    pi_lock.
+ * 3. W becomes a deadline task of 5ms every 300ms. It blocks on pi_lock.
+ * 4. A unlocks. O's deadline, about 100ms, is the earlier one. So O gets
+ *    pi_lock, and W stays queued on it. O can still run on its own
+ *    reservation, so W does not boost it.
+ * 5. O spins 15ms of CPU time. It runs out of runtime after 10ms, with
+ *    pi_lock.
+ *
+ * W must boost O then: O cannot run on its own reservation until about
+ * 100ms. W blocked on pi_lock before O owned it. So the boost must find W
+ * among the waiters that O got with the lock. O then runs its last 5ms on
+ * W's runtime and unlocks. The case fails if W does not wait for pi_lock
+ * when O gets it, or if W gets pi_lock at 60ms or later.
+ */
+static int pi_owner_handed_off(void)
+{
+	void *o_ret = NULL, *w_ret = NULL;
+	int ret = KSFT_FAIL, w_blocked;
+	pthread_t o, w;
+
+	if (pi_init())
+		return KSFT_SKIP;
+	ho_o_tid = 0;
+	ho_w_tid = 0;
+	ho_o_locking = 0;
+	ho_w_locking = 0;
+	ho_w_queued = 0;
+	ho_w_got_ms = -1;
+	if (take_pi_lock())
+		goto out;
+	w_blocked = 1;
+	if (pthread_create(&o, NULL, ho_owner, NULL)) {
+		ksft_print_msg("the owner thread could not start\n");
+		drop_pi_lock();
+		goto out;
+	}
+	if (wait_for(1000, ho_o_locking && proc_state_of(ho_o_tid) == 'S')) {
+		ksft_print_msg("the owner did not block on the lock\n");
+		drop_pi_lock();
+		join(o);
+		goto out;
+	}
+	if (pthread_create(&w, NULL, ho_waiter, NULL)) {
+		ksft_print_msg("the waiter thread could not start\n");
+		drop_pi_lock();
+		join(o);
+		goto out;
+	}
+	if (wait_for(1000, ho_w_locking && proc_state_of(ho_w_tid) == 'S')) {
+		ksft_print_msg("the waiter did not block on the lock\n");
+		w_blocked = 0;
+	}
+	drop_pi_lock();
+	pthread_join(o, &o_ret);
+	pthread_join(w, &w_ret);
+	if (!w_blocked || o_ret || w_ret || ho_w_got_ms < 0)
+		goto out;	/* the thread said why */
+	if (!ho_w_queued) {
+		ksft_print_msg("the waiter did not wait when the owner got the lock\n");
+		goto out;
+	}
+	if (ho_w_got_ms >= 60) {
+		ksft_print_msg("the waiter got the lock at %lld ms, not before 60\n",
+			       (long long)ho_w_got_ms);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	pi_fini();
+	return ret;
+}
+
+/*
+ * The owner of pi_owner_throttled() changes its parameters while boosted:
+ * 1. As in pi_owner_throttled(), O is throttled at 10ms, and W boosts it.
+ * 2. After 12ms of CPU time, O changes itself to 9ms every 100ms. Then it
+ *    changes W to 5ms every 310ms. This change of W walks the chain to O.
+ *    O has new parameters, so rt_mutex_setprio() deboosts O before it
+ *    compares O with W.
+ *
+ * O has used up its own runtime until 100ms, so W must boost it again.
+ * O then runs its last 3ms and unlocks. The case fails if W gets pi_lock
+ * at 60ms or later.
+ */
+static int pi_owner_held_new_params(void)
+{
+	return owner_boost_case(OB_NEW_PARAMS, 60);
+}
+
+/*
+ * A deadline task C competes with the boosted owner of
+ * pi_owner_throttled():
+ * 1. O becomes a deadline task of 10ms every 100ms, at 0ms. Its deadline
+ *    is 100ms. It takes pi_lock and spins 15ms of CPU time. It is
+ *    throttled at 10ms.
+ * 2. W then becomes a deadline task of 2ms every 10ms, and blocks on
+ *    pi_lock. Its deadline is about 20ms. W boosts O.
+ * 3. C becomes a deadline task of 40ms in 60ms, every 100ms. It wakes up
+ *    at 13ms, with a deadline of about 70ms, and spins 40ms.
+ *
+ * Boosted, O must run on W's deadlines, before C's. O then runs its last
+ * 5ms and unlocks. Refilled from its own deadline, O would get a deadline
+ * of 110ms. That is after C's, so O would wait for C. The case fails if W
+ * gets pi_lock at 35ms or later.
+ */
+static int pi_owner_throttled_rival(void)
+{
+	return owner_boost_case(OB_RIVAL, 35);
+}
+
+/*
+ * The owner of pi_owner_throttled() stays boosted past its own next
+ * period:
+ * 1. As in pi_owner_throttled(), O is throttled at 10ms, and W boosts it.
+ * 2. After 12ms of CPU time, O sleeps until 250ms with the lock. Its own
+ *    period ends at 100ms, during that sleep.
+ * 3. O unlocks at 250ms.
+ *
+ * The deboost must start a period of O's own. Putting back the period
+ * that ended at 100ms would make the next refill print "sched: DL
+ * replenish lagged too much". The case fails if that message is logged,
+ * or if W gets pi_lock at 400ms or later. It skips if the message was
+ * logged before: the kernel prints it once.
+ */
+static int pi_owner_held_long(void)
+{
+	return owner_boost_case(OB_LONG, 400);
+}
+
+/*
+ * The threads of reboost_loop_case(): rb_owner() for each owner, rb_waiter()
+ * and rb_victim(). Each owner holds its own lock in rb_lock[].
+ */
+#define RB_OWNERS	2	/* the most owners of a case */
+#define RB_JOBS		20	/* periods of the victim */
+#define RB_RUNTIME	(35 * NSEC_PER_MSEC)	/* of the victim */
+#define RB_PERIOD	(50 * NSEC_PER_MSEC)	/* of the victim */
+
+static pthread_mutex_t rb_lock[RB_OWNERS];
+static sem_t rb_locked, rb_ready, rb_go, rb_go_w;
+static atomic_int rb_stop, rb_release;
+static uint64_t rb_victim_ns, rb_waits;
+
+/*
+ * Run as an owner of reboost_loop_case(). Become a deadline task of 1ms
+ * every 3s, take rb_lock[@arg] and post rb_locked. Spin until rb_release
+ * is set, then unlock. Return NULL, or 1 on an error.
+ */
+static void *rb_owner(void *arg)
+{
+	long i = (long)arg;
+	int err = set_deadline(0, NSEC_PER_MSEC, 30 * PERIOD);
+
+	if (err) {
+		ksft_print_msg("an owner refused as a deadline task: %s\n",
+			       strerror(-err));
+		sem_post(&rb_locked);
+		return (void *)1;
+	}
+	err = pthread_mutex_lock(&rb_lock[i]);
+	sem_post(&rb_locked);
+	if (err) {
+		ksft_print_msg("an owner cannot take its lock: %s\n", strerror(err));
+		set_other(0);
+		return (void *)1;
+	}
+	while (!atomic_load(&rb_release))
+		;
+	err = pthread_mutex_unlock(&rb_lock[i]);
+	if (err)
+		ksft_print_msg("an owner cannot unlock: %s\n", strerror(err));
+	if (set_other(0))
+		ksft_print_msg("an owner cannot leave SCHED_DEADLINE\n");
+	return err ? (void *)1 : NULL;
+}
+
+/*
+ * Run as the waiter of reboost_loop_case(). The low byte of @arg is the
+ * number of owners. Become a deadline task of 1ms every 10ms, post
+ * rb_ready and wait for rb_go_w. Until rb_stop is set, wait 1ms for each
+ * lock in turn, and count the waits in rb_waits. If @arg >> 8 is not 0,
+ * change the parameters before each wait. They go to 2ms every 20ms and
+ * back to 1ms every 10ms in turn, so the bandwidth stays the same. Each
+ * wait boosts the owner, and must time out. Then set rb_release, and
+ * take each lock without a timeout: its owner runs on the boost and
+ * unlocks. Return NULL, or 1 on an error.
+ */
+static void *rb_waiter(void *arg)
+{
+	int n = (long)arg & 0xff, alt = (long)arg >> 8, i = 0, k = 0, err, bad = 0;
+
+	err = set_deadline(0, NSEC_PER_MSEC, 10 * NSEC_PER_MSEC);
+	if (err) {
+		ksft_print_msg("the waiter refused as a deadline task: %s\n",
+			       strerror(-err));
+		bad = 1;
+	}
+	sem_post(&rb_ready);
+	sem_wait_sig(&rb_go_w);
+	while (!bad && !atomic_load(&rb_stop)) {
+		struct timespec ts;
+
+		if (alt) {
+			k = !k;
+			err = set_deadline(0, (k + 1) * NSEC_PER_MSEC,
+					   (k + 1) * 10 * NSEC_PER_MSEC);
+			if (err) {
+				ksft_print_msg("the waiter cannot change its parameters: %s\n",
+					       strerror(-err));
+				bad = 1;
+				break;
+			}
+		}
+		clock_gettime(CLOCK_REALTIME, &ts);
+		ts.tv_nsec += 1000000L;
+		ts.tv_sec += ts.tv_nsec / 1000000000L;
+		ts.tv_nsec %= 1000000000L;
+		err = pthread_mutex_timedlock(&rb_lock[i], &ts);
+		if (err != ETIMEDOUT) {
+			ksft_print_msg("a wait of 1ms for a lock: %s, not a timeout\n",
+				       err ? strerror(err) : "got it");
+			if (!err)
+				pthread_mutex_unlock(&rb_lock[i]);
+			bad = 1;
+			break;
+		}
+		rb_waits++;
+		i = (i + 1) % n;
+	}
+	atomic_store(&rb_release, 1);
+	for (i = 0; i < n; i++) {
+		err = pthread_mutex_lock(&rb_lock[i]);
+		if (err) {
+			ksft_print_msg("the waiter cannot take a lock: %s\n", strerror(err));
+			bad = 1;
+			continue;
+		}
+		pthread_mutex_unlock(&rb_lock[i]);
+	}
+	if (set_other(0))
+		ksft_print_msg("the waiter cannot leave SCHED_DEADLINE\n");
+	return bad ? (void *)1 : NULL;
+}
+
+/*
+ * Run as the victim of reboost_loop_case(). Become a deadline task of
+ * RB_RUNTIME every RB_PERIOD, post rb_ready and wait for rb_go. Then
+ * start the waiter with rb_go_w. In each of RB_JOBS periods, spin until
+ * this thread has run RB_RUNTIME in the period or the period ends. Then
+ * sleep until the next period. Store the CPU time it got in rb_victim_ns,
+ * and set rb_stop. Return NULL, or 1 on an error.
+ */
+static void *rb_victim(void *arg)
+{
+	uint64_t next, cpu;
+	int err, j;
+
+	err = set_deadline(0, RB_RUNTIME, RB_PERIOD);
+	if (err) {
+		ksft_print_msg("the victim refused as a deadline task: %s\n",
+			       strerror(-err));
+		atomic_store(&rb_stop, 1);
+		sem_post(&rb_ready);
+		sem_post(&rb_go_w);
+		return (void *)1;
+	}
+	sem_post(&rb_ready);
+	sem_wait_sig(&rb_go);
+	cpu = thread_time_ns();
+	next = now_ns();
+	sem_post(&rb_go_w);
+	for (j = 0; j < RB_JOBS; j++) {
+		uint64_t job = thread_time_ns();
+		struct timespec ts;
+
+		next += RB_PERIOD;
+		while (thread_time_ns() - job < RB_RUNTIME && now_ns() < next)
+			;
+		ts.tv_sec = next / NSEC_PER_SEC;
+		ts.tv_nsec = next % NSEC_PER_SEC;
+		while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL) == EINTR)
+			;
+	}
+	rb_victim_ns = thread_time_ns() - cpu;
+	atomic_store(&rb_stop, 1);
+	if (set_other(0))
+		ksft_print_msg("the victim cannot leave SCHED_DEADLINE\n");
+	return NULL;
+}
+
+/*
+ * Run the scenario of pi_owner_reboost_loop() with @n owners: start
+ * rb_owner() for each, then rb_waiter() and rb_victim(). If @alt, the
+ * waiter changes its period before each wait. Fail if the waiter waits
+ * fewer than 100 times, or if the victim gets less than 95% of its
+ * runtime.
+ */
+static int reboost_loop_case(int n, int alt)
+{
+	uint64_t need = RB_JOBS * RB_RUNTIME;
+	void *r, *bad = NULL;
+	pthread_mutexattr_t a;
+	pthread_t o[RB_OWNERS], w, v;
+	int i, started = 0, inited = 0, ret = KSFT_FAIL;
+
+	if (pthread_mutexattr_init(&a))
+		return KSFT_SKIP;
+	if (pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT)) {
+		pthread_mutexattr_destroy(&a);
+		ksft_print_msg("no priority inheritance mutex\n");
+		return KSFT_SKIP;
+	}
+	for (; inited < n; inited++)
+		if (pthread_mutex_init(&rb_lock[inited], &a))
+			break;
+	pthread_mutexattr_destroy(&a);
+	if (inited < n || sem_init(&rb_locked, 0, 0) || sem_init(&rb_ready, 0, 0) ||
+	    sem_init(&rb_go, 0, 0) || sem_init(&rb_go_w, 0, 0)) {
+		ksft_print_msg("the locks or semaphores cannot be set up\n");
+		goto out_locks;
+	}
+	atomic_store(&rb_stop, 0);
+	atomic_store(&rb_release, 0);
+	rb_victim_ns = 0;
+	rb_waits = 0;
+	for (; started < n; started++) {
+		if (pthread_create(&o[started], NULL, rb_owner, (void *)(long)started)) {
+			ksft_print_msg("an owner thread could not start\n");
+			break;
+		}
+	}
+	for (i = 0; i < started; i++)
+		if (sem_wait_for(&rb_locked, 5000))
+			break;
+	if (started < n || i < started)
+		goto out_owners;
+	/* Each owner holds its lock, and is throttled after 1ms. */
+	sleep_ns(20 * NSEC_PER_MSEC);
+	if (pthread_create(&w, NULL, rb_waiter, (void *)(long)(n | alt << 8))) {
+		ksft_print_msg("the waiter thread could not start\n");
+		goto out_owners;
+	}
+	if (pthread_create(&v, NULL, rb_victim, NULL)) {
+		ksft_print_msg("the victim thread could not start\n");
+		atomic_store(&rb_stop, 1);
+		sem_post(&rb_go_w);
+		pthread_join(w, &r);
+		goto out_owners;
+	}
+	/*
+	 * Wait until the waiter and the victim are deadline tasks. Then start
+	 * the victim, which starts the waiter. This thread is not a deadline
+	 * task. If it posted to both, the boosted owner could keep it off the
+	 * CPU between the two posts.
+	 */
+	if (sem_wait_for(&rb_ready, 5000) || sem_wait_for(&rb_ready, 5000))
+		atomic_store(&rb_stop, 1);
+	sem_post(&rb_go);
+	pthread_join(v, &r);
+	bad = r;
+	pthread_join(w, &r);
+	bad = bad ? bad : r;
+	for (i = 0; i < started; i++) {
+		pthread_join(o[i], &r);
+		bad = bad ? bad : r;
+	}
+	started = 0;
+	if (bad)
+		goto out;	/* the thread said why */
+	if (rb_waits < 100) {
+		ksft_print_msg("the waiter waited only %llu times\n",
+			       (unsigned long long)rb_waits);
+		goto out;
+	}
+	if (rb_victim_ns * 100 < need * 95) {
+		ksft_print_msg("the victim ran %llu of its %llu ms, after %llu waits\n",
+			       (unsigned long long)(rb_victim_ns / NSEC_PER_MSEC),
+			       (unsigned long long)(need / NSEC_PER_MSEC),
+			       (unsigned long long)rb_waits);
+		goto out;
+	}
+	ret = KSFT_PASS;
+	goto out;
+out_owners:
+	/*
+	 * A throttled owner runs again at its next period, within 3s, and
+	 * sees rb_release.
+	 */
+	atomic_store(&rb_stop, 1);
+	atomic_store(&rb_release, 1);
+	for (i = 0; i < started; i++)
+		join(o[i]);
+out:
+	sem_destroy(&rb_locked);
+	sem_destroy(&rb_ready);
+	sem_destroy(&rb_go);
+	sem_destroy(&rb_go_w);
+out_locks:
+	while (inited--)
+		pthread_mutex_destroy(&rb_lock[inited]);
+	return ret;
+}
+
+/*
+ * A waiter boosts a throttled owner over and over:
+ * 1. O becomes a deadline task of 1ms every 3s. It takes a lock and
+ *    spins. It is throttled after 1ms, until its next period.
+ * 2. 20ms later, W becomes a deadline task of 1ms every 10ms. It waits
+ *    for the lock again and again, until V is done. Each wait boosts O
+ *    and times out after 1ms.
+ * 3. At the same time, V becomes a deadline task of 35ms every 50ms. It
+ *    spins 35ms in each of 20 periods, for 1s in all.
+ *
+ * O runs only while W boosts it. It must get at most W's runtime in each
+ * of W's periods: 10% of the CPU. That fits with V's 70%. If each boost
+ * started a new period of W for O, O would get 1ms at every wait, with a
+ * deadline 10ms away. It would then run at every boost, before V. The
+ * case fails if V runs less than 95% of its 700ms, or if W waits fewer
+ * than 100 times.
+ */
+static int pi_owner_reboost_loop(void)
+{
+	return reboost_loop_case(1, 0);
+}
+
+/*
+ * As pi_owner_reboost_loop(), with two owners, each holding its own lock.
+ * W waits for the two locks in turn. The limit applies to each owner
+ * separately: each can get W's runtime in each of W's periods. Together
+ * they can get 20% of the CPU, which still fits with V's 70%. The case
+ * fails as pi_owner_reboost_loop() does.
+ */
+static int pi_owners_reboost_loop(void)
+{
+	return reboost_loop_case(2, 0);
+}
+
+/*
+ * As pi_owner_reboost_loop(), but W switches between 1ms every 10ms and
+ * 2ms every 20ms before each wait. So each boost comes from a donor with
+ * another period than the last one. The donor period that O kept from
+ * the last boost must still count. If each boost started a new period, O
+ * would get a whole runtime of W at every wait. The case fails as
+ * pi_owner_reboost_loop() does.
+ */
+static int pi_owner_reboost_periods(void)
+{
+	return reboost_loop_case(1, 1);
+}
+
+static _Atomic unsigned long long sw_t0, sw_a_ns;
+static atomic_int sw_bad, sw_b_err, sw_a_tid;
+
+/* Sleep until @t, in ns of CLOCK_MONOTONIC. */
+static void sw_sleep_until(uint64_t t)
+{
+	struct timespec ts = { .tv_sec = t / NSEC_PER_SEC, .tv_nsec = t % NSEC_PER_SEC };
+
+	while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL) == EINTR)
+		;
+}
+
+/*
+ * Run as the owner O of pi_owner_swap_donor(). Its comment has the steps.
+ * Return NULL, or 1 on an error.
+ */
+static void *sw_owner(void *arg)
+{
+	if (set_constrained(0, NSEC_PER_MSEC, 5 * NSEC_PER_MSEC, 30 * PERIOD) ||
+	    take_pi_lock()) {
+		sw_bad = 1;
+		sem_post(&owner_ready);
+		return (void *)1;
+	}
+	sem_post(&owner_ready);
+	sw_sleep_until(sw_t0 + 7 * NSEC_PER_MSEC);
+	drop_pi_lock();
+	set_other(0);
+	return NULL;
+}
+
+/* Run as the waiter A: 1ms every 1s, wait for pi_lock with no timeout. */
+static void *sw_waiter_a(void *arg)
+{
+	int err;
+
+	sw_a_tid = gettid_();
+	if (set_deadline(0, NSEC_PER_MSEC, 10 * PERIOD)) {
+		sw_bad = 1;
+		return (void *)1;
+	}
+	sw_sleep_until(sw_t0 - 15 * NSEC_PER_MSEC);
+	err = pthread_mutex_lock(&pi_lock);
+	sw_a_ns = now_ns();
+	if (!err)
+		pthread_mutex_unlock(&pi_lock);
+	set_other(0);
+	return err ? (void *)1 : NULL;
+}
+
+/* Run as the waiter B: 1ms every 10ms, wait 30ms for pi_lock. */
+static void *sw_waiter_b(void *arg)
+{
+	struct timespec ts;
+	int err;
+
+	if (set_deadline(0, NSEC_PER_MSEC, 10 * NSEC_PER_MSEC)) {
+		sw_bad = 1;
+		return (void *)1;
+	}
+	sw_sleep_until(sw_t0 + 5 * NSEC_PER_MSEC);
+	clock_gettime(CLOCK_REALTIME, &ts);
+	ts.tv_nsec += 30 * 1000000L;
+	ts.tv_sec += ts.tv_nsec / 1000000000L;
+	ts.tv_nsec %= 1000000000L;
+	err = pthread_mutex_timedlock(&pi_lock, &ts);
+	sw_b_err = err;
+	if (!err)
+		pthread_mutex_unlock(&pi_lock);
+	set_other(0);
+	return NULL;
+}
+
+/* Run as M: 1ms every 10ms, make A 1ms every 10ms at sw_t0 + 5ms. */
+static void *sw_changer(void *arg)
+{
+	if (set_deadline(0, NSEC_PER_MSEC, 10 * NSEC_PER_MSEC)) {
+		sw_bad = 1;
+		return (void *)1;
+	}
+	sw_sleep_until(sw_t0 + 5 * NSEC_PER_MSEC);
+	if (set_deadline(sw_a_tid, NSEC_PER_MSEC, 10 * NSEC_PER_MSEC)) {
+		ksft_print_msg("M cannot change A\n");
+		sw_bad = 1;
+	}
+	set_other(0);
+	return NULL;
+}
+
+/* Run as the victim V: 65ms every 100ms, busy from sw_t0 - 100ms on. */
+static void *sw_victim(void *arg)
+{
+	uint64_t next;
+	int j;
+
+	if (set_deadline(0, 65 * NSEC_PER_MSEC, PERIOD)) {
+		sw_bad = 1;
+		return (void *)1;
+	}
+	next = sw_t0 - PERIOD;
+	sw_sleep_until(next);
+	for (j = 0; j < 3; j++) {
+		uint64_t job = thread_time_ns();
+
+		while (thread_time_ns() - job < 65 * NSEC_PER_MSEC &&
+		       now_ns() < next + PERIOD)
+			;
+		next += PERIOD;
+		sw_sleep_until(next);
+	}
+	set_other(0);
+	return NULL;
+}
+
+/*
+ * Run the scenario of pi_owner_swap_donor() if @change is 0, or of
+ * pi_owner_donor_changes() if it is 1. Return a KSFT_ code.
+ */
+static int swap_donor_case(int change)
+{
+	pthread_t o, a, b, v;
+	int ret = KSFT_FAIL;
+
+	if (pi_init())
+		return KSFT_SKIP;
+	sw_bad = 0;
+	sw_b_err = -1;
+	sw_a_ns = 0;
+	sw_t0 = now_ns() + 3 * PERIOD;
+	if (pthread_create(&o, NULL, sw_owner, NULL)) {
+		pi_fini();
+		return KSFT_SKIP;
+	}
+	if (sem_wait_for(&owner_ready, 5000) || sw_bad) {
+		join(o);
+		pi_fini();
+		return KSFT_FAIL;
+	}
+	if (pthread_create(&v, NULL, sw_victim, NULL)) {
+		join(o);
+		pi_fini();
+		return KSFT_SKIP;
+	}
+	if (pthread_create(&a, NULL, sw_waiter_a, NULL) ||
+	    pthread_create(&b, NULL, change ? sw_changer : sw_waiter_b, NULL)) {
+		ksft_print_msg("a thread could not start\n");
+		sw_bad = 1;
+	}
+	join(o);
+	join(a);
+	join(b);
+	join(v);
+	pi_fini();
+	if (sw_bad)
+		ksft_print_msg("a thread was refused as a deadline task\n");
+	else if (!change && sw_b_err)
+		ksft_print_msg("B: %s, not the lock\n",
+			       sw_b_err > 0 ? strerror(sw_b_err) : "no result");
+	else if (change && sw_a_ns > sw_t0 + 35 * NSEC_PER_MSEC)
+		ksft_print_msg("A got the lock %llums after M changed it\n",
+			       (sw_a_ns - sw_t0 - 5 * NSEC_PER_MSEC) / NSEC_PER_MSEC);
+	else
+		ret = KSFT_PASS;
+	return ret;
+}
+
+/*
+ * The top waiter of an owner whose boost is held changes. The threads
+ * share the CPU of P. Times are from t0, 300ms after the case starts. V
+ * keeps the CPU busy from t0 to t0 + 65ms, every 100ms:
+ * 1. At the start, O becomes a deadline task of 1ms every 3s, with a
+ *    deadline of 5ms. It takes pi_lock and sleeps until t0 + 7ms.
+ * 2. A is a deadline task of 1ms every 1s. At t0 - 15ms, while V is idle,
+ *    A waits for pi_lock. O is past its deadline and before its next
+ *    period: it cannot run on its own reservation. A boosts it, and the
+ *    boost is held, on a period of A.
+ * 3. B is a deadline task of 1ms every 10ms. At t0 + 5ms, B waits 30ms
+ *    for pi_lock. B becomes the top waiter and the donor of O.
+ * 4. At t0 + 7ms, O wakes. It must run to unlock pi_lock.
+ * The donor period of O must follow B. Its deadline is then before V's,
+ * and O unlocks at once. On the period of A, O would run only once V is
+ * idle at t0 + 65ms. B would time out before that. The case fails if B
+ * times out.
+ */
+static int pi_owner_swap_donor(void)
+{
+	return swap_donor_case(0);
+}
+
+/*
+ * As pi_owner_swap_donor(), with M in place of B: the donor stays A. M is
+ * a deadline task of 1ms every 10ms. At t0 + 5ms, M changes A to 1ms
+ * every 10ms with sched_setattr(). The donor period of O must follow the
+ * new parameters of A. The case fails if A gets pi_lock more than 30ms
+ * after the change.
+ */
+static int pi_owner_donor_changes(void)
+{
+	return swap_donor_case(1);
+}
+
+static sem_t ota_locked, ota_wgo, ota_wout, ota_owake;
+static atomic_int ota_wlocking;
+static _Atomic pid_t ota_o_tid, ota_w_tid;
+static _Atomic unsigned long long ota_t0;
+
+/*
+ * Run as the owner O of pi_owner_throttled_asleep(). Its comment has the
+ * steps. Return NULL, or 1 on an error.
+ */
+static void *ota_owner(void *arg)
+{
+	uint64_t t0;
+	int err;
+
+	ota_o_tid = gettid_();
+	err = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+	ota_t0 = now_ns();
+	if (err || take_pi_lock()) {
+		if (err)
+			ksft_print_msg("the owner refused as a deadline task: %s\n",
+				       strerror(-err));
+		sem_post(&ota_locked);
+		set_other(0);
+		return (void *)1;
+	}
+	sem_post(&ota_locked);
+	spin_ns(12 * NSEC_PER_MSEC);	/* throttled at 10ms: W boosts it */
+	t0 = now_ns();
+	while (!ota_wlocking || proc_state_of(ota_w_tid) != 'S') {
+		if (now_ns() - t0 > NSEC_PER_SEC) {
+			ksft_print_msg("the waiter did not block on the lock\n");
+			drop_pi_lock();
+			set_other(0);
+			return (void *)1;
+		}
+	}
+	spin_ns(3 * NSEC_PER_MSEC);	/* on W's runtime */
+	sem_wait_sig(&ota_owake);
+	drop_pi_lock();
+	set_other(0);
+	return NULL;
+}
+
+/*
+ * Run as the waiter W of pi_owner_throttled_asleep(). Wait for ota_wgo.
+ * Then become a deadline task of 5ms every 300ms, wait 50ms for pi_lock,
+ * and leave the class. Return NULL if the wait timed out, or 1 otherwise.
+ */
+static void *ota_waiter(void *arg)
+{
+	struct timespec ts;
+	int err;
+
+	ota_w_tid = gettid_();
+	sem_wait_sig(&ota_wgo);
+	err = set_deadline(0, 5 * NSEC_PER_MSEC, 3 * PERIOD);
+	if (err) {
+		ksft_print_msg("the waiter refused as a deadline task: %s\n",
+			       strerror(-err));
+		sem_post(&ota_wout);
+		return (void *)1;
+	}
+	clock_gettime(CLOCK_REALTIME, &ts);
+	ts.tv_nsec += 50 * 1000000L;
+	ts.tv_sec += ts.tv_nsec / 1000000000L;
+	ts.tv_nsec %= 1000000000L;
+	ota_wlocking = 1;
+	err = pthread_mutex_timedlock(&pi_lock, &ts);
+	if (!err)
+		pthread_mutex_unlock(&pi_lock);
+	if (set_other(0))
+		ksft_print_msg("the waiter cannot leave SCHED_DEADLINE\n");
+	sem_post(&ota_wout);
+	if (err != ETIMEDOUT) {
+		ksft_print_msg("the waiter: %s, not a timeout\n",
+			       err ? strerror(err) : "got pi_lock");
+		return (void *)1;
+	}
+	return NULL;
+}
+
+/*
+ * A deboost puts back the reservation of an owner that sleeps. The
+ * threads share the CPU of P:
+ * 1. O becomes a deadline task of 10ms every 100ms, at 0ms. It takes
+ *    pi_lock and spins. It runs out of runtime at 10ms, until 100ms.
+ * 2. W becomes a deadline task of 5ms every 300ms, and waits 50ms for
+ *    pi_lock. O cannot run on its own reservation: W boosts it.
+ * 3. O runs 3ms on W's runtime, then sleeps, boosted.
+ * 4. W times out, at about 60ms, and leaves the class.
+ * 5. The main thread switches O to SCHED_OTHER. At 180ms, it reads
+ *    total_bw.
+ *
+ * O went to sleep with the runtime and the deadline of W's refill. Mixed
+ * with O's own parameters, they put its 0-lag time more than 200ms
+ * ahead. The deboost puts back O's own runtime and deadline. Their 0-lag
+ * time is about 100ms. O's bandwidth must be gone from total_bw at
+ * 180ms.
+ */
+static int pi_owner_throttled_asleep(void)
+{
+	void *o_ret = NULL, *w_ret = NULL;
+	long long base, bw = -1;
+	int err, ret = KSFT_FAIL;
+	pthread_t o, w;
+	uint64_t at;
+
+	if (total_bw_of(top_cpu(1)) < 0) {
+		ksft_print_msg("sched_debug tells of no total_bw\n");
+		return KSFT_SKIP;
+	}
+	if (pi_init())
+		return KSFT_SKIP;
+	if (sem_init(&ota_locked, 0, 0) || sem_init(&ota_wgo, 0, 0) ||
+	    sem_init(&ota_wout, 0, 0) || sem_init(&ota_owake, 0, 0)) {
+		ksft_print_msg("sem_init: %s\n", strerror(errno));
+		pi_fini();
+		return KSFT_SKIP;
+	}
+	ota_wlocking = 0;
+	ota_w_tid = 0;
+	ota_o_tid = 0;
+	base = total_bw_of(top_cpu(1));	/* without O and W */
+	if (pthread_create(&w, NULL, ota_waiter, NULL)) {
+		ksft_print_msg("the waiter thread could not start\n");
+		goto out;
+	}
+	if (pthread_create(&o, NULL, ota_owner, NULL)) {
+		ksft_print_msg("the owner thread could not start\n");
+		sem_post(&ota_wgo);
+		join(w);
+		goto out;
+	}
+	/* The main thread runs once O is throttled. */
+	if (sem_wait_for(&ota_locked, 5000)) {
+		sem_post(&ota_wgo);
+		sem_post(&ota_owake);
+		join(w);
+		join(o);
+		goto out;
+	}
+	sem_post(&ota_wgo);
+	if (sem_wait_for(&ota_wout, 5000)) {
+		ksft_print_msg("the waiter did not time out\n");
+	} else if (wait_for(1000, proc_state_of(ota_o_tid) == 'S')) {
+		ksft_print_msg("the owner is not asleep\n");
+	} else {
+		err = set_other(ota_o_tid);
+		if (err) {
+			ksft_print_msg("the owner cannot leave SCHED_DEADLINE: %s\n",
+				       strerror(-err));
+		} else {
+			at = ota_t0 + 180 * NSEC_PER_MSEC;
+			while (now_ns() < at)
+				sleep_ns(NSEC_PER_MSEC);
+			bw = total_bw_of(top_cpu(1));
+		}
+	}
+	sem_post(&ota_owake);
+	pthread_join(w, &w_ret);
+	pthread_join(o, &o_ret);
+	if (o_ret || w_ret || bw < 0)
+		goto out;	/* a thread said why */
+	if (bw != base) {
+		ksft_print_msg("total_bw %lld at 180ms, %lld expected\n", bw, base);
+		goto out;
+	}
+	ret = KSFT_PASS;
+out:
+	sem_destroy(&ota_locked);
+	sem_destroy(&ota_wgo);
+	sem_destroy(&ota_wout);
+	sem_destroy(&ota_owake);
+	pi_fini();
+	return ret;
+}
+
 static pthread_mutex_t pi_lock2;
 static sem_t holder_go;
 static atomic_int holder_holds, chain_waits, donor_done, x_waits, l2_takes;
@@ -15665,11 +17544,13 @@ static const struct p_case {
 	{ "deboost_out_after_donor_refill", deboost_out_after_donor_refill, MEASURED_IN_P },
 	{ "deboost_out_asleep_after_refill", deboost_out_asleep_after_refill, MEASURED_IN_P },
 	{ "deboost_in_asleep_after_refill", deboost_in_asleep_after_refill, MEASURED_IN_P },
+	{ "deboost_out_new_params", deboost_out_new_params, MEASURED_IN_P },
 	{ "requeue_pi_new_period", requeue_pi_new_period, MEASURED_IN_P },
 	{ "deboost_keeps_own_runtime", deboost_keeps_own_runtime, MEASURED_IN_P },
 	{ "return_running_new_params", return_running_new_params, MEASURED_IN_P },
 	{ "return_asleep_new_params", return_asleep_new_params, MEASURED_IN_P },
 	{ "change_running_new_params", change_running_new_params, MEASURED_IN_P },
+	{ "change_boosted_new_params", change_boosted_new_params, MEASURED_IN_P },
 	{ "change_constrained_new_params", change_constrained_new_params, MEASURED_IN_P },
 	{ "wake_constrained_new_params", wake_constrained_new_params, MEASURED_IN_P },
 	{ "constrained_gap_change_running", constrained_gap_change_running, MEASURED_IN_P },
@@ -15690,6 +17571,22 @@ static const struct p_case {
 	{ "params_flip_no_gain", params_flip_no_gain, MEASURED_IN_P },
 	{ "period_shrunk_no_burst", period_shrunk_no_burst, MEASURED_IN_P },
 	{ "constrained_after_job", constrained_after_job, MEASURED_IN_P },
+	{ "deboost_new_params_reboost", deboost_new_params_reboost, MEASURED_IN_P },
+	{ "deboost_asleep_new_params", deboost_asleep_new_params, MEASURED_IN_P },
+	{ "pi_owner_asleep_in_gap", pi_owner_asleep_in_gap, MEASURED_IN_P },
+	{ "pi_owner_throttled", pi_owner_throttled, MEASURED_IN_P },
+	{ "pi_owner_runs_out_later", pi_owner_runs_out_later, MEASURED_IN_P },
+	{ "pi_owner_wakes_in_gap_later", pi_owner_wakes_in_gap_later, MEASURED_IN_P },
+	{ "pi_owner_handed_off", pi_owner_handed_off, MEASURED_IN_P },
+	{ "pi_owner_throttled_asleep", pi_owner_throttled_asleep, MEASURED_IN_P },
+	{ "pi_owner_held_new_params", pi_owner_held_new_params, MEASURED_IN_P },
+	{ "pi_owner_throttled_rival", pi_owner_throttled_rival, MEASURED_IN_P },
+	{ "pi_owner_held_long", pi_owner_held_long, MEASURED_IN_P },
+	{ "pi_owner_reboost_loop", pi_owner_reboost_loop, MEASURED_IN_P },
+	{ "pi_owners_reboost_loop", pi_owners_reboost_loop, MEASURED_IN_P },
+	{ "pi_owner_reboost_periods", pi_owner_reboost_periods, MEASURED_IN_P },
+	{ "pi_owner_swap_donor", pi_owner_swap_donor, MEASURED_IN_P },
+	{ "pi_owner_donor_changes", pi_owner_donor_changes, MEASURED_IN_P },
 	{ "deboost_blocked_keeps_order", deboost_blocked_keeps_order, MEASURED_IN_P },
 	{ "setattr_blocked_keeps_order", setattr_blocked_keeps_order, MEASURED_IN_P },
 	{ "setattr_blocked_new_period", setattr_blocked_new_period, MEASURED_IN_P },
-- 
2.47.3

