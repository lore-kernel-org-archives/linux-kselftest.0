Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835411;
	b=L1QnQeYGNM5gM2R5OmkAMCCDXoGCsRnyrs0dBsaks5e16cqO4IbQonrWP1sacpYUomoj
	 d4ngpLVy7Kc/bIL9DuPv7fq1PjWKyKa3rN2GmOcAJI5sSmy2jvtLBUh4H8IyvePCyk0qJ
	 ZbFzKYLwsfdK1i1Cbt1xUwQ/AYXtD9RqeE7F07+HlrpL7yYcwXwsEHAeXqdIpWM9yNeE/
	 0QvwOGGsmICahgJftqH9a2EgQwrWHZWZA/RRrMaX9AEtI36YTkpOSeZdr4k+fdObIwFBd
	 0RZ/WRaNIBnnVavukMgMeQfx8ulvmUdYXZv4c68P/0xl1kN8AamHyblKr96Psg7/XKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835411;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jSY1gOGUi5amRashc9k0yyx6R6NJUw5VgxXi3IV+iIo=;
	b=O2gDA8V1XyyQMM191xQ1bWt1EtdeeDy98C8jbNt00tTzXzzfreWrjXH5vdjp2sN55zeO
	 iD/73u/ZyrwmkVh1/sKYTHozF/3TcDJbV537UEHcSw5zSXdlg1B737o4npkT4eQC0aXxm
	 Uw4527bdBnSufLI7aao6MfCJ7zoz2H1u1T0BRATnYOQkmWg7ZrH3WzSmj9aMBbQaqbo2m
	 E5rXg8GtbS4sbSgafWPl/dTayOUFrP9ile/NFNvuQ0ZPSa7YLcDeOHcn6vJxdbUGJBA1j
	 zfx+jww7QK9YSJY6Qw7TKjpzyOoBf2z2ZQoIOnYPjOJ+KVuak5ws7Agpu50Q1d2H/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JMnbWwam;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E69606A6A6;
	Wed,  9 Dec 2026 16:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E69606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JMnbWwam
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1796835402;
	bh=jSY1gOGUi5amRashc9k0yyx6R6NJUw5VgxXi3IV+iIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JMnbWwamvy2Kn6wf5h6M9/7TCe8f2Y3ndLpU+jimRu38P5u+glGUBYJFJMqb/ZlI8
	 evJBdzKELJ6jkGzIFxtU/xyIQH5XG9xEYQRZumUYHCWz183fo/C6Yvu0/OCcMgys3Z
	 JnnjYC7yO4Eq+mfLEO8YALbY22cVpHP1Q94+N64VrrVizVUlPF/m259/uPBoBwlTmP
	 28wYX3T9nsQiPZDrsn1ydtKiYOhUYvuCUBM0WE44XWWiKOdQ3Cv+jeu6rWj2FDdvts
	 1C2wl/4MjhZuPjcGqSIVZUz76GO0HxjDz1YQ5cuIJ22tnV16zW7DVu9N8rrajL0U1X
	 PKocZzpYIr+6g==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jl26y5pFyzd1w;
	Wed, 09 Dec 2026 11:56:42 -0500 (EST)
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
Subject: [PATCH v3 8/8] selftests/futex: Test a chain walk past a moved top waiter
Date: Wed,  9 Dec 2026 11:56:37 -0500
Message-ID: <20261209165638.570115-9-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
References: <20261209165638.570115-1-mathieu.desnoyers@efficios.com>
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

Add the case top_waiter_moves to futex_lock_pi_inherit. It uses a
chain of two owners: the first owner waits on a lock that the second
owner holds. Another thread sets the top waiter of the first owner to
SCHED_OTHER. A waiter on another lock of the first owner is then its
top waiter. Both owners must then run at the priority of that waiter.
The comment above the case gives the scenario.

The case needs "locking/rtmutex: Do not stop the chain walk at an
owner whose top waiter changed". Without it, the case fails in 4 VMs
of 4, 2 with PREEMPT_RT and 2 without. The second owner then stays at
SCHED_FIFO 50. With it, the case passes in 8 VMs of 8, 4 with
PREEMPT_RT and 4 without.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../futex/functional/futex_lock_pi_inherit.c  | 49 ++++++++++++++++++-
 1 file changed, 47 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c b/tools/testing/selftests/futex/functional/futex_lock_pi_inherit.c
index a604674af442..b02861787518 100644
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
@@ -380,6 +383,48 @@ TEST(promoted_waiter)
 	EXPECT_EQ(join(&w3), 0);
 }
 
+/*
+ * A chain walk must go on past an owner whose top waiter changes to a
+ * waiter on another lock that the owner holds.
+ *
+ * O is a SCHED_OTHER thread that holds L2. M is a SCHED_OTHER thread
+ * that holds L1 and L1' (l1b), and waits on L2. W (SCHED_FIFO 50) waits
+ * on L1', and Z (SCHED_FIFO 20) on L1. W is the top waiter of M, so M
+ * and O run at 50. The main thread sets W to SCHED_OTHER. The chain walk
+ * of sched_setscheduler() requeues W on L1'. Z is then the top waiter of
+ * M, and M runs at 20. The walk must go on to O, which must then run at
+ * 20 too.
+ */
+TEST(top_waiter_moves)
+{
+	futex_t l1 = FUTEX_INITIALIZER, l1b = FUTEX_INITIALIZER;
+	futex_t l2 = FUTEX_INITIALIZER;
+	struct pi_thread o, m, w, z;
+
+	if (!can_fifo())
+		SKIP(return, "SCHED_FIFO not permitted: %s", strerror(errno));
+	release_word = 0;
+	pi_thread_init(&o, &l2, NULL, NULL, 0, 0);
+	ASSERT_TRUE(start_pi_thread(&o));
+	pi_thread_init(&m, &l1, &l1b, &l2, 0, 0);
+	ASSERT_TRUE(start_pi_thread(&m));
+	pi_thread_init(&w, NULL, NULL, &l1b, 50, 0);
+	ASSERT_TRUE(start_pi_thread(&w));
+	EXPECT_EQ(wait_prio(o.tid, PRIO_FIFO(50)), PRIO_FIFO(50));
+	pi_thread_init(&z, NULL, NULL, &l1, 20, 0);
+	ASSERT_TRUE(start_pi_thread(&z));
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
 /*
  * The signal handler of W reads the stat file of T1. It only calls open(),
  * read() and close(), which are async-signal-safe.
-- 
2.47.3

