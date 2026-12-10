Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913793;
	b=zudwoMF9h0gGyrSakmmaN/wieNPa446T+HTip2u+d6HbzG6tch5VT3vUUWeKPz8GL2K3
	 r9x/9izYbvoqahkE/TM+la1V0wYMqAIYNAcBRFsbI61jBrv0i7LdwaZOydK/W2RguE5Sd
	 GQTH+UZehgXYECT8PwFZnCKG4e5q8xTu8CvyWbs3tWdP5cgKxTdN7YRofQWh/gpqSyZpJ
	 idNwPkK1Bxb/c9yVzRNnwEpcEPU6oC8kjkdlLqR4JaeYdLBFECMzMkodqTwCTGhLOI2Q7
	 C+vtbfGstP5yeJ4yl592mcraGoLVE7U2sTyYvx7cpaI6YbUa2CqynrYw4QOMkK+a66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913793;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0G8VRy7bw8fH8KnY2kimN1ljnzZF2Txymj59P1cweBA=;
	b=LZIbSCpTR8ALiZ7op1anLUCJOQzqXwWne+WyfvkAZxZRYha1N1ajiqdqobrWw0hpgwP9
	 b/4Od62lYLzTuHzWmebefrdJcu4oMLaphuElPzHgGN6GVK6s1cDOWFIy6Wv9plFGEi4zW
	 dH3YNy2KXlt0CReiwt0T+FRJGXBjbKwn933fGmjKtJv650j9Gvw9Hf7gQbbMBFLfRp8jl
	 KIj2Sh86iZLZpf95SIGDo7GkcQ4JfqOFe4+vQLr3KcbPw9NI06aO/5Rb/EoMYOodQ61sI
	 4R0f0HunvaTKUldTVukIBDHTXnVRem56InLp4cmlth1sN8P5Rr9Bpt5ZQnw7uxvMlxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cjzKUAAT;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4FB606A686;
	Thu, 10 Dec 2026 14:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4FB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cjzKUAAT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796913792;
	bh=0G8VRy7bw8fH8KnY2kimN1ljnzZF2Txymj59P1cweBA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cjzKUAATiJxXLmDNr5d8PBz1D+xy/b8LxS/3QFoI+sQIq5AoEZnwzLAltzrssYbgy
	 g1CSLtXOHLvle82QvHgkwpvEeCD6ewq716zm/ARWbiKJigbBxRMh2XJIhZQj1TNU0Z
	 0eMcqEj9rcTOGwWQFChr8vUCk+8MaERt5Sa1kVhImt3orNN/2XeG4bwlH0T+efOYY9
	 YCCz3B4/Ndl4eQN/ZVREoq4wzmPs0VUgfsKCTYIO3RY4gATBXU8Ku6lSxkypIu8WW0
	 cSeEd/iRSopPdvP4FeSJLVlQzKpuLxEzvQq5KCFthJcKE0UkzkhnjZdpc2KFu0GRr/
	 vVps2uLL4DfQw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jlb6R6rsyzdS0;
	Thu, 10 Dec 2026 09:43:11 -0500 (EST)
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
Subject: [PATCH 2/7] sched/rt,dl: Skip a wait with no start time in the schedstats
Date: Thu, 10 Dec 2026 09:43:05 -0500
Message-ID: <20261210144311.615876-3-mathieu.desnoyers@efficios.com>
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

When a wait ends, __update_stats_wait_end() adds rq_clock - wait_start
to wait_sum, and raises wait_max to it. A wait_start of 0 marks a wait
with no start time. The wait then counts the whole runqueue clock.

A wait has no start time when:
- Schedstats was enabled after it began.
- sysrq-n cleared it. normalize_rt_tasks() sets wait_start to 0.
- A write to /proc/<pid>/sched cleared it.
- The task was picked to run, but a mutex owner runs in its place
  (proxy execution). Its wait ended at the pick. The task is not
  rq->curr. sched_setattr() or a deadline throttle can then end it
  again.

The fair class skips such a wait since commit b9c88f752268 ("sched/fair:
Improve the accuracy of sched_stat_wait statistics"). The real-time
and deadline helpers were copied from it without this check.

Commit c0e1832ba6da ("sched: Fix incorrect schedstats for rt and dl
thread") made the real-time and deadline dequeue helpers end the wait.
sysrq-n dequeues a waiting real-time task, when it switches it to
SCHED_NORMAL. This wait end finds a wait_start of 0. A deadline task is
not hit this way, because dequeue_task_dl() does not update the
schedstats. "sched/deadline: Update the schedstats when a deadline task
is dequeued" changes that.

In testing, wait_max and wait_sum in /proc/<pid>/sched grew by about
the uptime:
- for a SCHED_FIFO or SCHED_DEADLINE task, when schedstats was enabled
  while it waited;
- for a SCHED_FIFO task, when sysrq-n came while it waited.

Fix this by skipping such a wait in update_stats_wait_end_rt() and
update_stats_wait_end_dl(). The part of a wait before sysrq-n is then
lost.

Fixes: 57a5c2dafca8 ("sched/rt: Support schedstats for RT sched class")
Fixes: b5eb4a5f6521 ("sched/dl: Support schedstats for deadline sched class")
Fixes: c0e1832ba6da ("sched: Fix incorrect schedstats for rt and dl thread")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 9 ++++++++-
 kernel/sched/rt.c       | 9 +++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc..909bfc1cfa05 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2438,7 +2438,14 @@ static inline void
 update_stats_wait_end_dl(struct dl_rq *dl_rq, struct sched_dl_entity *dl_se)
 {
 	struct sched_statistics *stats = __schedstats_from_dl_se(dl_se);
-	if (stats)
+
+	/*
+	 * No start time: schedstats was disabled when the wait began, or a
+	 * write to /proc/<pid>/sched cleared it. With proxy execution, the
+	 * task picked to run has none either. Skip the wait, as
+	 * update_stats_wait_end_fair() does.
+	 */
+	if (stats && likely(schedstat_val(stats->wait_start)))
 		__update_stats_wait_end(rq_of_dl_rq(dl_rq), dl_task_of(dl_se), stats);
 }
 
diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 81a71aa5f094..686b2bf74047 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -1301,6 +1301,15 @@ update_stats_wait_end_rt(struct rt_rq *rt_rq, struct sched_rt_entity *rt_se)
 	if (!stats)
 		return;
 
+	/*
+	 * No start time: the wait began while schedstats was disabled, or
+	 * sysrq-n or a write to /proc/<pid>/sched cleared it. With proxy
+	 * execution, the task picked to run has none either. Skip the wait,
+	 * as update_stats_wait_end_fair() does.
+	 */
+	if (unlikely(!schedstat_val(stats->wait_start)))
+		return;
+
 	__update_stats_wait_end(rq_of_rt_rq(rt_rq), p, stats);
 }
 
-- 
2.47.3

