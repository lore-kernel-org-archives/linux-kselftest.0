Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913793;
	b=BUGNZm6NcdDw11Q8k7LNl5nFejirmBO4aMUwmViMhnHnJcTSbKZ7w5UtMuRxuQ16l/Vf
	 lHWJlDBBhNS7qTZSwJApBrqJ4MjmGq+LjtyECI6IuKIm5c0igXx3Xu1YTbIaqz9NYiweo
	 /i8HTM4zJ7Typ/VPPdp2h7L0MEc3LZpKR0DhYg/qGGJOLwTSFuzHomtoo/zmvl5utmiBZ
	 YBRw4E3Pbql0cr3HVs+5hq/ZEbrf+tCO/p3a+0GWMnnNZjaQfeoQFUp/z6dzP00HjRljZ
	 OfJOAArk7R2lZG/2MF0/Yxvj2EJQVFJd0JLYldbKs2jvC345JmVg6vPkCrmSySZ8FFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913793;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+q04tDQAqML/2kvRiudNw6AhReIriHw9Zw6P3L9917k=;
	b=oj0EHTQ6KyPUO+IwAG1Wxtk7uQ37EhpwMTsu2+n1EUr62nNsSwW4CpFXGB7DPt9OMJnL
	 XslsAVl2QaYbaR1S7Av+h33l1brPhewubiEv9Tv2hqSgeoeRlzKmtJPP8uKEpj9Y+OXMw
	 KgzArYf+FgZypn91w/FY7lA/yseAhchHrRoXwPtyzTwz56MmzUy20PzeudDbuthbC1h3t
	 H+BNeJSm9sigdO/yNSr3//hZGV81QYJJkCFEDiyftiN6gMHbfKuZKWt9sf7ul2nGalH9Y
	 sRCf7/+ywCTJ02WTpo2iApBdSwGq6zPEqFvQnTnCUffOaMJyRoIPZ89JuPmO77AvohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=i3Blm4SY;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23F5606A689;
	Thu, 10 Dec 2026 14:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E23F5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=i3Blm4SY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796913792;
	bh=+q04tDQAqML/2kvRiudNw6AhReIriHw9Zw6P3L9917k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=i3Blm4SYc2h5uGX4w6gozxIvmUAtmQvluAXa2hctTQ9o9jc+RqbluafieQPTVIRZn
	 nG7Tmsk9L3pXr47eCkCgMnEkL1hQwN6y6UNw1S6lmfvXxSh4CrrpvrtGuJA2uGfXlY
	 5FdRoXbb2WsG9E1AZV7ho9KNWJCOaVnTNsEReW30a0rXwBIb9fsz4hJUd92W+ZxO1u
	 3D88hEXBn+Lopqludk8EkFHAoCNivLWiVezltKn0YWAdeOKj8l+cbq08geoVwvD1tD
	 DWdFQ82VBsevtGvsIlSPnBpzvd+Fa4D5wEkrIKJp8mGr+oHTRyAZwwMyDcKxJjwBY+
	 cFb3XxlqxWZJw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jlb6S0nKSzdbH;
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
Subject: [PATCH 3/7] sched/deadline: Update the schedstats when a deadline task is dequeued
Date: Thu, 10 Dec 2026 09:43:06 -0500
Message-ID: <20261210144311.615876-4-mathieu.desnoyers@efficios.com>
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

With schedstats enabled, /proc/<pid>/sched shows wrong statistics for
a deadline task:
- Its sleeps and blocks are not counted. In testing, a deadline task
  which slept 50ms at a time kept a sleep_max of 0.
- A wait which a dequeue interrupts can count as long as the uptime.
  In testing at 63s of uptime, a waiting deadline task got a wait_max
  of 63s. The dequeue was a push migration, or sched_setattr() to
  SCHED_OTHER.

At dequeue, update_stats_dequeue_dl() records sleep_start or
block_start for a task which sleeps or blocks. Commit 63ba8422f876
("sched/deadline: Introduce deadline servers") removed
__dequeue_task_dl(), which called it at every dequeue. Only the
throttle path kept the call, for the running task.

Commit c0e1832ba6da ("sched: Fix incorrect schedstats for rt and dl
thread") made update_stats_dequeue_dl() also end the wait of a task
which is not running. A task which migrates while it waits then keeps
the time it waited. This does not reach a deadline task, because its
dequeue no longer calls update_stats_dequeue_dl(). Its wait_start
keeps the clock value at which the wait began. The next wait start
takes it as the time already waited. So the next wait end adds about
the uptime.

Fix this by calling update_stats_dequeue_dl() from dequeue_task_dl()
again.

This relies on "sched/rt,dl: Skip a wait with no start time in the
schedstats". The new wait end can find no start time, for example:
- sysrq-n cleared it.
- A tick throttled the task, so it started no wait. Then it is
  dequeued before its replenishment.

Fixes: 63ba8422f876 ("sched/deadline: Introduce deadline servers")
Fixes: c0e1832ba6da ("sched: Fix incorrect schedstats for rt and dl thread")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 909bfc1cfa05..26af3b4df8a9 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2440,9 +2440,10 @@ update_stats_wait_end_dl(struct dl_rq *dl_rq, struct sched_dl_entity *dl_se)
 	struct sched_statistics *stats = __schedstats_from_dl_se(dl_se);
 
 	/*
-	 * No start time: schedstats was disabled when the wait began, or a
-	 * write to /proc/<pid>/sched cleared it. With proxy execution, the
-	 * task picked to run has none either. Skip the wait, as
+	 * No start time: sysrq-n or a write to /proc/<pid>/sched cleared it,
+	 * or schedstats was disabled when the wait began. With proxy
+	 * execution, the task picked to run has none either. A task throttled
+	 * before put_prev_task_dl() starts no wait. Skip the wait, as
 	 * update_stats_wait_end_fair() does.
 	 */
 	if (stats && likely(schedstat_val(stats->wait_start)))
@@ -2697,6 +2698,7 @@ static bool dequeue_task_dl(struct rq *rq, struct task_struct *p, int flags)
 	if (task_on_rq_migrating(p))
 		flags |= DEQUEUE_MIGRATING;
 
+	update_stats_dequeue_dl(&rq->dl, &p->dl, flags);
 	dequeue_dl_entity(&p->dl, flags);
 	if (!p->dl.dl_throttled && !dl_server(&p->dl))
 		dequeue_pushable_dl_task(rq, p);
-- 
2.47.3

