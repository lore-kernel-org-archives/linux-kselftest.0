Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532975;
	b=PyBaazV1ntBlWGYZ0lg7I6kuGjnTemO7Q9O1LXyB6dbX7Vzl0TUmSMvdTgsBZI4QF6CE
	 x00wfU5eEq3NUOxBq9x+SZcVWiTWS1+dczfAaDIU/kbj4cQndIBcMB+WGUOR4B48cg6oH
	 6zHWOs8zohRD1Qi2Sw82pQyWq23yGk8nY2kQ5XQI/EDX/yIdD6LztfM8yadiQQ8uUbWmm
	 28OzCbwCJY7YBBQTzvrTYKPwzaF/A1q7sCgZI1NbBg55ioWjDFdvt2dh6H067LbBmsdC+
	 3M4l+D6suiNSfbl46lSURJ26YkbmCy1lFk6JJ3o6IRKk5pG3nmNbEJFFZOGoe/C0V2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532975;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IxjN/yf386XhHHxeyEysBiAX4YSFJQ53FYbn5yKuwFQ=;
	b=bXUS8+R5qTvClFx6iCt+TyHMGmDH/lY3W+tcudxv0Y4XifAB4TSl1o00iSkr3u7LIDOn
	 9C2PHse5KRSxWlNbyiKdeudIioPuNifLh2vjSHwQqRcbBuzo1nYb+0AmS3mIpMzmlKGZs
	 OCX2UZrAS7rIH9SqcdaIfwXhGGmNXjPh5S4IuEPeH3pmXuUk5sKDjlh0RVNJj44PBdEha
	 /jFqCNNu7IW1nnEu+1BBabyewi8rAqmD6HyK9Utt+08mWC0u111lZuYtucXlQ7ThwUyGN
	 fGGz7rKCNgn6N+zEWZsqjeoT4FZbiTJ4Ni8no89BkeQZ/C+b8ufALIRlU8CnfKuXkgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=aw8uVT1Z;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88722606A680;
	Thu, 17 Dec 2026 18:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88722606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=aw8uVT1Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797532973;
	bh=IxjN/yf386XhHHxeyEysBiAX4YSFJQ53FYbn5yKuwFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aw8uVT1ZfRMyfNZAR3MYo5Dy1wPML3zbcYpTc/oagfqaH+Z28kMIH9Q3fqKQaGQih
	 x71r61BctuQ2zLVy5whY0+phSTa1G1Z6j7CtAc9x1jvP11Qy87gCxfwk0jvZKZL3qj
	 guhUuJ4dbqcRsjpeO5ln1+kENI9lOBFFYv9LTbP8f/KaPpclsazqMwdoOWGTkUogNu
	 WKeuLqh02pcTOdzqc/UcCwJ3FUsd64gYK/6AYUJzBIG5BOl88+QMVq+BL8hp4JMPdO
	 SqFrdXDg3M8rt+eGqiVJkN//KR9e7BHaMxlRPuGFNVJU9Q5nqqG5/GcmnZIlzvIOQv
	 DBEsEU28fYlrw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr05n54bCzhfl;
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
Subject: [PATCH v4 4/8] locking/rtmutex: Do not stop the chain walk at an owner whose top waiter changed
Date: Thu, 17 Dec 2026 13:42:47 -0500
Message-ID: <20261217184253.949709-5-mathieu.desnoyers@efficios.com>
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

rt_mutex_adjust_prio_chain() stops the walk at an owner when the top
waiter of the previous lock is not the owner's top pi waiter. The check
assumes that the owner's priority does not depend on this waiter. But
the walk can have just lowered this waiter below another pi waiter. The
owner's priority then dropped, and the walk stops anyway.

For example, O and M are SCHED_OTHER tasks. A task points to the lock
it waits on, and a lock points to its owner:

    W (FIFO 50) -> L3 -> M -> L2 -> O
                         ^
                         |
    Z (FIFO 20) -> L1 ---+

M and O run at 50, the priority of W.

Then another task sets W to SCHED_OTHER with sched_setscheduler(). The
walk from W gives M the priority of Z, 20. W is still the top waiter of
L3, but Z is now the top pi waiter of M. So the walk stops at M. O
keeps running at 50 instead of 20 until it releases L2.

A waiter which times out hits the same check one owner later.
remove_waiter() lowers the first owner itself, then starts the walk
there with no top waiter. So on a chain of three owners, the walk can
stop at the second one.

Fix this by removing the check. At the same owner, the next check still
stops the walk when the owner's waiter on the next lock already has the
owner's priority. With deadlock detection on, that check stops only the
requeueing, like the removed check.

The top_waiter_moves and top_waiter_moves_timeout cases of
futex_lock_pi_inherit fail without this patch and pass with it, with
and without PREEMPT_RT.

The Sashiko AI review of a series on SCHED_DEADLINE found this bug.

Fixes: 23f78d4a03c5 ("[PATCH] pi-futex: rt mutex core")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/locking/rtmutex.c | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 9944e00c9806..e9f1acd12974 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -806,23 +806,14 @@ static int __sched rt_mutex_adjust_prio_chain(struct task_struct *task,
 	 * Drop out, when the task has no waiters. Note,
 	 * top_waiter can be NULL, when we are in the deboosting
 	 * mode!
+	 *
+	 * Do not stop when top_waiter is not the top pi waiter of @task.
+	 * The requeue [11] can have just moved it below another pi waiter,
+	 * and then the priority of @task dropped. The check below handles
+	 * the case where the priority of @task did not change.
 	 */
-	if (top_waiter) {
-		if (!task_has_pi_waiters(task))
-			goto out_unlock_pi;
-		/*
-		 * If deadlock detection is off, we stop here if we
-		 * are not the top pi waiter of the task. If deadlock
-		 * detection is enabled we continue, but stop the
-		 * requeueing in the chain walk.
-		 */
-		if (top_waiter != task_top_pi_waiter(task)) {
-			if (!detect_deadlock)
-				goto out_unlock_pi;
-			else
-				requeue = false;
-		}
-	}
+	if (top_waiter && !task_has_pi_waiters(task))
+		goto out_unlock_pi;
 
 	/*
 	 * If the waiter priority is the same as the task priority
-- 
2.47.3

