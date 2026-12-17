Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532975;
	b=QqGStB6Tnt3q7dvrDno6OLVXe2TnDkeBYdmqQoJv0/uFHXD6B+oi7oetixes4gKsCECA
	 Z9tJvALD8pq5aUYsDxu7+QRrkWQgy63XPww/zzclX64Uk0oTRsbcVTZP9fHfDjtD5qgdB
	 bPN1q54z+vxlcOuQpBo1L5pmw2I4iAOYc2VtH75vhcevKreq8KiqT8/3KJ0mLrriAaHfH
	 KR1xEtnLbHsXoptCF3FYK7j6IYGCk8v9fj/ZR61JSkVNAQHFErZHTs8TBcYvHtefdmMxi
	 zmapXjjSCNIGhWW8OJYNH8eBCjA9V6WwKbriH8cYx4Z4ljANPONb1YV+otOKno+NjnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532975;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qKKLmS2euGyaY97pbe44WW0KTnyBrDHET9xPOtsfuPU=;
	b=vL764gEcnid1xhJc073533vo9fuT6iSZhNV5VlfkyH1OlyA+EGMSEBm3FZUEAk7V9ocz
	 XEocI1uteRCORMV46hPpnFMTrGkB60um48pWuhLPd9RIG6Z7UxmQIg0FXhef2k6JEVTBI
	 k1giTIMlws0OKaH6lSJjiir5r78FVeFGgD5CcQ+VNmywowFpS6kTH8xaMDreJzo0qaaNG
	 tCJQ9dLPjUWsWjo1rQbnoBZBLAMeVFVijycDiAHl5zlDlJNiHyIncnhJXr1TvKHEeJ7N7
	 uXVYZENTOxrk/hF9Jfs1ZpHzqcUPMBjUcndmBKbgXxpGVl6WQLt5bHZ1FEWc/gFDJPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=k3MXRm2D;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563CA606A33A;
	Thu, 17 Dec 2026 18:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 563CA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=k3MXRm2D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797532973;
	bh=qKKLmS2euGyaY97pbe44WW0KTnyBrDHET9xPOtsfuPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=k3MXRm2DV2Z5YccjYog+Qs8H+MC0Y8+mEptDx5IsC7zYG6CF4js0C3iAgMPn8lSq2
	 5TwB1PPEMyxji9meqfpieArXeTYPodhg1BqzxAxS6vnum7KPb3zyZlHPVieQgnPkTQ
	 NDv7ZpLzqWhMNkZnjWZN4LaOEU3tZnvS7oAXE39ZZ4lBSoyzwIupqjR+8nPe0Isuvu
	 inIe0lL/+G68TevXyFfd61CvNXTkJWhV4sQz96gkrJGHNaLNk2lGaHq/tNXTVrLRD/
	 SfgftnNS8AJeyw/oLljw33+UnbO1Swq11wkyEB3ZSqvTyWKPydt+szhtQk5EiBkSz2
	 hAZ+AN6hot9VQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr05n46Xszhfk;
	Thu, 17 Dec 2026 13:42:53 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	will@kernel.org,
	boqun@kernel.org,
	longman@redhat.com,
	rostedt@goodmis.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	dvhart@infradead.org,
	dave@stgolabs.net,
	andrealmeid@igalia.com,
	shuah@kernel.org,
	juri.lelli@redhat.com,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 3/8] locking/rtmutex: Clone the sort keys in rt_mutex_enqueue_pi()
Date: Thu, 17 Dec 2026 13:42:46 -0500
Message-ID: <20261217184253.949709-4-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
References: <20261217184253.949709-1-mathieu.desnoyers@efficios.com>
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

Only the top waiter of an rt_mutex is in its owner's pi_waiters.
Commit f7853c342418 ("locking/rtmutex: Fix task->pi_waiters integrity")
gave each waiter two copies of its sort keys. waiter->tree sorts the
waiters of a lock, under its wait_lock. The owner can hold several
locks, so one wait_lock cannot protect its pi_waiters. waiter->pi_tree
sorts them, under the owner's pi_lock. That commit copies the keys when
a task blocks, and in the chain walk for a new top waiter.

It missed two other places. A waiter which is not the top waiter keeps
old pi_tree keys when its priority changes. remove_waiter() and
try_to_take_rt_mutex() can later add it to pi_waiters as the new top
waiter, without a new copy.

For example, L1 and L2 are PI futexes. A task points to the lock it
waits on, and a lock points to its owner:

  W1 (FIFO 80, timed) -> L1 -> O (SCHED_OTHER)
                         ^     ^
  W2 (FIFO 70) ----------+     |
                               |
  W3 (FIFO 50) -> L2 ----------+

Another task sets W2 to SCHED_FIFO 10. Its pi_tree keys keep FIFO 70.
Then W1 times out. remove_waiter() adds W2 to O's pi_waiters, ahead of
W3. O inherits the current priority of W2, SCHED_FIFO 10.

This is a priority inversion: O runs below the priority of W3, which
waits for it. It needs no race.

Fix this by copying the keys in rt_mutex_enqueue_pi(). All callers hold
the wait_lock and the owner's pi_lock, as waiter_clone_prio() requires.
Remove the three copies the callers made.

With this patch, O runs at SCHED_FIFO 50. The futex_lock_pi_inherit
selftest, added later in this series, tests this example
(promoted_waiter). It fails on v7.4-rc1 without this patch.

Fixes: f7853c342418 ("locking/rtmutex: Fix task->pi_waiters integrity")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: stable@vger.kernel.org
---
 kernel/locking/rtmutex.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 0ea27f442d03..9944e00c9806 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -517,6 +517,8 @@ rt_mutex_enqueue_pi(struct task_struct *task, struct rt_mutex_waiter *waiter)
 {
 	lockdep_assert_held(&task->pi_lock);
 
+	/* @waiter->tree can change while @waiter is not in pi_waiters. */
+	waiter_clone_prio(waiter, task);
 	rb_add_cached(&waiter->pi_tree.entry, &task->pi_waiters, __pi_waiter_less);
 }
 
@@ -1005,7 +1007,6 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 		 * and adjust the priority of the owner.
 		 */
 		rt_mutex_dequeue_pi(task, prerequeue_top_waiter);
-		waiter_clone_prio(waiter, task);
 		rt_mutex_enqueue_pi(task, waiter);
 		rt_mutex_adjust_prio(lock, task);
 
@@ -1022,7 +1023,6 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 		 */
 		rt_mutex_dequeue_pi(task, waiter);
 		waiter = rt_mutex_top_waiter(lock);
-		waiter_clone_prio(waiter, task);
 		rt_mutex_enqueue_pi(task, waiter);
 		rt_mutex_adjust_prio(lock, task);
 	} else {
@@ -1243,7 +1243,6 @@ static int __sched task_blocks_on_rt_mutex(struct rt_mutex_base *lock,
 	waiter->task = task;
 	waiter->lock = lock;
 	waiter_update_prio(waiter, task);
-	waiter_clone_prio(waiter, task);
 
 	/* Get the top priority waiter on the lock */
 	if (rt_mutex_has_waiters(lock))
-- 
2.47.3

