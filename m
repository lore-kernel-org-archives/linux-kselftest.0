Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913794;
	b=10Ak+5iKl1tD4J6lukMCn5MdZZorweflMy/ELwlf7BG30F3Pn5nUYp3EjXQ3wDK2Z9Ff
	 R89wPijof+RZAv11hT6tp7oShu+y5mDlVkq744K6z8oeYGntnqdptAAe6dvAL82381Kle
	 UFsBVlxMEzA6UjX5xjYYZPmYlebpi/k1i+4Nfy5N8rYyt1F3MKezBarKfwr7HSG2+8ZZ4
	 1R8VjfHX2Lcz7HQM46sNGI9xcG9gGsr20WjesQZlGMIp4dSrkPwU+bqGi4ltH3eUPGdCL
	 /oZwo0iMtHqo6PMABRBZcy5fkIPHPx0xfUQO9f31J/ZcjB6psaDLJPDZVx8O5WcU7iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913794;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bvUHfXS7OkpF+e77+5irzbT2j8lOKxyIwcpkfJw36fY=;
	b=JKrM1cnuakA3WAOGqVUJ9VjWogbMCXyw9LrICiGWGAbqnfNd9hkx4bZ828ayilA4lArg
	 y7J2wF9HErqFYnZOoW/U+aENQEMnTjGNWKVxDujeXaTojzY273QtcpYEGqzsSXrQ9Q8sB
	 F0TDmVSLxBHcf4+cozKvU6SP45jHdVlsD9Sqz27O20qIlViTKvV+HSqifmZUI38EMB+ri
	 Ohd0SXq/ojxu/2iZMMojB8gVYz0ggyqxOCdx0oFFMIVxxChFej0Wz5CEmUaedYPlyatQg
	 lWCeA5bctyUtN1F1oza0iaqLA1ElhIqO2Tx6be5QInY+mxR+mnsaHNkuhUFGVLdEEdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KjyPgbpf;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9CA606A69E;
	Thu, 10 Dec 2026 14:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9CA606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=KjyPgbpf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796913792;
	bh=bvUHfXS7OkpF+e77+5irzbT2j8lOKxyIwcpkfJw36fY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KjyPgbpfMU0TL4EkpK2H+kNDaWSAOz+x8c9eCgiEak4eJm5DzWxsc69UGpxZtoMba
	 hC+2RrcFZxLoONPKMhyeJYCr/PlVZv7hcNU0/Y3gPOiHYTV3QuAVqpJ3YsNwZOz98m
	 bJdXufwX3HanKDTPMfZ8mP1tahIYfLp3fTDWlzMhf0/mXScCFuAnv+hp+WeN/IKHpj
	 n+3kaenVaRr7RIiDdTa1MvmJNyDSreTRl+aOYl17QIN+xh1brI4sIPaukAByJyjZEU
	 INRNZbo6RGQ/IIt0DOsp3pj/5OVEf1cVfrrhSgb4dqiuuL2314Gu34eG/Ot1CEdtg/
	 K0GK3dimJ8wxA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jlb6S3xwMzdVy;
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
Subject: [PATCH 6/7] sched: Keep the schedstats start times in normalize_rt_tasks()
Date: Thu, 10 Dec 2026 09:43:09 -0500
Message-ID: <20261210144311.615876-7-mathieu.desnoyers@efficios.com>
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

sysrq-n calls normalize_rt_tasks(). With schedstats enabled, it sets
wait_start, sleep_start and block_start to 0 for every user task. It
then switches real-time and deadline tasks to SCHED_NORMAL.

Commit dd41f596cda0 ("sched: cfs core code") added these resets. It
also set the runqueue clock to 0 there, so a start time of 0 matched
the clock. Commit 3e51f33fcc7f ("sched: add optional support for
CONFIG_HAVE_UNSTABLE_SCHED_CLOCK") removed only the reset of the clock.
Since then, the clock keeps running, and a start time stays valid
across sysrq-n.

A start time of 0 means that no sleep or wait is in progress. So the
resets make /proc/<pid>/sched lose the sleep or the wait in progress at
sysrq-n. In testing:
- A task which slept or blocked 3s across sysrq-n kept a sleep_max or
  block_max of 0.
- A SCHED_FIFO task lost the 1s it had waited before sysrq-n.

Fix this by leaving the start times alone. The sleep or the wait is
then counted from its start.

The switch to SCHED_NORMAL dequeues a waiting task. This dequeue must
end the wait. Otherwise, the next fair wait takes wait_start as the time
already waited, and counts about the uptime. In testing on v7.0 with the
wait_start reset removed, a waiting SCHED_FIFO task got such a wait.
Since v7.1, commit c0e1832ba6da ("sched: Fix incorrect schedstats for rt
and dl thread") ends the wait of a real-time task.
"sched/deadline: Update the schedstats when a deadline task is dequeued"
does it for a deadline task. So this fix needs both.

Fixes: 3e51f33fcc7f ("sched: add optional support for CONFIG_HAVE_UNSTABLE_SCHED_CLOCK")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org # 7.1.x
---
 kernel/sched/core.c     | 4 ----
 kernel/sched/deadline.c | 6 +++---
 kernel/sched/rt.c       | 6 +++---
 3 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ad3c0d3fe3d4..c1e433f8352d 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9378,10 +9378,6 @@ void normalize_rt_tasks(void)
 		if (p->flags & PF_KTHREAD)
 			continue;
 
-		schedstat_set(p->stats.wait_start,  0);
-		schedstat_set(p->stats.sleep_start, 0);
-		schedstat_set(p->stats.block_start, 0);
-
 		if (!rt_or_dl_task(p)) {
 			/*
 			 * Renice negative nice level userspace
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index c025fcdfaa46..58b1a36c0e88 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2440,9 +2440,9 @@ update_stats_wait_end_dl(struct dl_rq *dl_rq, struct sched_dl_entity *dl_se)
 	struct sched_statistics *stats = __schedstats_from_dl_se(dl_se);
 
 	/*
-	 * No start time: sysrq-n or a write to /proc/<pid>/sched cleared it,
-	 * or schedstats was disabled when the wait began. A task picked to
-	 * run or throttled starts no wait either. Skip the wait, as
+	 * No start time: schedstats was disabled when the wait began, or a
+	 * write to /proc/<pid>/sched cleared it. A task picked to run or
+	 * throttled starts no wait either. Skip the wait, as
 	 * update_stats_wait_end_fair() does.
 	 */
 	if (stats && likely(schedstat_val(stats->wait_start)))
diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 686b2bf74047..723bca274b7e 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -1303,9 +1303,9 @@ update_stats_wait_end_rt(struct rt_rq *rt_rq, struct sched_rt_entity *rt_se)
 
 	/*
 	 * No start time: the wait began while schedstats was disabled, or
-	 * sysrq-n or a write to /proc/<pid>/sched cleared it. With proxy
-	 * execution, the task picked to run has none either. Skip the wait,
-	 * as update_stats_wait_end_fair() does.
+	 * a write to /proc/<pid>/sched cleared it. With proxy execution, the
+	 * task picked to run has none either. Skip the wait, as
+	 * update_stats_wait_end_fair() does.
 	 */
 	if (unlikely(!schedstat_val(stats->wait_start)))
 		return;
-- 
2.47.3

