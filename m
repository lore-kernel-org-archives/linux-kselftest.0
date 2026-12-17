Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532976;
	b=0/KZ+Z7J+fNgs7ZXDr1CuiPzH04M0LMeexImiGzwR/l2Dty+HMLyCq4rX5QJMlKi4ho/
	 gJVxVEGqJ/BjV3RF7MB3VbEEmWQD8CWaYTzUca9alBt46IM1gEQ6x78HLebOMXjkbyNDw
	 b+kVLBJmpxge8QZWUvppeQbSEzr3S242dyYpGFqmqbTf54v4O+OyzTrXondVldr8o/q4P
	 AYhH25b+THhc29K86ReKciMV2q+Ob84Xlo/k7Ac+jW7a6JamqeHoxnzGWmh2d5E4lo1NP
	 HruDweywOmb7jYcmg5Bn9Fl4FPwMD9sXCfP3qHHpLMRkNTUWt9CFTMScySV2G2zmZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532976;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sq5aaL8KfU+KjDIXi8ijPLtq5/te0oF9Oy36C/6AswQ=;
	b=q1rFI3L9/kClp6Tgl1ibsxxBnLZ71DEUKWJzoMSK1ux5I/BazVZ3t2F0fXUGjNSxovdp
	 m08vbVF5RFOq91keT2pQE0mdtsw9xqFh/YkqajYRk9OxA6DfC1UfcB2DLXVUyx8IhNNNt
	 2LOFf4QEYC8eqlGrKT0zDbDf7/tKyTtEzay6Bz6TP4BMWfh3Z5Woj6WCyyVC6qDgRG/di
	 Gyj9kl7+lpt3BBy8GeRGyaa+nd4coHOs/AmKXlc7VGL2Q+M3RVX8WAW2769mKm/pHF6IH
	 x/PJUJxIIHye/NULE7WeCpCdhKb+GAwZ8RO2VStq4QVS1wgQm6u1kOKq/CbSq/bNtfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=UhOXD66x;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A943F606A6A1;
	Thu, 17 Dec 2026 18:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A943F606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=UhOXD66x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797532974;
	bh=sq5aaL8KfU+KjDIXi8ijPLtq5/te0oF9Oy36C/6AswQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UhOXD66xmVtZYW2xUk43hfS/KwcaRMEAZxWVasCy4WLiLxJdYluRTE3kkEQab+oho
	 HbF6Vy0Bx7UL3ewt9/h6vIN8rZ2fBO2b0PBQRSEjqGU3ppRqxFw10Y8uAYNewSjRKP
	 H5IjhA5u9qwqITwqJDId8IpgEZK2SE+h9cEQZOv+GrTyvk48/62TzvK2Pv+03zl1lS
	 00aQnGyeP4EhsgdfsmFaeF87kIbn6OO0WrSUrrSD+w5zTVh0FlsQwFijXipsRibRyR
	 8nTwlRObVljhbKRgEEZtyoxoLsdxcKfvaiaw08EUah+j0v44efzEksCfRi4rel/0XO
	 KGmXwgRmH+I8Q==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jr05p01QXzhGv;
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
Subject: [PATCH v4 6/8] locking/ww_mutex/test: Time an ABBA with both owners running
Date: Thu, 17 Dec 2026 13:42:49 -0500
Message-ID: <20261217184253.949709-7-mathieu.desnoyers@efficios.com>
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

With PREEMPT_RT, a ww_mutex waiter spins while its owner runs. The
wound that resolves an ABBA reaches the waiter through a wakeup.
The spin does not stop on that wakeup. The fix is earlier in this
series: "locking/rtmutex: Stop spinning on the owner when the waiter
is woken".

The ABBA cases of test-ww_mutex do not catch this. Each context sleeps
on a completion right before it takes its second lock. So the owner is
rarely running when the other context blocks on it. And these cases have
no time limit.

Add a wound-wait ABBA case where both contexts keep running, each on its
own CPU at SCHED_FIFO. SCHED_FIFO keeps SCHED_OTHER tasks off the two
CPUs, so that they do not end the spin by chance. The comment of the
test has the sequence as a diagram. The older context must get its
second lock within 10ms on average, over 10 rounds.

On v7.4-rc1 with PREEMPT_RT, the case fails every time. The two
contexts spin on each other until the fair server preempts them, after
950ms by default. With the fix, the older context gets its second lock
in microseconds. Without PREEMPT_RT, the case passes with or without
the fix.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Tested-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 kernel/locking/test-ww_mutex.c | 248 +++++++++++++++++++++++++++++++++
 1 file changed, 248 insertions(+)

diff --git a/kernel/locking/test-ww_mutex.c b/kernel/locking/test-ww_mutex.c
index 838d631544ed..f3555a9ca0b7 100644
--- a/kernel/locking/test-ww_mutex.c
+++ b/kernel/locking/test-ww_mutex.c
@@ -6,10 +6,12 @@
 #include <linux/kernel.h>
 
 #include <linux/completion.h>
+#include <linux/cpu.h>
 #include <linux/delay.h>
 #include <linux/kthread.h>
 #include <linux/module.h>
 #include <linux/prandom.h>
+#include <linux/sched/task.h>
 #include <linux/slab.h>
 #include <linux/ww_mutex.h>
 
@@ -279,6 +281,248 @@ static int test_abba(struct ww_class *class, bool trylock, bool resolve)
 	return ret;
 }
 
+/*
+ * An ABBA where both contexts keep running. A and B are two ww_mutexes.
+ * The older and the younger context each run on their own CPU, at
+ * SCHED_FIFO:
+ *
+ *   older context                     younger context
+ *
+ *   ww_acquire_init()
+ *                                     ww_acquire_init()
+ *                                     ww_mutex_lock(B)
+ *   ww_mutex_lock(A)
+ *                                     ww_mutex_lock(A)
+ *                                       waits for the older context
+ *   keeps running for 1ms
+ *   ww_mutex_lock(B)
+ *     wounds the younger context
+ *     waits for the younger context
+ *                                     ww_mutex_lock(A) returns -EDEADLK
+ *                                     ww_mutex_unlock(B)
+ *   ww_mutex_lock(B) returns 0
+ *
+ * The wound reaches the younger context through a wakeup. A waiter that
+ * spins while its owner runs must stop spinning on that wakeup. If it
+ * does not, the two contexts spin on each other until something else
+ * needs one of the two CPUs.
+ *
+ * The older context must get B within 10ms on average, over 10 rounds.
+ * It takes microseconds when the spin stops on the wakeup.
+ *
+ * Wound-wait only. With wait-die, the ww_mutex_lock(A) of the younger
+ * context returns -EDEADLK at once, so no wakeup is involved.
+ */
+struct test_abba_spin {
+	struct ww_class *class;
+	struct ww_mutex a_mutex, b_mutex;
+	struct completion start, done[2];
+	struct task_struct *young;
+	atomic_t stage;
+	u64 wait_ns;
+	int err[2];
+};
+
+/*
+ * Spin until @s->stage reaches @stage. Return false if it does not within
+ * 5s. The acquire pairs with the release that sets each stage. This makes
+ * sure that:
+ * - the younger context takes its stamp after the older one;
+ * - a context finds a lock taken once it sees the stage set after that
+ *   lock was taken.
+ */
+static bool abba_spin_until(struct test_abba_spin *s, int stage)
+{
+	u64 end = ktime_get_ns() + 5ULL * NSEC_PER_SEC;
+
+	while (atomic_read_acquire(&s->stage) < stage) {
+		if (ktime_get_ns() > end)
+			return false;
+		cpu_relax();
+	}
+	return true;
+}
+
+/*
+ * Spin until the younger context blocks on a lock. Its state is then no
+ * longer TASK_RUNNING. Return false if it does not block within 5s.
+ */
+static bool abba_spin_until_waiting(struct test_abba_spin *s)
+{
+	u64 end = ktime_get_ns() + 5ULL * NSEC_PER_SEC;
+
+	while (task_is_running(s->young)) {
+		if (ktime_get_ns() > end)
+			return false;
+		cpu_relax();
+	}
+	return true;
+}
+
+static int abba_spin_old(void *arg)
+{
+	struct test_abba_spin *s = arg;
+	struct ww_acquire_ctx ctx;
+	u64 t, end;
+	int err = -ETIMEDOUT;
+
+	sched_set_fifo_low(current);
+	wait_for_completion(&s->start);
+	ww_acquire_init_noinject(&ctx, s->class);
+	atomic_set_release(&s->stage, 1);
+	if (!abba_spin_until(s, 2))
+		goto fini;
+	err = ww_mutex_lock(&s->a_mutex, &ctx);
+	if (err)
+		goto fini;
+	atomic_set_release(&s->stage, 3);
+	err = -ETIMEDOUT;
+	if (!abba_spin_until(s, 4) || !abba_spin_until_waiting(s))
+		goto unlock;
+	/* The younger context waits on A. Give it 1ms to start its spin. */
+	end = ktime_get_ns() + NSEC_PER_MSEC;
+	while (ktime_get_ns() < end)
+		cpu_relax();
+	t = ktime_get_ns();
+	err = ww_mutex_lock(&s->b_mutex, &ctx);
+	s->wait_ns = ktime_get_ns() - t;
+	if (!err)
+		ww_mutex_unlock(&s->b_mutex);
+unlock:
+	ww_mutex_unlock(&s->a_mutex);
+fini:
+	ww_acquire_fini(&ctx);
+	s->err[0] = err;
+	complete(&s->done[0]);
+	return 0;
+}
+
+static int abba_spin_young(void *arg)
+{
+	struct test_abba_spin *s = arg;
+	struct ww_acquire_ctx ctx;
+	int err = -ETIMEDOUT;
+
+	sched_set_fifo_low(current);
+	wait_for_completion(&s->start);
+	if (!abba_spin_until(s, 1))
+		goto out;
+	ww_acquire_init_noinject(&ctx, s->class);
+	err = ww_mutex_lock(&s->b_mutex, &ctx);
+	if (err)
+		goto fini;
+	atomic_set_release(&s->stage, 2);
+	if (!abba_spin_until(s, 3)) {
+		err = -ETIMEDOUT;
+		ww_mutex_unlock(&s->b_mutex);
+		goto fini;
+	}
+	atomic_set_release(&s->stage, 4);
+	err = ww_mutex_lock(&s->a_mutex, &ctx);
+	if (err == -EDEADLK) {
+		/* Wounded. Release B, wait for A, then take B again. */
+		ww_mutex_unlock(&s->b_mutex);
+		ww_mutex_lock_slow(&s->a_mutex, &ctx);
+		err = ww_mutex_lock(&s->b_mutex, &ctx);
+		if (err) {
+			ww_mutex_unlock(&s->a_mutex);
+			goto fini;
+		}
+	} else if (err) {
+		ww_mutex_unlock(&s->b_mutex);
+		goto fini;
+	}
+	ww_mutex_unlock(&s->b_mutex);
+	ww_mutex_unlock(&s->a_mutex);
+fini:
+	ww_acquire_fini(&ctx);
+out:
+	s->err[1] = err;
+	complete(&s->done[1]);
+	return 0;
+}
+
+static int test_abba_spin(struct ww_class *class)
+{
+	int (*fn[2])(void *) = { abba_spin_old, abba_spin_young };
+	unsigned int c, cpu[2] = { nr_cpu_ids, nr_cpu_ids };
+	u64 total = 0, longest = 0;
+	struct test_abba_spin s;
+	int i, round, ret = 0;
+
+	if (class->is_wait_die)
+		return 0;
+	cpus_read_lock();
+	/* Use the last two online CPUs. Boot and housekeeping use them least. */
+	for_each_online_cpu(c) {
+		cpu[0] = cpu[1];
+		cpu[1] = c;
+	}
+	for (round = 0; cpu[0] < nr_cpu_ids && round < 10 && !ret; round++) {
+		struct task_struct *t[2];
+
+		ww_mutex_init(&s.a_mutex, class);
+		ww_mutex_init(&s.b_mutex, class);
+		init_completion(&s.start);
+		atomic_set(&s.stage, 0);
+		s.class = class;
+		s.wait_ns = 0;
+		for (i = 0; i < 2; i++) {
+			init_completion(&s.done[i]);
+			s.err[i] = -EINVAL;
+		}
+		for (i = 0; i < 2; i++) {
+			t[i] = kthread_create_on_cpu(fn[i], &s, cpu[i], "ww_abba_spin/%u");
+			if (IS_ERR(t[i])) {
+				ret = PTR_ERR(t[i]);
+				if (i)
+					kthread_stop(t[0]);
+				goto unlock;
+			}
+		}
+		s.young = t[1];
+		/*
+		 * Hold a reference. kthread_stop() may run after the thread
+		 * has returned.
+		 */
+		for (i = 0; i < 2; i++) {
+			get_task_struct(t[i]);
+			wake_up_process(t[i]);
+		}
+		/* Let both threads go. The stages order them from here. */
+		complete_all(&s.start);
+		for (i = 0; i < 2; i++) {
+			int err;
+
+			wait_for_completion(&s.done[i]);
+			err = kthread_stop(t[i]);
+			put_task_struct(t[i]);
+			if (err && !ret) {
+				pr_err("%s: kthread_stop: %d\n", __func__, err);
+				ret = err;
+			}
+		}
+		if (s.err[0] || s.err[1]) {
+			pr_err("%s: ABBA with both owners running not resolved, err %d and %d\n",
+			       __func__, s.err[0], s.err[1]);
+			ret = -EINVAL;
+		}
+		total += s.wait_ns;
+		longest = max(longest, s.wait_ns);
+	}
+	if (cpu[0] >= nr_cpu_ids)
+		pr_info("%s: skipped, two online CPUs needed\n", __func__);
+	if (!ret && round && total > 10 * NSEC_PER_MSEC * round) {
+		pr_err("%s: ABBA with both owners running resolved in %llu us on average, %llu us at most\n",
+		       __func__, div_u64(total, round * NSEC_PER_USEC),
+		       div_u64(longest, NSEC_PER_USEC));
+		ret = -EINVAL;
+	}
+unlock:
+	cpus_read_unlock();
+	return ret;
+}
+
 struct test_cycle {
 	struct work_struct work;
 	struct ww_class *class;
@@ -664,6 +908,10 @@ static int run_tests(struct ww_class *class)
 			return ret;
 	}
 
+	ret = test_abba_spin(class);
+	if (ret)
+		return ret;
+
 	ret = test_cycle(class, ncpus);
 	if (ret)
 		return ret;
-- 
2.47.3

