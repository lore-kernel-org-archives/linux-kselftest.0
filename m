Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278505;
	b=pW1o4YCzWB1ap05nd18pMX6LLBdPK4qiv8yg1wrzTBBpPq3YL/G2ZUNQ1IV7OMbc6zXk
	 vJipHDjsXikGpJYb7Ed5yuoh7Ty/54Uyz5WG33yqBeN1JHx4gLM4/UotddlCF1gdZbA9w
	 gPBsM3ocs6y/JDi2h/P4LD+/m/VQamPHpAZ3XQt6oN69Vu+49e6bMh5f2casnIOrYbF7K
	 dNr2h0yACtTouBkJG+D/cvrj11fNiTCsE9abiU3GsY4dzaUluTMVa3t3B0CpMeCMdWcCa
	 NBlDJ4FChitHYfhqX11q/hGr6bd4nKS5aSrjkPsYlcfwjoOish3pohN80T1HZwMhHIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NGF8rX1S0gwjDTdGxDyfAv7M6LuvPnawW3B5NFLhUok=;
	b=NKlbkFMex75Rw+VRIXr08wA8hCHWAbznngmz/D2YXC1zp4Pl4QsZfJ+HDFzE1bcHMMhR
	 5gARn0JAO7QiOIDRzGjG4ykn5Ufme5U/4REkxqYxEwEK+bQY2qnB5UD6AF28/vvV3i3K6
	 Ziizr9N8Io6ua0XgR4PRRg6qPOHM2VM5eIhw/z2nXs+Ib9WERBC+JAXE8l2DlHeHYNEPc
	 YxcV7r+cwuXeEmkvv0/AEK0tR1Mu6rwAO3UMhRDj0UE/NHj8MgH8mj0RY6CwDRwIGiHcr
	 acN7lVeeemHq+J3XVeSDZ8MFrb8vb+cXZX8E+ZFFiOJMBV8e8KBonfb/tBJ5r8+tjNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwA6Vzxf;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60283606A321
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60283606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwA6Vzxf
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7a7d28898so18916495ad.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278505; x=1798883305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGF8rX1S0gwjDTdGxDyfAv7M6LuvPnawW3B5NFLhUok=;
        b=uwA6Vzxf71BVlOpTp3lXLMl6oKkNxqYm2G+7hSJE9Z6IIv+frcFejTzWqLo7nYNwl+
         yfH1imeu6IItUr9AB0V84EPOgQHWnUDxhGu2nJY83yW1g/rO8SW0f2euV9tJeN494Zrv
         Mi1Iied00EyoYO9LPEbqAbYECvSIeVuvLiZmOozMwyBmaQcEH8XNhIlvav7pEL6sGukg
         2E0/2AS1fuXV8uegbr/yTm4WKPLRQR+Q89Q+cHXQ8HPzVWZAQ/8w0zEtfll5LJGQxakR
         0ZzuhU0c3G81gZm3XuKibaYHXZpotghTmJGahW4JIXoD1zLu9vc0CIJhfwfbtUjG7N+G
         MTUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278505; x=1798883305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGF8rX1S0gwjDTdGxDyfAv7M6LuvPnawW3B5NFLhUok=;
        b=Xx6OfZhAxBiX2FsO/Xct2535Ewhp4VhkAyuUOdbuyRA7T4CwGqbBhsJGzA2mWJ4tg5
         sLgbAK6v0LEIVyKg0kvPayFBKtfVAluOtUHXzl09apluitlg9wX+EUZhou++7L1RiCQg
         LtpLkjdRj8GckMmjrvZ2obEvxNsw4gjwBSW1dB0v3L9nj2KiSaigZIFl0alHyOGKmI23
         +4rLC0FqLrbdnxO3MmvsCA23bM7DHiAXe0hiNDFJiCSGiDNGeTiwEgtFQKYGrbQTvtAL
         uGs0zwc6HLCG17i+6yMFmR1HuHsk26ZkmIGj9HSa/FD+V0vomsw4CJtWJh//YCQ3HcEF
         Yk3w==
X-Forwarded-Encrypted: i=1; AL+hErGbFeB7Y4GCpAikXQSfkLR7Ae4e9uC14Wy7sqm9jKNW5v9s08l200gIoyZUW98zpRwS0gj7eCGrVZvMrUJMO3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyKP2oUk3AQEHuy7yzvGrYP7V2nY3BXQF/m7KYsy2Am0nWzKUG
	T3VTWj4Eb2A+1kagx71vlNbfA28eXXeYOnyquWXh2sLuldXQW+xUbCLc
X-Gm-Gg: AZFdTZeldqmsCES3oeLXxOGaSQqvh7taulCbEOO6oE+ncF3JP5vtmfOXtH0Ap1ZWtEe
	LOrxm+bU4pLQIcA/DxwM3rFvstgzpWPoypqgF0SkrdMdKhtbOAs2alzt27zy7ui6/734iHOpAM5
	RZsajgLFOEul/OOUNpcRLWiehSa/vwDMf1sKn3zoVvYc6h9WNIgsF4c6PKlqMsfz/nbo2pO+qFA
	U4CwEGXkAU8T7AMK6ZZvHSqlcKdvc7dO9mxdyO6eGG6Usxu9nCe1XBQA1ffTVKJrb9t04xTMm5S
	rlLdkeXd9bdkGZLC3JJ86ffWR0xRuWpVdi2k750uO7btofOQYD8MLsQYs+r61PC5tfddJz2UIaB
	eZQDTwQhkVZd9j3ZIAPI9kgdSTJg5z4qUXxhSB+VEtHp1j4G0acIlrEh4lF7mPSOkEYDHjrbnTf
	EAtPNVjNVazf7iBMCaTcjLRrvQihdHUGHJNfHPXES6EfV6oE0HZBHkn6Mrw0vZZ5KILkm/gRL2k
	vqD2BFXU09ToWohOCSNTkS5oj5srqq0bBWZMa5xy/6I6QkdAndzI6YNMB/XjjGaAopkO1kxgGUG
	MOX8vaIsipAJUQ6J/+FsGUfstXbg4ZWq1PbOdP3YJuhKyOsqch6n4uJJaUwWAZRmsFF+9Bg0wD5
	Jzm6djtb9C6SNsEbcLxtPvVcsXibWibXZabQzGhV17l0sM/HBRzo/nBd5t6QGOc/1
X-Received: by 2002:a17:902:e5c7:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f77214aad4mr125068505ad.46.1798278504588;
        Sat, 26 Dec 2026 01:48:24 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:24 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 03/17] srcu: Try idle expedited GPs in the caller
Date: Sat, 26 Dec 2026 17:47:51 +0800
Message-ID: <20261226094805.1081268-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Avoid the completion callback round trip for expedited GPs that can
finish in the caller. Disable preemption before trying either mutex.
If the cookie is already complete after taking the locks, return.
Otherwise start the GP, scan each retired rank once and use normal GP
completion. A cookie taken before synchronize_srcu_expedited() must
poll complete when the call returns.

If either scan misses, the caller has already started a GP. Register
the caller's completion under srcu_gp_mutex before handing that GP to
the worker. Drop the domain's raw spinlock before queueing the work,
while both mutexes still serialize the handoff. This avoids the
irq_work relay, which can wait for a tick on systems without a
self-IPI. The worker takes the completion under srcu_gp_mutex and
signals it after GP-end processing. The caller checks its original
cookie without queueing a callback that needs a later GP.

When the caller completes a SMALL GP, try to lock the boot CPU's
callback list. Skip queueing callback work only if the trylock
succeeds and the callback count is zero.

Suggested-by: Paul E. McKenney <paulmck@kernel.org>
Suggested-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Poll the original cookie after restoring preemption on an early
    exit, before falling back to a callback (Zqiang).

Changes in v2
  - On a scan miss, queue the GP worker directly and wait for the
    original GP.
  - After a caller-completed SMALL GP, skip callback work only if
    the caller gets the boot CPU's callback lock and finds the list empty.

 include/linux/srcutree.h |   1 +
 kernel/rcu/srcutree.c    | 156 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 151 insertions(+), 6 deletions(-)

diff --git a/include/linux/srcutree.h b/include/linux/srcutree.h
index 332d228da2700..cd2cdb79ffeee 100644
--- a/include/linux/srcutree.h
+++ b/include/linux/srcutree.h
@@ -81,6 +81,7 @@ struct srcu_usage {
 	struct mutex srcu_cb_mutex;		/* Serialize CB preparation. */
 	raw_spinlock_t __private lock;		/* Protect counters and size state. */
 	struct mutex srcu_gp_mutex;		/* Serialize GP work. */
+	struct completion *srcu_gp_waiter;	/* Handoff waiter, under GP mutex. */
 	atomic_t srcu_atomic_gp_flag;		/* Serialize atomic GP work. */
 	unsigned long srcu_gp_seq;		/* Grace-period seq #. */
 	unsigned long srcu_gp_seq_needed;	/* Latest gp_seq needed. */
diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 16b1a6b677e13..b3e479fd511b6 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struct srcu_struct *ssp, int idx, u
 	return sum;
 }
 
+/*
+ * Check the inactive rank once under srcu_gp_mutex. Retirement limits
+ * late increments for the wrap bound in srcu_readers_active_idx_check().
+ * Reject SLOWGP even without PROVE_RCU.
+ */
+static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
+{
+	int idx = !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
+	unsigned long rdm;
+	unsigned long unlocks;
+
+	lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
+	unlocks = srcu_readers_unlock_idx(ssp, idx, &rdm);
+	if (rdm & SRCU_READ_FLAVOR_SLOWGP)
+		return false;
+	smp_mb(); /* A, pairs with the readers' B and C. */
+	return srcu_readers_lock_idx(ssp, idx, false, unlocks);
+}
+
 /*
  * Return true if the number of pre-existing readers is determined to
  * be zero.
@@ -992,6 +1011,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
+	bool caller_small = ss_state == SRCU_SIZE_SMALL;
 	bool cbs;
 	bool last_lvl;
 	int cpu;
@@ -1030,8 +1050,15 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 	if (ss_state < 0)
 		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
-		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
-					cbdelay);
+		sdp = per_cpu_ptr(ssp->sda, get_boot_cpu_id());
+		cbs = true;
+		/* Order the empty check after GP completion and against enqueue. */
+		if (caller_small && raw_spin_trylock_irqsave_rcu_node(sdp, flags)) {
+			cbs = rcu_segcblist_n_cbs(&sdp->srcu_cblist) != 0;
+			raw_spin_unlock_irqrestore_rcu_node(sdp, flags);
+		}
+		if (cbs)
+			srcu_schedule_cbs_sdp(sdp, cbdelay);
 	} else if (!is_atomic) {
 		idx = rcu_seq_ctr(gpseq) % ARRAY_SIZE(snp->srcu_have_cbs);
 		srcu_for_each_node_breadth_first(ssp, snp) {
@@ -1098,10 +1125,21 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 
 static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	struct completion *waiter = NULL;
+	struct srcu_usage *sup = ssp->srcu_sup;
+
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		/* Prevent more than one additional grace period. */
+		mutex_lock(&sup->srcu_cb_mutex);
+		/* Detach the waiter before dropping srcu_gp_mutex. */
+		waiter = sup->srcu_gp_waiter;
+		if (waiter)
+			sup->srcu_gp_waiter = NULL;
+	}
 	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
+	if (waiter)
+		complete(waiter);
 }
 
 /*
@@ -1693,8 +1731,110 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 EXPORT_SYMBOL_GPL(call_srcu);
 
 /*
- * Helper function for synchronize_srcu() and synchronize_srcu_expedited().
+ * Try to complete a reader-free GP in the caller. On a scan miss,
+ * hand the started GP to the worker and wait for its completion.
+ * Take both mutexes before GP start to exclude an older callback tail.
+ * Disable preemption across both mutexes to keep the GP moving.
  */
+static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *completion)
+{
+	unsigned long cookie, delay, flags;
+	int cpu;
+	int ss_state;
+	struct srcu_usage *sup = ssp->srcu_sup;
+
+	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
+	    (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
+		return false;
+
+	/* Pending callbacks are a hint to use the worker. */
+	for_each_possible_cpu(cpu)
+		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
+			return false;
+
+	/* Reader hint. Ordered scans follow GP start. */
+	if (srcu_readers_active(ssp))
+		return false;
+	cookie = get_state_synchronize_srcu(ssp);
+
+	preempt_disable();
+	if (!mutex_trylock(&sup->srcu_gp_mutex))
+		goto out_preempt;
+	if (!mutex_trylock(&sup->srcu_cb_mutex))
+		goto out_gp;
+	raw_spin_lock_irqsave_rcu_node(sup, flags);
+	if (poll_state_synchronize_srcu(ssp, cookie)) {
+		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+		mutex_unlock(&sup->srcu_cb_mutex);
+		mutex_unlock(&sup->srcu_gp_mutex);
+		preempt_enable();
+		return true;
+	}
+
+	ss_state = smp_load_acquire(&sup->srcu_size_state); /* See init_srcu_struct_nodes(). */
+	/* Keep per-CPU sequence maintenance in the normal driver. */
+	if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) != SRCU_STATE_IDLE ||
+	    ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
+	    !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
+	    (ss_state != SRCU_SIZE_SMALL && ss_state != SRCU_SIZE_BIG)) {
+		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+		goto out_cb;
+	}
+
+	smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_funnel_gp_start(). */
+	WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
+	srcu_gp_start(ssp);
+	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+
+	/* Match the scan and flip order in srcu_advance_state(). */
+	if (!srcu_readers_inactive_check(ssp))
+		goto out_reschedule;
+
+	srcu_flip(ssp);
+	raw_spin_lock_irqsave_rcu_node(sup, flags);
+	rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
+	sup->srcu_n_exp_nodelay = 0;
+	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+
+	if (!srcu_readers_inactive_check(ssp))
+		goto out_reschedule;
+
+	/*
+	 * Contention can set ALLOC during a SMALL GP. Both states queue
+	 * callbacks on the boot CPU. Leave allocation to the worker.
+	 */
+	__srcu_gp_end(ssp, false, ss_state);
+	preempt_enable();
+	return poll_state_synchronize_srcu(ssp, cookie);
+
+out_reschedule:
+	/* Only the caller that started this GP can register here. */
+	init_completion(completion);
+	sup->srcu_gp_waiter = completion;
+	/*
+	 * Queue the work after dropping the domain's raw spinlock. Both
+	 * mutexes still protect the handoff. This avoids the irq_work
+	 * relay, which can wait for a tick on systems without a self-IPI.
+	 */
+	raw_spin_lock_irqsave_rcu_node(sup, flags);
+	delay = srcu_get_delay(ssp);
+	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+	queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
+	mutex_unlock(&sup->srcu_cb_mutex);
+	mutex_unlock(&sup->srcu_gp_mutex);
+	preempt_enable();
+	wait_for_completion(completion);
+	return poll_state_synchronize_srcu(ssp, cookie);
+
+out_cb:
+	mutex_unlock(&sup->srcu_cb_mutex);
+out_gp:
+	mutex_unlock(&sup->srcu_gp_mutex);
+out_preempt:
+	preempt_enable();
+	return poll_state_synchronize_srcu(ssp, cookie);
+}
+
 static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
 {
 	struct rcu_synchronize rcu;
@@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
 	}
 	might_sleep();
 	check_init_srcu_struct(ssp, false);
+
+	if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
+		return;
+
 	init_completion(&rcu.completion);
 	init_rcu_head_on_stack(&rcu.head);
 	__call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
-- 
2.43.0
