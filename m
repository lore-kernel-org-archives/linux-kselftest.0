Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=fv1m8Hin8EhFbcQe03OnW/tXHT3f0endksTzdgtmb8u8xw7HEm883tELygC8l9F7VIbb
	 qgBE8Fbmr8XUPHt+hPpS+Ft62rWY0Ah7dZorUzxc09kKdSNNJuKIyvSPUO7UA6W49EreD
	 qSGOACCGcrA7HBIkI7D1oAM0rGffjowqEGxVIGs7LYDe/XIDIVQBQrZn825inzKcN35sZ
	 Smc0/0YpruqvO3N+cZgeG/MeNUvPzjMdcDCD8H5838NfBXe7/Knwj9VseOJVcjiOFNetu
	 zOL67+hqaYTYLrVB/1Xm/ee4CxTuSMcI5D+K9PMdSVPXbeMaInuASgZ+RqA6xyqmScw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9r8ZhrVFQaOXEeOjwk0pPacQDFl9YH6FPK2+BfAjQ8s=;
	b=kqeX86D2VmoLXgTDVxgwrpCMdBn8Rkijs8jwrTgmlXrux6rHqvX6d+1k9zRsYgD38Sar
	 h/T8zB9hPI/aEtqnJKgNq4v0H2BDr/BDBHs0NjzUM/M9Hu0EPXZfY9TR4I8xc7swxeJA2
	 +hyB0nt+TpEZQ35VJeYS8b25eqAhQM9cNLk8NBofYlusaZNuNxyo6NhZFHwKjSIUft6v8
	 QKsm9eMvoEygRYsupOIz+cMV0/0+2BK6LNK6jfZND6zgICcriGJvcuEoJzjh42v688PG0
	 cX56893RLZKETH6WYRqdm6TXfFbNtpw7o5mI6avQltuZieXCtJgd56VH/NPC7C92LcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wLlEHN5E;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8E260A2625;
	Fri, 18 Dec 2026 17:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D8E260A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=wLlEHN5E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614210;
	bh=9r8ZhrVFQaOXEeOjwk0pPacQDFl9YH6FPK2+BfAjQ8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=wLlEHN5Es/oETfr0v9tTekkLlmBLCharAlxBOxyabLTZ31LCkYSkOgldKd1ky8/ei
	 Vt9HMxg7/qxWCGY+cSCherufqk7Qo7YbRD+j1cqXhPfOjlZhIih2usr8KfMcUvfgqm
	 qvQfp8x8R08nJ0OrpSC5jyVTlAjglxFfUtv4gfzpliOPNOvaTa6XPbJkfmIuaO6nPX
	 bd3ZOdp6tOT6WFhks58J+mlbuKMrj0FLPyS0shZ7uvfa1uLpWHERb5oZqP2ieAGJ/v
	 Ni6lPmWx2Fa1Fj1CjCWNH43Cpy//KYGvyYTUsA820ydxYT2SjxRmU97v7RotZGqcfo
	 xF/7F+DT83tyg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ823FNDzh67;
	Fri, 18 Dec 2026 12:16:50 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v17 40/51] sched/deadline: Keep the debt of a task across a change of parameters
Date: Fri, 18 Dec 2026 12:16:32 -0500
Message-ID: <592caa4fce5be7089758233cd25c13f7da61a661.1797611987.git.mathieu.desnoyers@efficios.com>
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

sched_setattr() leaves the period in progress of a deadline task on
its old parameters. Commit 40767b0dc768 ("sched/deadline: Fix deadline
parameter modification handling") chose this. A change that takes
effect at once "would allow one to circumvent the CBS guarantees".
Admission control counts the new bandwidth at once. The comment of
that commit accepts the "temporary overloads" this causes, because
tasks "will never consume more than promised".

Two cases break that promise:
- A task that cuts its runtime keeps the old one until the period
  ends. Meanwhile, admission control can give the released bandwidth
  to another task. A process that passes a large runtime back and
  forth between two tasks repeats this every period. The overload is
  then not temporary.
- The timer of a throttled task stays armed for the old dl_period.
  After a longer dl_period, it refills the task too early.

A task then gets more than its bandwidth, and other deadline tasks can
miss their deadlines. The first case is Example 1 of [1].
params_swap_overload, a test case added later in this series, builds
it on one CPU with 70ms and 1ms every 100ms. Admission control counts
at most 71% of the CPU for the two tasks. On tip sched/core, they take
99%. With the whole series, they get 65%.

Two other fixes fall short:
- The partial fix of [1] rejects a change of parameters. That would
  break sched_setattr(), which is user-space ABI.
- The comment of the commit above planned to release the old bandwidth
  at the 0-lag time. The period in progress still runs on the old
  parameters. In a user-space model of the CBS, another task was still
  late. In that model, sched_setattr() also failed with EBUSY on 32%
  of the changes, at 20% free bandwidth.

Fix this by applying the new parameters to the period in progress. A
task that ran ahead of its old reservation keeps that lead as a debt.
It repays the debt at the new bandwidth, which admission control
already counts:
- An awake task goes on with its runtime left, up to the new
  dl_runtime.
- Its next period starts when the new bandwidth has supplied the debt
  and that runtime. A task with no runtime left waits until then.
- With a new constrained deadline, the job that ran counts as a whole
  job of the new parameters. Otherwise, the old job and the new jobs
  right after it could ask for more in a window than either set of
  parameters allows. A job that keeps no runtime ends now at the
  latest: it has no demand after now.

The comment of dl_setattr_place() gives every rule. sched_setattr()
leaves the period of these tasks as it is:
- a boosted task;
- a task with no period in progress;
- a task that comes back to the class with the same parameters.
It sets dl_new_params on the last two. Their next enqueue then checks
their runtime left, as a wakeup does. It also sets it on a boosted task
whose parameters change: see below.

With these rules, dl_next_period() must count from period_start.
Commit 5ac69d37784b ("sched/deadline: Make sure the replenishment timer
fires in the next period") made the timer fire at the next period.
Nothing recorded the start of the period then. So dl_next_period()
computes it from the deadline, and assumes that the deadline is
dl_deadline after the start. The new rules can give a constrained task
an earlier deadline. Its timer would then refill it early. This was
found by reading. Two older cases break the same assumption:
- sched_setattr() lengthens dl_deadline of a task whose period it
  keeps, such as a boosted task. The Sashiko AI review found this
  case.
- A deboosted task keeps a deadline set from the relative deadline of
  its donor.
So dl_next_period() now returns period_start plus dl_period, and the
timer fires at the next period. The replenishment sets the deadline
from period_start too.

A deboosted task now waits for its own next period. On tip sched/core, a
shorter donor deadline made it refill early. In a reproducer with
dl_deadline = dl_period = 50ms, a donor deadline of 20ms made it resume
30ms early. A longer donor deadline made it refill late. In a second
reproducer, a task that woke up with no runtime after its next period
had begun waited about 200ms more. Now enqueue_dl_entity() starts a new
period at once. Tasks now reach that branch, so it cancels their timer
with cancel_replenish_timer(). Unlike hrtimer_try_to_cancel(), that
drops the task reference of a queued timer.

A boosted task runs on the reservation of its donor. sched_setattr()
records the parameters of its period. Its first enqueue after the
deboost fits that period to the new parameters, as sched_setattr()
does for a task that is not boosted. Without this, the debt could be
lost at the deboost, or be repaid at the old bandwidth. In a
reproducer, a task had 2s of runtime every 4s, and a debt of about
0.95s. It changed its runtime to 1024ns. Then, while boosted, it
changed to 3s of runtime every 4s. Without the record, its next period
stayed 43 days ahead. It now comes 1.27s after the deboost.

The task now records the release of its job when a period starts.
dl_setattr_place() needs that release, and the deadline does not give
it. After a change that lets the job go on, the deadline is the end of
the job, or the next period. A deadline set from the relative deadline
of a donor is not dl_deadline after the release either. A later change
to a constrained deadline keeps the next period at least dl_period after
the release. Taken from the deadline, the release would keep the next
period days ahead after a debt counted at a tiny dl_runtime, boosted or
not. A boosted task refills from its donor, so its own job keeps its
release.

User-space sees these changes:
- New parameters apply at once. A task in debt waits until the debt is
  repaid. A debt of 8ms at 5ms every 100ms takes 160ms.
- Right after a change, sched_getattr() with
  SCHED_GETATTR_FLAG_DL_DYNAMIC returns the runtime left and the
  deadline under the new parameters. Without the flag, it returns the
  same values as before.
- A task in debt that leaves the class stays counted until the debt is
  repaid. Meanwhile, sched_setattr() can refuse another task with
  EBUSY. By reading, one window remains. The handler of the inactive
  timer can already run at the change of parameters, and wait for the
  rq lock. If the task leaves the class before the handler gets the
  lock, the handler would release the bandwidth at the old 0-lag time.

dl_entity_overflow() can report an overflow where there is none, when
the deadline is far ahead. dl_setattr_place() can put it up to
DL_SETATTR_WAIT_MAX ahead. By reading, a task gets there when it
changes its constrained dl_deadline back and forth while it waits: see
the cases that remain below. At a wakeup, dl_entity_overflow()
multiplies the time left to the deadline by dl_runtime. That product
can wrap or set the sign bit. A constrained task then gets its density
times that time as runtime. This product wraps too, and gives up to
2^44 ns, about 4.9 hours. The Sashiko AI review found this. So
dl_entity_overflow() now reports no overflow when the time left times
dl_runtime does not fit in an s64. That product is then larger than
dl_deadline times the runtime left. A past deadline also gives a huge
product. So this check applies only to a deadline at least dl_deadline
ahead.

These cases remain:
- The old bandwidth is released at the change. This is the temporary
  overload that the comment above accepted. A task admitted into that
  bandwidth could miss a deadline close to the change. A user-space
  simulator of SCHED_DEADLINE found such misses, rarely, with an
  earlier version of these rules.
- With a constrained deadline, a job that already used the new
  dl_runtime ends at the change, even with old runtime left.
- With a constrained deadline, a task that keeps no runtime at the
  change waits until at least dl_period after the release of its job.
  A job past its deadline keeps no runtime, even if it used none. The
  task can then lose up to one dl_period of service. The loss falls on
  the task only.
- A task that changes its constrained dl_deadline back and forth while
  it waits moves its next period later. Each decrease of dl_deadline
  adds the difference of the two deadlines. Only a cap of about 146
  years bounds the sum. The delay falls on the task, and can fall on
  tasks that wait on its locks. Its bandwidth stays counted meanwhile,
  also after it leaves the class.

"selftests/sched: Test parameter changes in deadline_bw_test" lists the
cases that fail without this patch. None needs the change of
dl_next_period(). This patch updates params_switched_asleep: the
bandwidth now stays counted until the debt is repaid. That case comes
from commit 1b3e8ffb2f84 ("selftests/sched: Add a test of
SCHED_DEADLINE bandwidth accounting").

[1] S. Tang, J. H. Anderson, L. Abeni, "On the Defectiveness of
    SCHED_DEADLINE w.r.t. Tardiness and Affinities, and a Partial Fix",
    RTNS 2021, section 3.1, Example 1,
    https://doi.org/10.1145/3453417.3453440

Fixes: 40767b0dc768 ("sched/deadline: Fix deadline parameter modification handling")
Fixes: 5ac69d37784b ("sched/deadline: Make sure the replenishment timer fires in the next period")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/sched.h                         |  27 +-
 kernel/sched/deadline.c                       | 448 +++++++++++++++++-
 kernel/sched/syscalls.c                       |  20 +-
 .../sched/deadline/deadline_bw_test.c         |  28 +-
 4 files changed, 480 insertions(+), 43 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 1ca809cb40d6..a94217fa1cd2 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -662,6 +662,11 @@ struct sched_dl_entity {
 	s64				runtime;	/* Remaining runtime for this instance	*/
 	u64				deadline;	/* Absolute deadline for this instance	*/
 	u64				period_start;	/* Absolute start of this instance	*/
+	/*
+	 * Absolute start of the job in progress. A job that goes on across
+	 * sched_setattr() keeps it, while period_start moves.
+	 */
+	u64				release;
 	unsigned int			flags;		/* Specifying the scheduler behaviour	*/
 
 	/*
@@ -712,10 +717,12 @@ struct sched_dl_entity {
 	 * @dl_bw: add_rq_bw() and sub_rq_bw() set and clear it, under that
 	 * runqueue's lock. Not for servers, which keep @dl_bw_attached.
 	 *
-	 * @dl_new_params tells that the runtime left still needs the check
-	 * that a wakeup does, after sched_setattr(). The next enqueue does
-	 * that check, or the replenishment of a throttled task. It stays
-	 * set while the task is boosted.
+	 * @dl_new_params tells that the runtime left still needs a check
+	 * against new parameters, as a wakeup does. sched_setattr() sets it
+	 * when it changes the runtime, the deadline or the period, or brings
+	 * the task back into the class. It stays set while the task is
+	 * boosted, or when the task had no period in progress: see
+	 * dl_setattr_period().
 	 */
 	unsigned int			dl_throttled      : 1;
 	unsigned int			dl_yielded        : 1;
@@ -746,6 +753,18 @@ struct sched_dl_entity {
 	 */
 	struct hrtimer			inactive_timer;
 
+	/*
+	 * A boosted task keeps its period when sched_setattr() changes its
+	 * parameters. @dl_kept_runtime, @dl_kept_deadline and @dl_kept_period
+	 * are then the parameters which that period has. The first enqueue
+	 * after the deboost fits the period to the new parameters: see
+	 * dl_refit_period(). @dl_kept_period is 0 when there is nothing to
+	 * fit.
+	 */
+	u64				dl_kept_runtime;
+	u64				dl_kept_deadline;
+	u64				dl_kept_period;
+
 	/*
 	 * A task that leaves SCHED_DEADLINE, or dies, before its "0-lag
 	 * time" keeps its bandwidth in its root domain until the inactive
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 2e34bb30efa0..92de5add33ec 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1208,6 +1208,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 
 static void
 enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags);
+static void dl_refit_period(struct sched_dl_entity *dl_se, bool asleep);
 static void enqueue_task_dl(struct rq *rq, struct task_struct *p, int flags);
 static void dequeue_dl_entity(struct sched_dl_entity *dl_se, int flags);
 static void wakeup_preempt_dl(struct rq *rq, struct task_struct *p, int flags);
@@ -1217,6 +1218,8 @@ static inline void replenish_dl_new_period(struct sched_dl_entity *dl_se,
 {
 	/* for non-boosted task, pi_of(dl_se) == dl_se */
 	dl_se->period_start = rq_clock(rq);
+	if (!is_dl_boosted(dl_se))
+		dl_se->release = dl_se->period_start;
 	dl_se->deadline = dl_se->period_start + pi_of(dl_se)->dl_deadline;
 	dl_se->runtime = pi_of(dl_se)->dl_runtime;
 
@@ -1296,6 +1299,7 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	u64 runtime = READ_ONCE(pi_se->dl_runtime);
 	u64 deadline = READ_ONCE(pi_se->dl_deadline);
 	u64 period = READ_ONCE(pi_se->dl_period);
+	bool new_period = false;
 
 	/*
 	 * A boosted entity runs on the parameters of its donor, the top
@@ -1339,6 +1343,7 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	if (dl_se->dl_deadline == 0 ||
 	    (dl_se->dl_defer_armed && dl_entity_overflow(dl_se, rq_clock(rq)))) {
 		dl_se->period_start = rq_clock(rq);
+		dl_se->release = dl_se->period_start;
 		dl_se->deadline = dl_se->period_start + deadline;
 		dl_se->runtime = runtime;
 	}
@@ -1356,7 +1361,24 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 		dl_se->deadline += period;
 		dl_se->period_start += period;
 		dl_se->runtime += runtime;
+		new_period = true;
 	}
+	/*
+	 * Record the release of the new job. A boosted entity refills from
+	 * its donor: its own job keeps its release.
+	 */
+	if (new_period && !is_dl_boosted(dl_se))
+		dl_se->release = dl_se->period_start;
+	/*
+	 * Set the deadline of a new period from period_start. The loop moves
+	 * the deadline and period_start together. After sched_setattr(),
+	 * deadline - period_start can differ from dl_deadline. A boosted task
+	 * runs on the parameters of its donor: leave its deadline as the loop
+	 * moved it. A dl_server needs no fix: sched_setattr() does not change
+	 * its parameters, and dl_server_apply_params() resets its period.
+	 */
+	if (new_period && !is_dl_boosted(dl_se) && !dl_server(dl_se))
+		dl_se->deadline = dl_se->period_start + dl_se->dl_deadline;
 
 	/*
 	 * At this point, the deadline really should be "in
@@ -1463,7 +1485,21 @@ static bool dl_entity_overflow(struct sched_dl_entity *dl_se, u64 t)
 	 * since this is only a true/false check and, anyway, thinking
 	 * of anything below microseconds resolution is actually fiction
 	 * (but still we want to give the user that illusion >;).
+	 *
+	 * dl_setattr_place() can put the deadline up to DL_SETATTR_WAIT_MAX
+	 * ahead. The product for right can then wrap, or set the sign bit.
+	 * dl_time_before() can then report an overflow where there is none.
+	 * When the deadline is at least dl_deadline ahead, a product which
+	 * does not fit in an s64 is above left: no overflow. When the
+	 * deadline is ahead but nearer, right stays below dl_deadline *
+	 * dl_runtime. A past deadline takes the code below, as before.
 	 */
+	if (!dl_time_before(dl_se->deadline, t + pi_of(dl_se)->dl_deadline) &&
+	    (check_mul_overflow((dl_se->deadline - t) >> DL_SCALE,
+				pi_of(dl_se)->dl_runtime >> DL_SCALE, &right) ||
+	     (s64)right < 0))
+		return false;
+
 	left = (pi_of(dl_se)->dl_deadline >> DL_SCALE) * (dl_se->runtime >> DL_SCALE);
 	right = ((dl_se->deadline - t) >> DL_SCALE) *
 		(pi_of(dl_se)->dl_runtime >> DL_SCALE);
@@ -1550,6 +1586,8 @@ static void update_dl_entity(struct sched_dl_entity *dl_se)
 	 * within its reservation for any deadline.
 	 *
 	 * A boosted task runs on the parameters of its donor.
+	 * dl_setattr_period() leaves a task boosted at the change as it is:
+	 * its first enqueue after the deboost needs this cap.
 	 */
 	if (!dl_is_implicit(dl_se) && !is_dl_boosted(dl_se) &&
 	    dl_se->runtime > (s64)dl_se->dl_runtime)
@@ -1585,9 +1623,15 @@ static void update_dl_entity(struct sched_dl_entity *dl_se)
 	}
 }
 
+/*
+ * Return the start of the next period of @dl_se. Do not work it out
+ * from the deadline. A PI boost sets the deadline from the relative
+ * deadline of the donor, and sched_setattr() can change dl_deadline
+ * during the period.
+ */
 static inline u64 dl_next_period(struct sched_dl_entity *dl_se)
 {
-	return dl_se->deadline - dl_se->dl_deadline + dl_se->dl_period;
+	return dl_se->period_start + dl_se->dl_period;
 }
 
 /*
@@ -1640,7 +1684,7 @@ static int start_dl_timer(struct sched_dl_entity *dl_se)
 		WARN_ON_ONCE(!dl_se->dl_throttled);
 		act = ns_to_ktime(dl_se->deadline - dl_se->runtime);
 	} else {
-		/* act = deadline - rel-deadline + period */
+		/* act = the start of the next period */
 		act = ns_to_ktime(dl_next_period(dl_se));
 	}
 
@@ -1781,8 +1825,9 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 
 	/*
 	 * The timer was armed again while this handler waited for the rq
-	 * lock: the task ran and was throttled again. A refill now would come
-	 * before its next period. Leave the task to the new expiry.
+	 * lock. Either the task ran and was throttled again, or
+	 * sched_setattr() moved its next period. A refill now would come
+	 * before that period. Leave the task to the new expiry.
 	 */
 	if (hrtimer_is_queued(timer))
 		goto unlock;
@@ -1818,7 +1863,9 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 
 	/*
 	 * Spurious timer due to start_dl_timer() race; or we already received
-	 * a replenishment from rt_mutex_setprio().
+	 * a replenishment from rt_mutex_setprio(). sched_setattr() can also
+	 * lift the throttle while this handler waits for the rq lock: see
+	 * dl_setattr_period().
 	 */
 	if (!dl_se->dl_throttled)
 		goto unlock;
@@ -2984,11 +3031,21 @@ static void __dequeue_dl_entity(struct sched_dl_entity *dl_se)
 static void
 enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 {
-	bool new_params = dl_se->dl_new_params;
+	bool new_params;
 
 	WARN_ON_ONCE(on_dl_rq(dl_se));
 	update_stats_enqueue_dl(dl_rq_of_se(dl_se), dl_se, flags);
 
+	/*
+	 * sched_setattr() changed the parameters of the task while it was
+	 * boosted. Fit its period to them now. A task that is not boosted
+	 * gets this fit at the change.
+	 */
+	if (dl_se->dl_new_params && dl_se->dl_kept_period &&
+	    !is_dl_boosted(dl_se))
+		dl_refit_period(dl_se, flags & ENQUEUE_WAKEUP);
+	new_params = dl_se->dl_new_params;
+
 	/*
 	 * Check if a constrained deadline task was activated
 	 * after the deadline but before the next period.
@@ -3053,12 +3110,15 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		 */
 		if (new_params && !is_dl_boosted(dl_se))
 			update_dl_entity(dl_se);
-	} else if (((flags & ENQUEUE_CLASS) || new_params) &&
-		   !is_dl_boosted(dl_se)) {
+	} else if (new_params && !is_dl_boosted(dl_se)) {
 		/*
-		 * Check the runtime left as a wakeup does. The task enters
-		 * the class while it is runnable, or it has dl_new_params
-		 * set. Its runtime left may come from older parameters.
+		 * The runtime left may come from older parameters. Check it
+		 * as a wakeup does. A task that enters the class while it is
+		 * runnable has the flag set. __setparam_dl() clears it when
+		 * dl_setattr_period() fits the period to the new parameters.
+		 * The check here would round the fitted runtime and
+		 * deadline. It could then find an overflow and start a new
+		 * period, which drops the debt.
 		 */
 		update_dl_entity(dl_se);
 	} else if ((flags & ENQUEUE_MOVE) &&
@@ -3069,11 +3129,13 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 
 	/*
 	 * Throttle a task enqueued with no runtime left before its deadline,
-	 * as update_curr_dl_se() would. Otherwise it would run until the
-	 * next tick.
+	 * until its next period, as update_curr_dl_se() would. Otherwise it
+	 * would run until the next tick.
 	 *
-	 * update_dl_revised_wakeup() can leave a task no runtime at a wakeup
-	 * just before its deadline.
+	 * Such a task can wake up just before its deadline, when
+	 * update_dl_revised_wakeup() leaves it no runtime. It can also be
+	 * woken or requeued after sched_setattr() left it no runtime, or
+	 * deboosted.
 	 */
 	if (!dl_server(dl_se) && !is_dl_boosted(dl_se) &&
 	    !dl_entity_is_special(dl_se) && dl_se->dl_runtime &&
@@ -3100,9 +3162,19 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 	 * Also cancel earlier timers, since letting those run is pointless.
 	 */
 	if (dl_se->dl_throttled) {
-		hrtimer_try_to_cancel(&dl_se->dl_timer);
+		cancel_replenish_timer(dl_se);
 		dl_se->dl_defer_armed = 0;
 		dl_se->dl_throttled = 0;
+		/*
+		 * With no runtime left, start a new period now, as a wakeup
+		 * after the next period would. The timer was not started: that
+		 * period has begun already.
+		 */
+		if (!dl_server(dl_se) && !is_dl_boosted(dl_se) &&
+		    dl_se->dl_runtime && dl_se->runtime <= 0) {
+			dl_se->dl_yielded = 0;
+			replenish_dl_new_period(dl_se, rq_of_dl_se(dl_se));
+		}
 	}
 
 	__enqueue_dl_entity(dl_se);
@@ -5314,12 +5386,308 @@ static inline bool dl_task_pi_blocked(struct task_struct *p)
 #endif
 }
 
+/*
+ * Return @a * @b / @c rounded up, capped at @cap. With a raised
+ * sched_deadline_period_max_us, a runtime times a ratio of period to
+ * runtime can exceed 64 bits. mul_u64_u64_div_u64() then traps on
+ * x86-64, so compare with @cap first.
+ */
+static u64 dl_mul_div_cap(u64 a, u64 b, u64 c, u64 cap)
+{
+	if (b > c && a > mul_u64_u64_div_u64(cap, c, b))
+		return cap;
+	return min(mul_u64_u64_div_u64_roundup(a, b, c), cap);
+}
+
+/* The longest wait that sched_setattr() sets, far longer than any period. */
+#define DL_SETATTR_WAIT_MAX	(1ULL << 62)
+
+/*
+ * Fit a period of @dl_se to its new parameters, and keep the debt of the
+ * task across the change. Admission control already counts the new
+ * bandwidth, so repay the debt at that bandwidth. Otherwise, a change could
+ * give the task a new period at once, ahead of the tasks it was admitted
+ * with.
+ *
+ * sched_setattr() changed the parameters from @old_runtime, @old_deadline
+ * and @old_period. At @now, *@start, *@deadline and *@runtime describe the
+ * period in progress under the old parameters. On return, they describe a
+ * period under the new ones.
+ *
+ * These terms are used below:
+ *  - The release of the job is dl_se->release: when its period started.
+ *    A job that goes on across a change keeps it, though *@start moves.
+ *  - The 0-lag time is when the task, served at its old bandwidth since
+ *    *@start, would have received the runtime it used.
+ *  - The debt is the runtime that the old bandwidth gives from @now to
+ *    a 0-lag time ahead. A task with a debt ran ahead of its
+ *    reservation.
+ *  - The repayment is when the new bandwidth, from @now, has supplied
+ *    the debt and the runtime that the job keeps.
+ *
+ * If @run, the task goes on in its current job, with the runtime left
+ * capped at dl_runtime. The next period starts at the repayment. With a
+ * new implicit deadline, the job ends there too.
+ *
+ * A constrained deadline, old or new, adds these rules:
+ *  - A job past its old deadline, or past its release plus dl_deadline,
+ *    keeps no runtime.
+ *  - A job keeps no more than the runtime left of a job of the new
+ *    parameters.
+ *  - Two releases are at least dl_period apart.
+ *
+ * A new constrained deadline adds these rules:
+ *  - The job keeps no more runtime than the new density allows before
+ *    its release plus dl_deadline.
+ *  - A job that keeps runtime ends at max(release + dl_deadline,
+ *    min(repayment, old deadline)). Any other job ends at the earlier
+ *    of its old deadline and @now: it has no demand after @now.
+ *  - A job that ran counts as a whole job of the new parameters. So the
+ *    next period starts no earlier than the end of the job - dl_deadline
+ *    + dl_period. Otherwise, an old job followed closely by new jobs
+ *    could put more demand in a window than either set of parameters
+ *    does.
+ *
+ * Without a job to go on with, the task waits for its next period with no
+ * runtime, or starts it now if it is due. A task @asleep with a new
+ * constrained deadline does not wait: its wakeup starts its next period,
+ * or throttles it until then. Throttling it while it sleeps could waste
+ * a period. Its timer could start a period that ends before the wakeup.
+ * The wakeup would then throttle it until the period after.
+ *
+ * Return true if the task must wait for the new period, with no runtime.
+ */
+static bool dl_setattr_place(struct sched_dl_entity *dl_se, u64 now,
+			     u64 *start, u64 *deadline, s64 *runtime,
+			     u64 old_runtime, u64 old_deadline, u64 old_period,
+			     bool run, bool asleep)
+{
+	u64 dl_runtime = dl_se->dl_runtime;
+	u64 dl_deadline = dl_se->dl_deadline;
+	u64 dl_period = dl_se->dl_period;
+	bool constrained = dl_deadline < dl_period || old_deadline < old_period;
+	u64 release = dl_se->release;
+	u64 zerolag = *start + old_period;
+	u64 debt = 0, keep = 0, used = 0, next = now, end = *deadline;
+
+	/*
+	 * Round against the task, here and below: up for a debt or a
+	 * wait, down for a runtime. A boost can leave more runtime than
+	 * old_runtime. Capping it there still gives no debt, and keeps
+	 * the quotient within 64 bits.
+	 */
+	if (*runtime > 0)
+		zerolag -= mul_u64_u64_div_u64(min_t(u64, *runtime, old_runtime),
+					       old_period, old_runtime);
+	else
+		zerolag += dl_mul_div_cap(-*runtime, old_period, old_runtime,
+					  DL_SETATTR_WAIT_MAX);
+	if (dl_time_before(now, zerolag))
+		debt = mul_u64_u64_div_u64_roundup(zerolag - now, old_runtime, old_period);
+
+	if (*runtime < (s64)old_runtime)
+		used = old_runtime - max_t(s64, *runtime, 0);
+
+	if (run && *runtime > 0) {
+		if (!constrained) {
+			keep = min_t(u64, *runtime, dl_runtime);
+		} else if (dl_time_before(now, *deadline) &&
+			   dl_time_before(now, release + dl_deadline)) {
+			if (used < dl_runtime)
+				keep = min_t(u64, *runtime, dl_runtime - used);
+			if (dl_deadline < dl_period)
+				keep = min(keep, mul_u64_u64_div_u64(release + dl_deadline - now,
+								     dl_runtime, dl_deadline));
+		}
+	}
+
+	next += dl_mul_div_cap(debt + keep, dl_period, dl_runtime, DL_SETATTR_WAIT_MAX);
+	if (dl_deadline < dl_period && keep) {
+		if (dl_time_before(next, end))
+			end = next;
+		if (dl_time_before(end, release + dl_deadline))
+			end = release + dl_deadline;
+	}
+	if (constrained && dl_time_before(next, release + dl_period))
+		next = release + dl_period;
+	/* A job that keeps no runtime has no demand after now. */
+	if (!keep && dl_time_before(now, end))
+		end = now;
+	/* A job that ran counts as a whole job: see above. */
+	if (dl_deadline < dl_period && (keep || used) &&
+	    dl_time_before(next, end - dl_deadline + dl_period))
+		next = end - dl_deadline + dl_period;
+	/*
+	 * The steps above can move next later at each change. Cap the wait,
+	 * so that repeated changes cannot make the timer of the task wrap.
+	 */
+	if (dl_time_before(now + DL_SETATTR_WAIT_MAX, next)) {
+		next = now + DL_SETATTR_WAIT_MAX;
+		if (dl_time_before(next, end))
+			end = next;
+	}
+
+	if (keep) {
+		*runtime = keep;
+		*start = next - dl_period;
+		*deadline = dl_deadline < dl_period ? end : next;
+		return false;
+	}
+	*runtime = 0;
+	if (asleep && dl_deadline < dl_period) {
+		if (dl_time_before(next, now))
+			next = now;
+		*start = next - dl_period;
+		dl_se->release = *start;
+		*deadline = *start + dl_deadline;
+		return false;
+	}
+	if (!dl_time_before(now, next)) {
+		*start = now;
+		dl_se->release = now;
+		*deadline = now + dl_deadline;
+		*runtime = dl_runtime;
+		return false;
+	}
+	*start = next - dl_period;
+	dl_se->release = *start;
+	*deadline = *start + dl_deadline;
+	return true;
+}
+
+/*
+ * Fit the period in progress of @dl_se to its parameters, by the rules
+ * of dl_setattr_place(). The period was set with @old_runtime,
+ * @old_deadline and @old_period. A task that must wait for its next
+ * period is throttled until then. A task @asleep keeps no runtime.
+ *
+ * The caller holds the rq lock and has updated the rq clock. The task
+ * is not on its dl_rq.
+ */
+static void dl_fit_period(struct sched_dl_entity *dl_se, u64 old_runtime,
+			  u64 old_deadline, u64 old_period, bool asleep)
+{
+	struct rq *rq = rq_of_dl_se(dl_se);
+	u64 now = rq_clock(rq);
+
+	/*
+	 * start_dl_timer() does not move a queued timer: cancel it first. If
+	 * its handler is already running, the cancel fails. The handler then
+	 * waits for the rq lock. It finds the task no longer throttled, or
+	 * the timer queued again below, and returns. A timer queued again
+	 * before this keeps its earlier expiry: start_dl_timer() leaves it.
+	 */
+	cancel_replenish_timer(dl_se);
+	/* A yield gave up the rest of the old period only. */
+	dl_se->dl_yielded = 0;
+	if (!dl_setattr_place(dl_se, now, &dl_se->period_start, &dl_se->deadline,
+			      &dl_se->runtime, old_runtime, old_deadline,
+			      old_period, !dl_se->dl_throttled && !asleep, asleep)) {
+		dl_se->dl_throttled = 0;
+		return;
+	}
+
+	/*
+	 * The next period is ahead, so the timer can be armed. The task
+	 * stays off the dl_rq when it is enqueued. If it is running,
+	 * reschedule, as a throttle in update_curr_dl_se() does.
+	 */
+	trace_sched_dl_throttle_tp(dl_se, cpu_of(rq), dl_get_type(dl_se, rq));
+	dl_se->dl_throttled = 1;
+	if (WARN_ON_ONCE(!start_dl_timer(dl_se)))
+		replenish_dl_entity(dl_se);
+	if (task_current_donor(rq, dl_task_of(dl_se)))
+		resched_curr(rq);
+}
+
+/*
+ * Fit the period in progress of @dl_se to its new parameters, with
+ * dl_fit_period(). @old_runtime, @old_deadline and @old_period are the
+ * parameters before sched_setattr() changed them. If @dl_se records the
+ * parameters of a period kept across a boost, the period has those.
+ * @pending tells that a wakeup check was already due.
+ *
+ * Treat a task blocked on an rt_mutex as awake. The chain walk copies
+ * its deadline into its waiter node before any wakeup, so that deadline
+ * must be right at once.
+ *
+ * A boosted task runs on the reservation of its donor. Leave its period
+ * as it is, and record the parameters of that period. Its first enqueue
+ * after the deboost fits the period with dl_refit_period(). A task with
+ * @pending set gets the wakeup check instead.
+ *
+ * Return true if the runtime left still needs the check that a wakeup
+ * does, or the period still needs a fit. This is the case for a task
+ * with no period in progress: its next enqueue checks it. It is also the
+ * case for a boosted task. Return false for any other task: it is now
+ * in a period of the new parameters. A wakeup check would round its
+ * runtime and deadline to about a microsecond. It could then find an
+ * overflow and start a new period, which would drop the debt.
+ *
+ * The caller holds the rq lock and the pi_lock of the task, and has
+ * updated the rq clock. The task is not on its dl_rq: every caller runs
+ * inside a change of the task, which dequeues it first.
+ */
+static bool dl_setattr_period(struct sched_dl_entity *dl_se, u64 old_runtime,
+			      u64 old_deadline, u64 old_period, bool pending)
+{
+	struct task_struct *p = dl_task_of(dl_se);
+	bool asleep = !task_on_rq_queued(p) && !dl_task_pi_blocked(p);
+
+	if (dl_se->dl_kept_period) {
+		old_runtime = dl_se->dl_kept_runtime;
+		old_deadline = dl_se->dl_kept_deadline;
+		old_period = dl_se->dl_kept_period;
+	}
+
+	if (!dl_se->deadline || !dl_se->dl_runtime || !old_runtime || !old_period)
+		return true;
+
+	if (is_dl_boosted(dl_se)) {
+		if (!pending) {
+			dl_se->dl_kept_runtime = old_runtime;
+			dl_se->dl_kept_deadline = old_deadline;
+			dl_se->dl_kept_period = old_period;
+		}
+		return true;
+	}
+
+	dl_se->dl_kept_period = 0;
+	dl_fit_period(dl_se, old_runtime, old_deadline, old_period, asleep);
+	return false;
+}
+
+/*
+ * Fit the period that @dl_se kept across a boost to its parameters, as
+ * sched_setattr() does for a task that is not boosted. Without this
+ * fit, the task keeps the next period that its debt gave at the old
+ * bandwidth. With a tiny old dl_runtime, that period can be days ahead.
+ * At a wakeup, the task is @asleep. If the fit does not throttle it,
+ * the wakeup then checks its runtime left.
+ *
+ * The caller holds the rq lock and has updated the rq clock. The task
+ * is not on its dl_rq.
+ */
+static void dl_refit_period(struct sched_dl_entity *dl_se, bool asleep)
+{
+	u64 old_runtime = dl_se->dl_kept_runtime;
+	u64 old_deadline = dl_se->dl_kept_deadline;
+	u64 old_period = dl_se->dl_kept_period;
+
+	dl_se->dl_kept_period = 0;
+	dl_se->dl_new_params = 0;
+	dl_fit_period(dl_se, old_runtime, old_deadline, old_period, asleep);
+}
+
 #ifdef CONFIG_RT_MUTEXES
 /*
  * Check the runtime left of @p now, as a wakeup does, before
  * rt_mutex_adjust_pi() copies the deadline of @p into the waiter of @p.
  * __sched_setscheduler() calls rt_mutex_adjust_pi() next. Do it only if
- * @p waits on an rt_mutex and has dl_new_params set.
+ * @p waits on an rt_mutex and has dl_new_params set. dl_setattr_period()
+ * has already fitted a blocked task with a period in progress. This
+ * function covers a task that had none, or that came back to the class
+ * with the same parameters.
  *
  * Leave the flag set in three cases. A later event takes the new
  * parameters into account:
@@ -5348,18 +5716,26 @@ void dl_check_blocked_params(struct task_struct *p)
 #endif /* CONFIG_RT_MUTEXES */
 
 /*
- * This function initializes the sched_dl_entity of a newly becoming
- * SCHED_DEADLINE task.
- *
- * Only the static values are considered here, the actual runtime and the
- * absolute deadline will be properly calculated when the task is enqueued
- * for the first time with its new policy.
+ * Set the deadline parameters of @p from @attr. A task new to the class
+ * gets its runtime and its absolute deadline at its first enqueue with
+ * its new policy. For a task with a period in progress, fit that period
+ * to the new parameters with dl_setattr_period().
  */
 void __setparam_dl(struct task_struct *p, const struct sched_attr *attr)
 {
 	struct sched_dl_entity *dl_se = &p->dl;
+	u64 period = attr->sched_period ?: attr->sched_deadline;
+	u64 old_runtime = dl_se->dl_runtime;
+	u64 old_deadline = dl_se->dl_deadline;
+	u64 old_period = dl_se->dl_period;
+	bool pending = dl_se->dl_new_params && !dl_se->dl_kept_period;
 	bool held;
 
+	if (attr->sched_runtime != dl_se->dl_runtime ||
+	    attr->sched_deadline != dl_se->dl_deadline ||
+	    period != dl_se->dl_period)
+		dl_se->dl_new_params = 1;
+
 	held = dl_se_holds_bw(dl_se);
 	dl_se->dl_runtime = attr->sched_runtime;
 	dl_se->dl_deadline = attr->sched_deadline;
@@ -5371,6 +5747,31 @@ void __setparam_dl(struct task_struct *p, const struct sched_attr *attr)
 	else if (!dl_se_holds_bw(dl_se) && held)
 		atomic_dec(&dl_nr_bw_tasks);
 	dl_se->dl_density = to_ratio(dl_se->dl_deadline, dl_se->dl_runtime);
+	/*
+	 * Fit the period in progress to the new parameters. Then clear
+	 * dl_new_params if the runtime left needs no check. Keep it if it
+	 * was set before this change: that check is still due.
+	 */
+	if (dl_se->dl_new_params &&
+	    !dl_setattr_period(dl_se, old_runtime, old_deadline, old_period,
+			       pending) &&
+	    !pending)
+		dl_se->dl_new_params = 0;
+
+	/*
+	 * Arm the inactive timer of a task asleep in the class again, from the
+	 * period set above. It was armed for the 0-lag time of the old period.
+	 * dl_change_utilization() cancels it when dl_bw changes.
+	 * sched_dl_overflow() does not call it when dl_bw stays the same. If
+	 * its handler is already running, it releases the bandwidth.
+	 */
+	if (dl_prio(p->prio) && !is_dl_boosted(dl_se) &&
+	    dl_se->dl_non_contending &&
+	    hrtimer_try_to_cancel(&dl_se->inactive_timer) == 1) {
+		dl_se->dl_non_contending = 0;
+		put_task_struct(p);
+		task_non_contending(dl_se, true);
+	}
 }
 
 void __getparam_dl(struct task_struct *p, struct sched_attr *attr, unsigned int flags)
@@ -5485,6 +5886,7 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_defer_armed		= 0;
 	dl_se->dl_bw_oncpu		= 0;
 	dl_se->dl_new_params		= 0;
+	dl_se->dl_kept_period		= 0;
 }
 
 /*
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 838508c45681..0d392483cabb 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -230,15 +230,31 @@ static void __setscheduler_params(struct task_struct *p,
 		const struct sched_attr *attr)
 {
 	int policy = attr->sched_policy;
+	bool enters_dl;
 
 	if (policy == SETPARAM_POLICY)
 		policy = p->policy;
 
+	enters_dl = dl_policy(policy) && !dl_policy(p->policy);
 	p->policy = policy;
 
-	if (dl_policy(policy))
+	if (dl_policy(policy)) {
+		u64 period = attr->sched_period ?: attr->sched_deadline;
+		bool same = attr->sched_runtime == p->dl.dl_runtime &&
+			    attr->sched_deadline == p->dl.dl_deadline &&
+			    period == p->dl.dl_period;
+
 		__setparam_dl(p, attr);
-	else if (fair_policy(policy))
+		/*
+		 * Set dl_new_params on a task that comes back to the class
+		 * with the same parameters, so that its runtime left is
+		 * checked as at a wakeup. Before its 0-lag time, such a task
+		 * still has its old runtime and deadline. With new parameters,
+		 * __setparam_dl() has fitted its period to them.
+		 */
+		if (enters_dl && same)
+			p->dl.dl_new_params = 1;
+	} else if (fair_policy(policy))
 		__setparam_fair(p, attr);
 
 	/* rt-policy tasks do not have a timerslack */
diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index 41a00888c91f..a7037dd07e60 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -1234,17 +1234,17 @@ static long long bw_of(uint64_t runtime, uint64_t period)
 }
 
 /*
- * A deadline task of 20ms every 100ms runs 10ms of a new period, then
- * sleeps. The main thread changes its parameters, then switches it to
- * SCHED_OTHER. task_non_contending() computes its 0-lag time from the
- * 10ms left and the new parameters. The root domain keeps the new
- * bandwidth in its total_bw until then.
- *  - Changed to 5ms every 100ms, the 10ms left overflow the new
- *    parameters. The 0-lag time has passed. The bandwidth must be
- *    released at once. The old parameters would keep it about 40ms more.
- *  - Changed to 50ms every 100ms, the 10ms left fit. The 0-lag time is
- *    20ms before the deadline, about 70ms ahead. The bandwidth must still
- *    be counted right after the switch, and released after the deadline.
+ * A deadline task of 20ms every 100ms runs 10ms at the start of a new
+ * period, then sleeps. In those 10ms, its bandwidth gave it 2ms: it ran
+ * 8ms ahead. The main thread changes its parameters, then switches it
+ * to SCHED_OTHER. The change keeps the 8ms as a debt, repaid at the new
+ * bandwidth. The inactive timer releases the bandwidth once the debt
+ * is repaid. Until then, the root domain counts the new bandwidth in its
+ * total_bw:
+ *  - changed to 5ms every 100ms, for about 160ms;
+ *  - changed to 50ms every 100ms, for about 16ms.
+ * The bandwidth must be counted right after the switch, and released
+ * within 300ms.
  */
 static int params_switched_asleep(void)
 {
@@ -1269,16 +1269,16 @@ static int params_switched_asleep(void)
 			ret = KSFT_FAIL;
 		} else {
 			bw = total_bw_of(cpu);
-			want = base + (i ? bw_of(rt[i] * NSEC_PER_MSEC, PERIOD) : 0);
+			want = base + bw_of(rt[i] * NSEC_PER_MSEC, PERIOD);
 			if (bw != want) {
 				ksft_print_msg("%llums every 100ms: total_bw %lld after the switch, %lld expected\n",
 					       (unsigned long long)rt[i], bw, want);
 				ret = KSFT_FAIL;
 			}
-			sleep_ns(PERIOD);	/* past the deadline */
+			sleep_ns(3 * PERIOD);	/* past the 0-lag time */
 			bw = total_bw_of(cpu);
 			if (ret == KSFT_PASS && bw != base) {
-				ksft_print_msg("%llums every 100ms: total_bw %lld after the deadline, %lld expected\n",
+				ksft_print_msg("%llums every 100ms: total_bw %lld after the 0-lag time, %lld expected\n",
 					       (unsigned long long)rt[i], bw, base);
 				ret = KSFT_FAIL;
 			}
-- 
2.47.3

