Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532976;
	b=131WGopW+VNy3sKEf5UaKqKgFTnlgrzx5sSaK2TFbyyDM5J9zFaOOuCSzz4iU5d32TDk
	 d+K0IkQJri7RQQnQnP4oFqFrK+AWKqGh5G1L02QPpIU494IItq0hazoGEmmgRqLoewahn
	 /BxtYVTC7VYDAON+x3SGwOa8WS2HvjKPj+N132G8Dvumb9xqAY0rl6hUHSu8fQlQyyYrC
	 ZfUUa9OXNT3zu9Ef6GsJV8FHUlqf338AoGkJ8mPb3/QiYFOmMA4XytSt37+FmDdscmh66
	 EsqJGNU4U6ewbr0P7QjhIDPzkU6wek0yOQUnIWPNiG+F7vtUeJEZ+uMPMe7lQCo4sEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532976;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p//qSekJHhBkMkzn7dkAlo+qc+Z2ZRYi+LTpP2bqzGM=;
	b=jJ+2VtDGv6vTSj1aZxU7cpWe8BDtvXKZZOH7BoIlXLtKPyuV/0q71M4XHl34OlKVr72G
	 yo3jFNW5/JScYJfRR6ieasNWNKuGUbR+vDjq+8dr1lLCQ/RR2Jj0O/0xJp4oxSVt72PDd
	 MOvP8iFgzgo71BuitunvF7gEphDA9scw9v2FVt5artV2af4UEskOfwcWsn0i4b86iYHDp
	 Znsm4/W/Oub99qxzODxs/xLvZyJCbv1yQdhphB4n0XGXqfWq8YO70lAq72nwh3xkSbMA8
	 jESNGZzvz113NAPkj5KUDkHlx/FmHSqO4p0GmMD98HbkZDaXvD8n3i13SVc8wp22vYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Go+gs1jD;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B039E606A6A4;
	Thu, 17 Dec 2026 18:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B039E606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Go+gs1jD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797532974;
	bh=p//qSekJHhBkMkzn7dkAlo+qc+Z2ZRYi+LTpP2bqzGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Go+gs1jDx4M5Aqi/W6uRdnsLc8J5bPl3ENaol62uuQlef6Ea7g+fEtsXiLfMTxMXG
	 US5yWWHKC9203GLJS/jny3I6mO+zhY8p4/XQ7QczL4yJyc68XLDoZ0vH9XH7IY6l8T
	 ghXH1BRTsDp5qrdQL3xnGrpADOGyIupjTmU6BoSEJEbWeWcCXm+dRg+8sGt/EGFrr8
	 QQeJJmZuKN9E0zci/y/tlvKnl+1BA5g5R7Eb0a8SFQDpiShU4fdQDx8gVXYIPADn/V
	 NISXDqixlK32hMvO+MyGmgrPHd2pBAAsYUqkHCs1Shy/kvZ7+a0rSxCgXP817CRwE4
	 yLvivVtjCIKWQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr05p20rCzgrN;
	Thu, 17 Dec 2026 13:42:54 -0500 (EST)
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
Subject: [PATCH v4 8/8] selftests/futex: Test a chain walk past a moved top waiter
Date: Thu, 17 Dec 2026 13:42:51 -0500
Message-ID: <20261217184253.949709-9-mathieu.desnoyers@efficios.com>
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

Add two cases to futex_lock_pi_inherit. In both, the top waiter of an
owner changes to a waiter on another lock of that owner. Every owner up
the chain must then run at the priority of that waiter. The comments
above the cases give the scenarios.

- top_waiter_moves uses a chain of two owners. Another thread sets the
  top waiter of the first owner to SCHED_OTHER.
- top_waiter_moves_timeout uses a chain of three owners. The top waiter
  of the first owner times out. The top waiter changes at the second
  owner.

Both cases need "locking/rtmutex: Do not stop the chain walk at an owner
whose top waiter changed". Without it, both cases fail with and without
PREEMPT_RT. The last owner of the chain then stays at SCHED_FIFO 50.
With it, both cases pass.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../futex/functional/futex_lock_pi_inherit.c  | 112 +++++++++++++++++-
 1 file changed, 110 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
index f1068d76d811..773b8ff0d683 100644
--- a/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
+++ b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
@@ -7,8 +7,11 @@
  *
  * - The priority each owner runs at. A waiter blocks, times out, gets a
  *   signal or changes its priority. The owner's priority must follow.
- *   This is also checked along a chain of owners, and when a waiter
- *   becomes the top waiter of its lock.
+ *   This is also checked:
+ *   - along a chain of owners;
+ *   - when a waiter becomes the top waiter of its lock;
+ *   - when the top waiter of an owner changes to a waiter on another
+ *     lock that the owner holds.
  * - FUTEX_LOCK_PI refuses a lock cycle, and a chain deeper than
  *   max_lock_depth, with EDEADLK.
  * - A timeout or a signal still ends a wait in time when the owner keeps
@@ -423,6 +426,111 @@ TEST(promoted_waiter)
 	EXPECT_EQ(join(&w3), 0);
 }
 
+/*
+ * A chain walk must go on past an owner whose top waiter changes to a
+ * waiter on another lock that the owner holds.
+ *
+ * O and M are SCHED_OTHER threads. A thread points to the lock it waits
+ * on, and a lock points to its owner:
+ *
+ *   W (FIFO 50) -> L3 -> M -> L2 -> O
+ *                        ^
+ *                        |
+ *   Z (FIFO 20) -> L1 ---+
+ *
+ * W is the top waiter of M, so M and O run at 50. The main thread sets W
+ * to SCHED_OTHER. Z is then the top waiter of M, and M runs at 20. The
+ * chain walk of sched_setscheduler() must go on to O, which must then run
+ * at 20 too.
+ */
+TEST(top_waiter_moves)
+{
+	futex_t l1 = FUTEX_INITIALIZER, l2 = FUTEX_INITIALIZER;
+	futex_t l3 = FUTEX_INITIALIZER;
+	struct pi_thread o, m, w, z;
+
+	if (!pi_supported())
+		SKIP(return, "PI futexes not supported");
+	if (!can_fifo())
+		SKIP(return, "SCHED_FIFO not permitted: %s", strerror(errno));
+	release_word = 0;
+	pi_thread_init(&o, &l2, NULL, NULL, 0, 0);
+	ASSERT_TRUE(start_pi_thread(&o, "o"));
+	pi_thread_init(&m, &l1, &l3, &l2, 0, 0);
+	ASSERT_TRUE(start_pi_thread(&m, "m"));
+	pi_thread_init(&w, NULL, NULL, &l3, 50, 0);
+	ASSERT_TRUE(start_pi_thread(&w, "w"));
+	EXPECT_EQ(wait_prio(o.tid, PRIO_FIFO(50)), PRIO_FIFO(50));
+	pi_thread_init(&z, NULL, NULL, &l1, 20, 0);
+	ASSERT_TRUE(start_pi_thread(&z, "z"));
+	ASSERT_EQ(set_fifo(w.tid, 0), 0);
+	EXPECT_EQ(wait_prio(m.tid, PRIO_FIFO(20)), PRIO_FIFO(20));
+	EXPECT_EQ(wait_prio(o.tid, PRIO_FIFO(20)), PRIO_FIFO(20))
+		TH_LOG("the chain walk stopped at M");
+	release_all();
+	EXPECT_EQ(join(&o), 0);
+	EXPECT_EQ(join(&m), 0);
+	EXPECT_EQ(m.ret, 0);
+	EXPECT_EQ(join(&w), 0);
+	EXPECT_EQ(join(&z), 0);
+}
+
+/*
+ * The same with a timeout, one owner further up the chain.
+ *
+ * M, O and P are SCHED_OTHER threads. W waits with a timeout:
+ *
+ *   W (FIFO 50) -> L1 -> M -> L2 -> O -> L4 -> P
+ *                                   ^
+ *                                   |
+ *              Y (FIFO 30) -> L3 ---+
+ *
+ * M, O and P run at 50. When W times out, remove_waiter() lowers M to
+ * its own priority, then walks the chain from M. Y is then the top
+ * waiter of O, and O runs at 30. The walk must go on to P, which must
+ * then run at 30 too. The chain needs three owners. The walk starts
+ * after M is lowered, so O is the first owner where it can stop too
+ * early.
+ */
+TEST(top_waiter_moves_timeout)
+{
+	futex_t l1 = FUTEX_INITIALIZER, l2 = FUTEX_INITIALIZER;
+	futex_t l3 = FUTEX_INITIALIZER, l4 = FUTEX_INITIALIZER;
+	struct pi_thread p, o, m, y, w;
+
+	if (!pi_supported())
+		SKIP(return, "PI futexes not supported");
+	if (!can_fifo())
+		SKIP(return, "SCHED_FIFO not permitted: %s", strerror(errno));
+	release_word = 0;
+	pi_thread_init(&p, &l4, NULL, NULL, 0, 0);
+	ASSERT_TRUE(start_pi_thread(&p, "p"));
+	pi_thread_init(&o, &l2, &l3, &l4, 0, 0);
+	ASSERT_TRUE(start_pi_thread(&o, "o"));
+	pi_thread_init(&m, &l1, NULL, &l2, 0, 0);
+	ASSERT_TRUE(start_pi_thread(&m, "m"));
+	pi_thread_init(&y, NULL, NULL, &l3, 30, 0);
+	ASSERT_TRUE(start_pi_thread(&y, "y"));
+	EXPECT_EQ(wait_prio(p.tid, PRIO_FIFO(30)), PRIO_FIFO(30));
+	pi_thread_init(&w, NULL, NULL, &l1, 50, NSEC_PER_SEC);
+	ASSERT_TRUE(start_pi_thread(&w, "w"));
+	EXPECT_EQ(wait_prio(p.tid, PRIO_FIFO(50)), PRIO_FIFO(50));
+	EXPECT_EQ(join(&w), 0);
+	EXPECT_EQ(w.ret, ETIMEDOUT);
+	EXPECT_EQ(wait_prio(m.tid, prio_other), prio_other);
+	EXPECT_EQ(wait_prio(o.tid, PRIO_FIFO(30)), PRIO_FIFO(30));
+	EXPECT_EQ(wait_prio(p.tid, PRIO_FIFO(30)), PRIO_FIFO(30))
+		TH_LOG("the chain walk stopped at O");
+	release_all();
+	EXPECT_EQ(join(&p), 0);
+	EXPECT_EQ(join(&o), 0);
+	EXPECT_EQ(o.ret, 0);
+	EXPECT_EQ(join(&m), 0);
+	EXPECT_EQ(m.ret, 0);
+	EXPECT_EQ(join(&y), 0);
+	EXPECT_EQ(y.ret, 0);
+}
+
 /*
  * The signal handler of W reads the stat file of T1. It only calls open(),
  * read() and close(), which are async-signal-safe.
-- 
2.47.3

