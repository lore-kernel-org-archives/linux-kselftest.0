Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913793;
	b=g6Lld12yzZn2Dh5GsTeoRH9ddn+4Nlyn0fYRHN0y0XsNsTEQfHzukNMdMhQq76yySWRI
	 XpVr33QilaVEaZY79j4SYfsG3vUPrxjvH33+Km+5PrSymOckpC5EffNnLeVoT5HZyotZ1
	 TQMQErtUumu3YqrTABSKnWcspkGOB5nJBM3GbcJwDV6g3AZkjkzDCgBE1X1u7wfOPljAZ
	 cEEPiDOht4D3rOLdYOdxY+YRObYhMm9661Ii3Ow6nxEhF3CTddT8LhI2zqoARIW281t0U
	 FJmzBjxiDt9bZdP5nb6mQnafLgnyTe5yDwWL1NUNOdHiui7PUFnMygQmxLk5WyqBH5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913793;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6UzFcHE+6rgPfxbwJUbDxxPvY5tLbk31VYcWQFK+6Ao=;
	b=pngx0HhRbMfHVsWml+Zb1DSGrGeDB2AvlrF/aM0XldCyTdD25VF0r95YQdnzoWYGU2xW
	 NIhz/D4h7ycBK1Z1C0KE03zidIrJxJ/i7fQ8zY9VpXZ/kLbJAMApHb3r6R1iU3J4ZkiAy
	 SoMBsdMsVair7gsVki4JGabWLpFRpAWCqIAKJXRQ2OPHSrqKiYLtY9adpWVFn/puiM0UD
	 w4E9/HKCipsF4ie35751Gc9GLKwyXDwUHJK6pR1Rx6I3ZSO2IND1WagL51PQ+o2uXKlJl
	 xXwpAXtoAoZAVKexRcpLQ4fgT3EMes8NUM3vKWqgMWnYl68fp3aRkD1f4sP2bOjOgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=OoHtMcdI;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34192606A68E;
	Thu, 10 Dec 2026 14:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34192606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=OoHtMcdI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796913792;
	bh=6UzFcHE+6rgPfxbwJUbDxxPvY5tLbk31VYcWQFK+6Ao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OoHtMcdI38jG2cPw3oJ2GeRIX44DB3dx/2zEk/alJ65hXgzSe3q6FIS9s6qrnm5Dc
	 xhu0iea4PA/T67/vjLdLAsxd3l3U+Jp5tB6X7yExcGijbjEynaDalsmR2BnbQWkd1v
	 lfhq63yEPBhxPMO3xRxnsNn0iiHbx5R52NWL4qyy9ZwHyoToCjlnGyjTt7EHPsgSdI
	 DmiwPTWnZIaL+M9vHOT+uz70pzereazgzGcBXxfU6OsX+1x9nJUcUtis2ZySIRkJ8i
	 ekwr7qad5XFI5oy+O2B41jbL4ELdkVQMPzirtHYPS+vmEALzOLj5Li+d/86sZ8MbkZ
	 hdbbLw4vvRAXw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jlb6S1vhPzdbJ;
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
Subject: [PATCH 4/7] sched/deadline: Start a schedstats wait only for a waiting task
Date: Thu, 10 Dec 2026 09:43:07 -0500
Message-ID: <20261210144311.615876-5-mathieu.desnoyers@efficios.com>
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

With schedstats enabled, a task in the deadline class can get a
wait_max close to the uptime in /proc/<pid>/sched.

Commit b5eb4a5f6521 ("sched/dl: Support schedstats for deadline sched
class") modelled the deadline schedstats on the fair ones. The fair
class starts a wait only for a task which is not running.
enqueue_task_dl() starts one at every enqueue, even for a task which
does not wait.

After a migration, wait_start holds the time already waited.
__update_stats_wait_start() subtracts it from the clock. It cannot tell
this value from the start time of a wait which never ended. So a second
wait start stores the time since the first one. The wait end then
counts almost the whole clock.

Two cases hit this in testing:
- update_curr_dl_se() enqueues a running task again when it uses up its
  runtime while boosted. The task keeps running. A SCHED_OTHER task held
  a PI mutex which a SCHED_DEADLINE task waited on. The boosted owner
  got a wait_max close to the uptime.
- A deadline task which wakes up throttled starts a wait, but stays off
  the dl_rq. The replenishment timer enqueues it later. A constrained
  task which woke between its deadline and its next period got a
  wait_max close to the uptime.

Fix this by starting a wait only when the task is on the dl_rq and is
not picked to run.

This relies on "sched/rt,dl: Skip a wait with no start time in the
schedstats". After sched_setattr() on a running task, set_next_task_dl()
now ends a wait which never started.

Fixes: b5eb4a5f6521 ("sched/dl: Support schedstats for deadline sched class")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 26af3b4df8a9..04cc8b5fe812 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2441,10 +2441,9 @@ update_stats_wait_end_dl(struct dl_rq *dl_rq, struct sched_dl_entity *dl_se)
 
 	/*
 	 * No start time: sysrq-n or a write to /proc/<pid>/sched cleared it,
-	 * or schedstats was disabled when the wait began. With proxy
-	 * execution, the task picked to run has none either. A task throttled
-	 * before put_prev_task_dl() starts no wait. Skip the wait, as
-	 * update_stats_wait_end_fair() does.
+	 * or schedstats was disabled when the wait began. A task picked to
+	 * run, or throttled before put_prev_task_dl(), starts no wait either.
+	 * Skip the wait, as update_stats_wait_end_fair() does.
 	 */
 	if (stats && likely(schedstat_val(stats->wait_start)))
 		__update_stats_wait_end(rq_of_dl_rq(dl_rq), dl_task_of(dl_se), stats);
@@ -2671,13 +2670,19 @@ static void enqueue_task_dl(struct rq *rq, struct task_struct *p, int flags)
 	}
 
 	check_schedstat_required();
-	update_stats_wait_start_dl(dl_rq, dl_se);
 
 	if (task_on_rq_migrating(p))
 		flags |= ENQUEUE_MIGRATING;
 
 	enqueue_dl_entity(dl_se, flags);
 
+	/*
+	 * The task picked to run (rq->donor) does not wait. A throttled task
+	 * does not wait either: enqueue_dl_entity() leaves it off the dl_rq.
+	 */
+	if (on_dl_rq(dl_se) && !task_current_donor(rq, p))
+		update_stats_wait_start_dl(dl_rq, dl_se);
+
 	if (dl_server(dl_se))
 		return;
 
-- 
2.47.3

