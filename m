Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614213;
	b=km8uRFjBO2ih4s+hEKVgozJwH7bhSYkInhxargj1mblNjQxp1koKIqiW8/t6IiMgUW4e
	 H3ZwFDN+KNiyQhGE/wKpqtG86Zs7RPpFNv8Xhq/fsi6DShBfR5p3lXlSGAkm8l+U96f+P
	 VTp4ytDC0YJeNaVoAzbafCzByXaTw8WbOjTFH4FVbcvEyYIA+EuqyjYAMpcN2VAcQzuLr
	 3BPBesKRMAp3k1iUjeZXXtQ91KETeUxFJuIQZg0kI30jaeRlIfSaLCn0CK4IOX13oE4Un
	 JzlAfMPHgR/DKBSgFf+F+xdCQkDRksVtHJpBO6q294yODR68a8qT0gbvGwMacTHf5GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614213;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TVWdtREJD7Og8i6Sv8bWqFarPS8lGw/1TEJ7AuZ610o=;
	b=0pQjnwqis6Wc2dF2zz9jJgw6+6tJ7kFJ+j3zirNVyLVqsOiqTHtVabwrEzf7okyVov4/
	 ZEf1wWW5gLeTVr7YsXIDtFSYUgKBe+PVeC3y6zz3nIdLqprYSdMK4wVP6mfl9U0YeSuZZ
	 EOODd3jCN0FPamcG+n6muWKuLzT8TIRe6v15hxGfExpMAKOSzA7mbx2Ot8USCfCiaqD5T
	 Jxj/wHwBk5F5Tpqkaz17yj7swdG+Keqyv7B2X8dkT60knP9C7GQruX9jCU/4cfxDoapGj
	 KVPnZBsyg8bcIfQ6JWk6Gchg9+E//UlUALt3gKl7WAHfJcwiinxcCmSdOULJxKxUPlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wtNB4VyY;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9993606A682;
	Fri, 18 Dec 2026 17:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9993606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wtNB4VyY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614211;
	bh=TVWdtREJD7Og8i6Sv8bWqFarPS8lGw/1TEJ7AuZ610o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=wtNB4VyYu7kOGSh5dL9LCgJk0T/UWEu/edVJR/qbGPDAoM2Yp8sJSzYTWpMrQ4TKx
	 ub4XEJT5E6fjoK1MfXI40m7dShHztOkrq/jPXp3wC7JDyJ0M9RMSo48Le4QV0dxpQr
	 VlWXX1nuuGvdiiZWHAfMkDnhJ26vmsSCf3yb40CCtzzp50KBQ74HTpeOVE3hFIysUH
	 AhkqB1MtK9ZBHYmV+E53MlT8kKQI75WlmUGDZtyo7P7WORvsxE7MqJZd1az2qNFDJP
	 lzAW+uSjIYkjNzzM4uSTLdHWSHuzFr8fsZn4PP5NX+4i8dUW1AQVve4RDSCp/H9Msc
	 5Se/kIcxCE8IA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ8353G8zjHW;
	Fri, 18 Dec 2026 12:16:51 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v17 51/51] selftests/sched: Test a cpuset mask that takes out a boosted departed task
Date: Fri, 18 Dec 2026 12:16:43 -0500
Message-ID: <ed3f8ac090a5d7d3489b3c35ee76bb725dd7579a.1797611987.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE keeps its bandwidth counted until its
0-lag time. A deadline waiter on a lock it holds can boost it back into
the deadline class during that time. Its root domain still counts it,
but its policy is not SCHED_DEADLINE. A cpuset check of a mask change
that looks at the policy skips this task.

The new case pi_departed_mask_refused gives the cpuset of such a task a
CPU outside that root domain only. The write must fail with EBUSY, as
in mask_out_refused for a deadline task.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../sched/deadline/deadline_bw_test.c         | 121 +++++++++++++++++-
 1 file changed, 120 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index bf90c96a7340..8ea071e2cbaf 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -51,7 +51,7 @@
  *
  * The test needs root, deadline admission control and 3 housekeeping
  * CPUs. Some cases need 4, one needs 5. Most also need the cgroup v2
- * cpuset controller. Some need debugfs or CPU hotplug. Thirty-two need
+ * cpuset controller. Some need debugfs or CPU hotplug. Thirty-six need
  * isolcpus="domain" at boot. One needs nohz_full.
  */
 #define _GNU_SOURCE
@@ -11052,6 +11052,124 @@ static int hotplug_user_mask_refused(void)
 	return ret;
 }
 
+/*
+ * A boost can bring a task back into the deadline class before its 0-lag
+ * time. Its root domain still counts it, but its policy is not
+ * SCHED_DEADLINE. A cpuset must keep it in that root domain, as for a
+ * deadline task. The CPUs are those of fallback_case(). B is a cpuset of
+ * I1, I2 and H. C, in B, is a cpuset of I1. Neither is a partition. The
+ * owner of shm_lock is a deadline task of 200ms every 2s, allowed on all
+ * CPUs. The housekeeping root domain counts it. It takes the lock, runs
+ * 180ms and sleeps, its 0-lag time about 1.6s ahead. The steps:
+ * 1. Move the owner asleep into C. It has I1 only. The root domain of the
+ *    isolated CPUs counts it now.
+ * 2. Switch the owner to SCHED_OTHER. That root domain keeps its
+ *    bandwidth until the 0-lag time.
+ * 3. A deadline waiter of 5ms every 50ms blocks on shm_lock and boosts
+ *    the owner. The owner is in the deadline class again.
+ * 4. During the boost, give C the CPU H only.
+ * The write must fail with EBUSY, as in mask_out_refused: it would leave
+ * the owner no CPU in the root domain that counts it. total_bw must not
+ * change. Once both tasks are gone, and past the 0-lag time of the owner,
+ * it must be what it was at the start.
+ */
+static int pi_departed_mask_refused(void)
+{
+	long long def0, hk0, bw, wbw;
+	pid_t owner = -1, waiter = -1;
+	int err, ret = KSFT_SKIP;
+	char buf[64];
+
+	if (fallback_cpus(0)) {
+		ksft_print_msg("needs isolcpus=domain: 2 isolated, 2 housekeeping CPUs\n");
+		return KSFT_SKIP;
+	}
+	if (shm_lock_init() || cs_setup())
+		return KSFT_SKIP;
+	snprintf(buf, sizeof(buf), "%d,%d,%d", fb_i1, fb_i2, fb_h);
+	if (cs_make(cs_b, buf) || write_file(cs_b, "cgroup.subtree_control", "+cpuset"))
+		goto out;
+	snprintf(buf, sizeof(buf), "%d", fb_i1);
+	if (cs_make(cs_c, buf) || fallback_totals(&def0, &hk0))
+		goto out;
+	ret = KSFT_FAIL;
+	bw = bw_of(ZOMBIE_RUNTIME, ZOMBIE_PERIOD);
+	wbw = bw_of(5 * NSEC_PER_MSEC, 50 * NSEC_PER_MSEC);
+	mv_state[0] = 0;
+	mv_state[2] = 0;
+	owner = fork_child("the owner of the lock");
+	if (!owner) {
+		cpu_set_t set;
+		int i;
+
+		CPU_ZERO(&set);
+		for (i = 0; i < CPU_SETSIZE; i++)
+			CPU_SET(i, &set);
+		if (sched_setaffinity(0, sizeof(set), &set) ||
+		    pthread_mutex_lock(shm_lock) ||
+		    set_deadline(0, ZOMBIE_RUNTIME, ZOMBIE_PERIOD)) {
+			mv_state[0] = -1;
+			_exit(1);
+		}
+		/* 20ms left: the 0-lag time is 200ms before the deadline. */
+		spin_ns(ZOMBIE_RUNTIME - 20 * NSEC_PER_MSEC);
+		mv_state[0] = 1;
+		for (;;)
+			pause();
+	}
+	if (owner < 0 || child_up("the owner of the lock", 0) ||
+	    wait_for(1000, proc_state_of(owner) == 'S') ||
+	    totals_check("the owner", fb_i2, fb_h, def0, hk0 + bw))
+		goto out;
+	/* The owner is asleep, about 1.6s before its 0-lag time. */
+	err = enter(cs_c, owner);
+	if (err) {
+		ksft_print_msg("a move into C refused: %s\n", strerror(-err));
+		goto out;
+	}
+	if (totals_check("in C", fb_i2, fb_h, def0 + bw, hk0))
+		goto out;
+	if (set_other(owner)) {
+		ksft_print_msg("the owner cannot leave the class\n");
+		goto out;
+	}
+	waiter = lock_waiter();
+	if (waiter < 0)
+		goto out;
+	if (wait_state(&mv_state[2], 1)) {
+		ksft_print_msg("no waiter\n");
+		goto out;
+	}
+	sleep_ns(50 * NSEC_PER_MSEC);	/* blocked, boosting the owner */
+	if (prio_of(owner) != DL_TASK_PRIO) {
+		ksft_print_msg("the waiter never boosted the owner\n");
+		goto out;
+	}
+	if (totals_check("boosted", fb_i2, fb_h, def0 + bw, hk0 + wbw))
+		goto out;
+	snprintf(buf, sizeof(buf), "%d", fb_h);
+	err = write_file(cs_c, "cpuset.cpus", buf);
+	if (err != -EBUSY) {
+		ksft_print_msg("C given CPU %d only: %s, not EBUSY\n", fb_h,
+			       err ? strerror(-err) : "accepted");
+		goto out;
+	}
+	if (prio_of(owner) != DL_TASK_PRIO) {
+		ksft_print_msg("the boost ended before the write\n");
+		goto out;
+	}
+	ret = totals_check("write refused", fb_i2, fb_h, def0 + bw, hk0 + wbw);
+out:
+	reap(waiter);
+	reap(owner);
+	if (owner > 0)
+		sleep_ns(ZOMBIE_PERIOD);	/* past the owner's 0-lag time */
+	if (ret == KSFT_PASS)
+		ret = totals_check("past the 0-lag time", fb_i2, fb_h, def0, hk0);
+	cs_cleanup();
+	return ret;
+}
+
 /*
  * cgroup v2 works out the CPUs of each cpuset from the top down, at an
  * offline too. A cpuset left with no CPU takes all those of its parent.
@@ -15637,6 +15755,7 @@ static const struct hp_case {
 	{ "hotplug_fallback_moved", hotplug_fallback_moved },
 	{ "hotplug_fallback_in_mask", hotplug_fallback_in_mask },
 	{ "mask_out_refused", mask_out_refused, 1 },
+	{ "pi_departed_mask_refused", pi_departed_mask_refused, 1 },
 	{ "hotplug_last_refused", hotplug_last_refused },
 	{ "hotplug_keeps_root_domain", hotplug_keeps_root_domain },
 	{ "partition_takes_refused", partition_takes_refused, 1 },
-- 
2.47.3

