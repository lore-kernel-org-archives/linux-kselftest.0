Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913794;
	b=dQjDWWkA1wEE8DHwjYQfjrQYDkNrTphPn1YSCZ+rqkP+FbcXc9mTjbEopcZPw4gA0/wS
	 4yGYIS1ylU18iEsdvd63pTLqJKEFGo14oomvhdOINVGyy106GKr9s74joeZV+eVYmo9SZ
	 E8GRKRzqCalbwHeRhLckYeJ7kQ+zmx3SIXPibhpkkELIajTE6WRO7o8/hBavCVmCGOlXc
	 4TtAy8X94UPrcw2iUNnQA0matYA3Pstn90YT9ck037/dVXKW+YCI+agt3L9bc+ARUragl
	 KjYS3kHQ+79CbOdBeyMWEawMdmuVDNSeRZ15MOdVl52ejJpk9rXyB9oxxVWbAeRwP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913794;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SpI4svqlLhM+7w4eryPWatNe8WSKa+PWcO7bE/n7vzM=;
	b=ABB2m7FlpF9+gIji7fmfFNLMF0Mld5EeJOMMxB+LdUyE2Bxvu7p0/bI5gd7yJrkHT/tH
	 JGflaTU4Qel22SmzR9FZB4NRsgc/jVdqo4w1NOWFMqBqRFVMfr/bAZoKIht/6TojdGhBJ
	 e2BPPa8Vz5o1ih2tDQcC7pSdSKWGBoMbiFCPMonphF40/ABUZmQoeetellNL95Z2ZBvGV
	 0q/Lt+XyoYhyK9y8rC88uLx6mU/oAPc2quxyHsE59SJHRLadybl2pRmoY6BfSGKrr0U7D
	 axnoDQEfTvi3UBMb0ynK4QwxGb+12gjtC9JhtsdwJdoVrWVg0qlwTWylnr38V3Vp8Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Xdw6RK+I;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C91606A33F;
	Thu, 10 Dec 2026 14:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C91606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Xdw6RK+I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796913792;
	bh=SpI4svqlLhM+7w4eryPWatNe8WSKa+PWcO7bE/n7vzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Xdw6RK+I1/9REWVEH4p61BMTZ9Mox8CyGpsfP5bvQzHExuMz85PJbidvsebA+uQjW
	 Q0mBc3dYmkHC9QsNGb+aDX+k7B7ulqO5jvXyRRJ6zouJiFZDZGPbUMQBLcRXIiffPO
	 +R+dSXbo4jhVeyGyYzYqo4AJG4V4Z1r19s6vZya8ccX5tEkJMNqcVy6Oz+khHRuFat
	 Xppwgc4q+3v1gJdllRZpyJPfrRcj7ZL3zA2EwZQdkTPcH7bTEaGkm9rbkTixD5ukll
	 pblbFGsMN1+HrNhMtjru/mQGHcgg2Npmwx3bEGeifs/7d8Fz0ifWqkBRIWOmvv0nM5
	 NMZCqBtaqYY1Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jlb6S54JzzdW0;
	Thu, 10 Dec 2026 09:43:12 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yafang Shao <laoar.shao@gmail.com>,
	Dengjun Su <dengjun.su@mediatek.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] selftests/sched: Test sysrq-n on a running deadline task
Date: Thu, 10 Dec 2026 09:43:10 -0500
Message-ID: <20261210144311.615876-8-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>
References: <20261210144311.615876-1-mathieu.desnoyers@efficios.com>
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

Before "sched: Keep the exec_start of a running task in
normalize_rt_tasks()", sysrq-n charged a running deadline task as if it
had run since boot. Its 0-lag time then moved far ahead, and the root
domain kept the bandwidth of the task until then.

Add the case sysrq_running_task to deadline_switch_test. A deadline task
of 50ms every 100ms spins. The case writes sysrq-n while the task still
has runtime, so the task is running. With the fix, the task is charged
only the time it ran, and it keeps some runtime. Its deadline is one
period after it entered SCHED_DEADLINE, and its 0-lag time comes before
that deadline. So three periods after sysrq-n, the total_bw of the root
domain must not be above its value before the task entered
SCHED_DEADLINE. It can be below: sysrq-n also takes any other user
deadline task out of the class.

A user would see this held bandwidth as an EBUSY from sched_setattr().
But the task holds only half a CPU, which does not fill the root
domain. So the case reads total_bw from /sys/kernel/debug/sched/debug
instead. It is skipped when it cannot read it.

On tip sched/core without the fix, the case failed in all 9 runs:
total_bw stayed higher by the bandwidth of the task. With the fix, it
passed in all 53 runs.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
This patch conflicts with "selftests/sched: Share the helpers of the
deadline tests", patch 39/39 of "[PATCH v14 00/39] sched/deadline:
bandwidth accounting fixes and selftests". That patch moves report() to
deadline_util.h. Fixup: keep the new code, and drop the local report().

 .../sched/deadline/deadline_switch_test.c     | 223 +++++++++++++++++-
 1 file changed, 220 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_switch_test.c b/tools/testing/selftests/sched/deadline/deadline_switch_test.c
index 40c7c6bafc2b..9fb21caddc01 100644
--- a/tools/testing/selftests/sched/deadline/deadline_switch_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_switch_test.c
@@ -19,6 +19,8 @@
  * - sysrq_running_owner: a deadline waiter boosts a running SCHED_OTHER
  *   owner. sysrq-n clears the waiter's parameters before it ends the
  *   boost. The owner must keep running until then.
+ * - sysrq_running_task: sysrq-n takes a running deadline task out of the
+ *   class. Its bandwidth must leave the root domain by its 0-lag time.
  */
 #define _GNU_SOURCE
 #include <errno.h>
@@ -65,7 +67,7 @@ struct dl_attr {
 /* Written by the child, read by the parent. */
 struct shared {
 	uint64_t stamp;		/* last time the child ran */
-	uint64_t run_start;	/* when it last resumed after a throttle */
+	uint64_t run_start;	/* when it entered the class or last resumed */
 	uint64_t runs;		/* resumptions after a throttle */
 	uint64_t sleeps;	/* sleeps begun */
 };
@@ -1081,6 +1083,220 @@ static int test_sysrq_running_owner(int normalized)
 	return ret;
 }
 
+/*
+ * Read dl_bw->total_bw of @cpu from sched_debug: the bandwidth admitted
+ * in the root domain of @cpu. Return -1 if sched_debug cannot be read or
+ * shows none.
+ */
+static long long total_bw_of(int cpu)
+{
+	char line[256], want[32];
+	FILE *f = fopen("/sys/kernel/debug/sched/debug", "r");
+	long long bw = -1;
+	int in = 0;
+
+	if (!f)
+		return -1;
+	snprintf(want, sizeof(want), "dl_rq[%d]:", cpu);
+	while (fgets(line, sizeof(line), f)) {
+		char *val = strchr(line, ':');
+
+		if (!strncmp(line, want, strlen(want)))
+			in = 1;
+		else if (in && !strncmp(line, "dl_rq[", 6))
+			break;			/* the next CPU's */
+		else if (in && val && strstr(line, ".dl_bw->total_bw") &&
+			 sscanf(val + 1, "%lld", &bw) == 1)
+			break;
+	}
+	fclose(f);
+	return bw;
+}
+
+/*
+ * Return KSFT_PASS if the child @pid has not exited. Otherwise reap it.
+ * Return gone() if it exited, and KSFT_FAIL if waitpid() failed.
+ */
+static int check_alive(pid_t pid)
+{
+	int status;
+	pid_t w;
+
+	do
+		w = waitpid(pid, &status, WNOHANG);
+	while (w < 0 && errno == EINTR);
+	if (!w)
+		return KSFT_PASS;
+	if (w == pid)
+		return gone(status);
+	ksft_print_msg("waitpid %d: %s\n", pid, strerror(errno));
+	reap(pid);
+	return KSFT_FAIL;
+}
+
+#define RUNNING_RUNTIME	(50 * NSEC_PER_MSEC)
+#define RUNNING_PERIOD	(100 * NSEC_PER_MSEC)
+#define RUNNING_ROUNDS	5
+
+/*
+ * In each round, the parent forks a child. The child is a deadline task
+ * of 50ms every 100ms, and spins. The parent writes "n" to sysrq-trigger
+ * 5ms after the child entered SCHED_DEADLINE. A round counts only if the
+ * write comes within 40ms of the entry. The child then still has runtime
+ * left, so it is running. A child on the parent's CPU can keep the parent
+ * from running until it used its 50ms. Such a round does not count.
+ *
+ * sysrq-n switches the child to SCHED_OTHER. Its 0-lag time must then be
+ * at most one period after the write. Three periods later, total_bw must
+ * not be above its value before the child entered SCHED_DEADLINE. It can
+ * be below: sysrq-n also takes any other user deadline task out of the
+ * class. Without "sched: Keep the exec_start of a running task in
+ * normalize_rt_tasks()", total_bw stays higher by the bandwidth of the
+ * child. Another user deadline task which leaves at sysrq-n can hide
+ * that.
+ *
+ * The case is skipped if no round counts. Run it only if sysrq_normalize
+ * passed. @normalized is its result.
+ */
+static int test_sysrq_running_task(int normalized)
+{
+	int fd, i, counted = 0, ret = KSFT_PASS, cpu, counts, policy;
+	long long base, bw;
+	uint64_t t, entry;
+	pid_t pid;
+
+	if (!getenv("DEADLINE_TEST_SYSRQ")) {
+		ksft_print_msg("sysrq-n renices every real-time task: set DEADLINE_TEST_SYSRQ=1\n");
+		return KSFT_SKIP;
+	}
+	if (normalized != KSFT_PASS) {
+		ksft_print_msg("sysrq_normalize did not pass: sched_setattr() may block\n");
+		return KSFT_SKIP;
+	}
+	if (get_nprocs() < 2) {
+		ksft_print_msg("needs 2 CPUs\n");
+		return KSFT_SKIP;
+	}
+	cpu = sched_getcpu();
+	if (cpu < 0 || total_bw_of(cpu) < 0) {
+		ksft_print_msg("sched_debug shows no total_bw\n");
+		return KSFT_SKIP;
+	}
+	/*
+	 * Let the 0-lag times of the earlier cases pass. Their longest period
+	 * is 2s.
+	 */
+	sleep_ns(5 * NSEC_PER_SEC / 2);
+	for (i = 0; i < RUNNING_ROUNDS && ret == KSFT_PASS; i++) {
+		fd = open("/proc/sysrq-trigger", O_WRONLY);
+		if (fd < 0) {
+			ksft_print_msg("/proc/sysrq-trigger: %s\n", strerror(errno));
+			return KSFT_SKIP;
+		}
+		base = total_bw_of(cpu);
+		if (base < 0) {
+			ksft_print_msg("round %d: cannot read total_bw\n", i);
+			close(fd);
+			return KSFT_SKIP;
+		}
+		__atomic_store_n(&sh->run_start, 0, __ATOMIC_RELAXED);
+		pid = fork_child();
+		if (pid < 0) {
+			ksft_print_msg("fork: %s\n", strerror(errno));
+			close(fd);
+			return KSFT_FAIL;
+		}
+		if (!pid) {
+			if (set_deadline(0, RUNNING_RUNTIME, RUNNING_PERIOD))
+				_exit(KSFT_SKIP);
+			__atomic_store_n(&sh->run_start, now_ns(), __ATOMIC_RELEASE);
+			for (;;)
+				__atomic_store_n(&sh->stamp, now_ns(), __ATOMIC_RELAXED);
+		}
+		t = now_ns();
+		while (!(entry = __atomic_load_n(&sh->run_start, __ATOMIC_ACQUIRE))) {
+			ret = check_alive(pid);
+			if (ret != KSFT_PASS) {
+				close(fd);
+				return ret;
+			}
+			if (now_ns() - t > NSEC_PER_SEC) {
+				ksft_print_msg("the task did not enter SCHED_DEADLINE within 1s\n");
+				close(fd);
+				reap(pid);
+				return KSFT_FAIL;
+			}
+		}
+		sleep_until(entry + 5 * NSEC_PER_MSEC);
+		counts = now_ns() - entry < 40 * NSEC_PER_MSEC;
+		if (counts) {
+			/* A child which exited is not running at sysrq-n. */
+			ret = check_alive(pid);
+			if (ret != KSFT_PASS) {
+				close(fd);
+				return ret;
+			}
+			if (write(fd, "n", 1) != 1) {
+				ksft_print_msg("sysrq-n: %s\n", strerror(errno));
+				close(fd);
+				reap(pid);
+				return KSFT_SKIP;
+			}
+			/*
+			 * The parent can be preempted after the 40ms check
+			 * above. A late write can find the child throttled.
+			 * Check the time again: a late round does not count.
+			 */
+			counts = now_ns() - entry < 40 * NSEC_PER_MSEC;
+			policy = sched_getscheduler(pid);
+			if (policy != SCHED_OTHER) {
+				if (policy < 0)
+					ksft_print_msg("round %d: sched_getscheduler: %s\n",
+						       i, strerror(errno));
+				else
+					ksft_print_msg("round %d: policy %d after sysrq-n\n",
+						       i, policy);
+				close(fd);
+				reap(pid);
+				return KSFT_FAIL;
+			}
+		}
+		if (counts) {
+			counted++;
+			sleep_ns(3 * RUNNING_PERIOD);
+			ret = check_alive(pid);
+			if (ret != KSFT_PASS) {
+				close(fd);
+				return ret;
+			}
+			bw = total_bw_of(cpu);
+			if (bw < 0) {
+				ksft_print_msg("round %d: cannot read total_bw\n", i);
+				ret = KSFT_SKIP;
+			} else if (bw > base) {
+				ksft_print_msg("round %d: total_bw %lld, at most %lld expected\n",
+					       i, bw, base);
+				ret = KSFT_FAIL;
+			}
+		}
+		close(fd);
+		reap(pid);
+		/*
+		 * The child of a round which did not count left SCHED_DEADLINE
+		 * at a late sysrq-n or in reap(). The root domain keeps its
+		 * bandwidth until its 0-lag time, at most about one period
+		 * later. Wait for it before the next base.
+		 */
+		if (!counts)
+			sleep_ns(2 * RUNNING_PERIOD);
+	}
+	if (ret == KSFT_PASS && !counted) {
+		ksft_print_msg("no round wrote sysrq-n while the task had runtime\n");
+		return KSFT_SKIP;
+	}
+	return ret;
+}
+
 static void report(const char *name, int ret)
 {
 	if (ret == KSFT_PASS)
@@ -1099,11 +1315,11 @@ int main(void)
 	if (sh == MAP_FAILED)
 		ksft_exit_fail_msg("mmap: %s\n", strerror(errno));
 	ksft_print_header();
-	ksft_set_plan(5);
+	ksft_set_plan(6);
 	/*
 	 * Keep this order. On a kernel with the bugs, asleep_round_trip fills
 	 * the root domain, and sysrq_normalize blocks every later admission.
-	 * So sysrq_boosted_owner runs only if sysrq_normalize passed.
+	 * So the later sysrq cases run only if sysrq_normalize passed.
 	 */
 	report("throttled_round_trip", test_throttled_round_trip());
 	report("asleep_round_trip", test_asleep_round_trip());
@@ -1111,5 +1327,6 @@ int main(void)
 	report("sysrq_normalize", ret);
 	report("sysrq_boosted_owner", test_sysrq_boosted_owner(ret));
 	report("sysrq_running_owner", test_sysrq_running_owner(ret));
+	report("sysrq_running_task", test_sysrq_running_task(ret));
 	ksft_finished();
 }
-- 
2.47.3

