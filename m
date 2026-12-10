Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913795;
	b=f0VhmA9SZg9xrDM7vjvSaSXcVm44utyhXYLCeuyuMtzYgGbIl7YCxx/4WuZlIe62HtOL
	 2t3GiU1LzICMG7BImb9uCTZI7OlIo3gNHPpgr1HrwT/wYRlBD3kpQHNjwMJsHR0CulxEC
	 4AzgX4s04UOtIcJ1Y0ny9JFMMV1kVEzC3tZrjobVl7YpfbRd2UxrRAEu2PuNP9ZoMlbyf
	 Ex2lBvBrso8owQwJ553MvhWvJkITr+Eksp3RSqJxpMPqNkqwvF+PLgIbF33up1xQ4hbdm
	 Lqnopj3598jKvgPqLHtmk1VTYordqcQqlA8RfXrB/VuKQkzJxMbEdH6HtkEPKqR1+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913795;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dZ8LKMLoElwld5bQJxHoo2gaL6VmkgDcOF2edvHrxcc=;
	b=cEUtA2CNqLF7xM395lGeoNmqOsNGGnlkWzqzPzR8qerpBr7mWJ4TZPurp8edF373qbtw
	 ExbwV3SaC/VrVwfkjU800rluK+reYpsZGAqqOGfpWVLlapnt1HTDjffCTWMHRYwJkJse3
	 pYqwgPpAvA8IlVHVbQwprfx3aNAIvTOhkAjwfRwS+WlzxO5/iMXFzvKxPKQC78wwYrTy1
	 MP25QMONUUowSsP+jPGm0piDHTSZd+ExDCNCXEurFvCm0klyjoLAfXG2h1Eq4XInhJ2Sp
	 mhvl/z/u9StJFDDkXm1WAZ+XBbZihl0pQZ6UHMg1v4oBORIOIv7FgQ/nrIzPiZAmVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=F7Der0oM;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9FA606A69F;
	Thu, 10 Dec 2026 14:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9FA606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=F7Der0oM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796913792;
	bh=dZ8LKMLoElwld5bQJxHoo2gaL6VmkgDcOF2edvHrxcc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=F7Der0oMIYWPdMuabqKqiU8P+EhQD+PSCULtv9hAIOo15RpE5ephrsQCrBcSblQN5
	 2YCgVirj22jJkE8dzFUjclsyYqpbWfdey/83iVCT7G12kPmWKOQR1ys+vS3tIT/m3V
	 nOWAsfZ3Aa+KRqQMaALsFKwpK4GoEIIfdrYOh+XoJiymPqX7eKtTCT7NQDUq6xNmuy
	 kvKyxINS0VlyNvSqYBfp9tRHaE9fy7LqAE+0GZuGvOjW0GQbpYoNS711T0ob375IfW
	 sshbtq5TjIQwjzGBf7Dd0SIXmiMnlUG7PnjdQdFUKJVyA7xU+5dIfq+6EotOblaytJ
	 fWLdxPXb+BJ2A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jlb6S2wGXzdVx;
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
Subject: [PATCH 5/7] sched/deadline: Start the schedstats wait after the runtime update
Date: Thu, 10 Dec 2026 09:43:08 -0500
Message-ID: <20261210144311.615876-6-mathieu.desnoyers@efficios.com>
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

With schedstats enabled, a deadline task can get a wait_max close to the
uptime in /proc/<pid>/sched. Its wait_sum grows by the same amount.
This happens when the task is preempted after its runtime ran out, and
before a tick throttled it.

The deadline schedstats were modelled on the fair ones.
put_prev_task_dl() starts a wait for a task which stays on the dl_rq, as
put_prev_entity() does. But it starts the wait before update_curr_dl(),
while the fair class does it after update_curr(). update_curr_dl() can
throttle the task, which takes it off the dl_rq. The throttle does not
end the wait, because the task is still running. So its wait_start
stays set.

The replenishment timer later enqueues the task, and a new wait starts.
__update_stats_wait_start() subtracts the old wait_start from the clock,
to keep the time waited before a migration. The result is small: the
time the task stayed throttled. So the next wait end counts almost the
whole runqueue clock.

HRTICK_DL shortens the window: an hrtick throttles the task near the end
of its runtime. HRTICK_DL is on by default since v7.1 with
CONFIG_HRTIMER_REARM_DEFERRED, as on x86. In testing, a deadline task
spun through its runtime, and a second deadline task often preempted
it. The spinning task got such a wait_max in 24 of 30 runs, and in 1
of 20 runs with HRTICK_DL.

Fix this by updating the runtime first, as the fair class does. A task
which update_curr_dl() throttled is then off the dl_rq, and no wait
starts.

Fixes: b5eb4a5f6521 ("sched/dl: Support schedstats for deadline sched class")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 04cc8b5fe812..c025fcdfaa46 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2442,8 +2442,8 @@ update_stats_wait_end_dl(struct dl_rq *dl_rq, struct sched_dl_entity *dl_se)
 	/*
 	 * No start time: sysrq-n or a write to /proc/<pid>/sched cleared it,
 	 * or schedstats was disabled when the wait began. A task picked to
-	 * run, or throttled before put_prev_task_dl(), starts no wait either.
-	 * Skip the wait, as update_stats_wait_end_fair() does.
+	 * run or throttled starts no wait either. Skip the wait, as
+	 * update_stats_wait_end_fair() does.
 	 */
 	if (stats && likely(schedstat_val(stats->wait_start)))
 		__update_stats_wait_end(rq_of_dl_rq(dl_rq), dl_task_of(dl_se), stats);
@@ -3009,11 +3009,12 @@ static void put_prev_task_dl(struct rq *rq, struct task_struct *p, struct task_s
 	struct sched_dl_entity *dl_se = &p->dl;
 	struct dl_rq *dl_rq = &rq->dl;
 
+	update_curr_dl(rq);
+
+	/* update_curr_dl() may have throttled @p and taken it off the dl_rq. */
 	if (on_dl_rq(dl_se))
 		update_stats_wait_start_dl(dl_rq, dl_se);
 
-	update_curr_dl(rq);
-
 	update_dl_rq_load_avg(rq_clock_pelt(rq), rq, 1);
 
 	WARN_ON_ONCE(dl_rq->curr != dl_se);
-- 
2.47.3

