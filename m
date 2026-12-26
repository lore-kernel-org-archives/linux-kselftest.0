Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262680;
	b=T2uSxhe7MHI7+dvuwo/Ei1bTdYRHln0fiYz7B7djXsHeQ0JD/UZ5Lr7OCz2WYT1YOJ5o
	 GhGYb2Gm4KXx5SWzZZvi2d5oC9gNspPRSdW6P5WKdyYUhnnDZXWq6jJVV5jbDGrfGS5H3
	 QIqRIF5v2uykYQMqSJyjiWW5PWSU4IYPLpxFllQCv+YhC/kblpeMVJxln+itSQ4hBbVZC
	 hHf3KYNcFWFatUoeINIax5weZEIASZEyiCEsVG9AgROjlQPzOb05Er3fU1U2JFO5FRgLl
	 m8Xaqq6YZpS+Ei2Hg53YDqO6sfPgH62JWBGKFSQhk7NVGRXGB3DEJR22nU58CiqHeCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ExcqbgCl+qxtH5ytNOIf8S4BkgK9yA7AFjAi5yP4TVk=;
	b=PtFJl/lrgn80dVQt9vl2N79HgQlfAnA0k9L8j60nX/4xAJu/ohjGvfn1r7R26X93ZAs4
	 KLTceozqbPnQuhhHg37H8HMDpPLPGhduXhGw6o77Zfh6iS9zlBVcqZuPNOOMCekNnY6FG
	 Mlr228TH9mePsISHju6Xq9xC/avqD2YN0ka78VRbRoJWL5PGBiiugf3odtZ4zlKjMoXKN
	 0sBNGbACxHIsILs6fKv5Bma2BwlafPt4/dUOWH1VRlVD66MU2StEf/Ll7kZPI/8tKyUI5
	 x1o4qCMPPWEjxazcFxksuTDDIFooBflAPE9OQqTTBCBU8Id5ndO8lCfsYQXAjl//4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YH4FJZY0;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B69606A699
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 05:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B69606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YH4FJZY0
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso1717087a91.3
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 21:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262679; x=1798867479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ExcqbgCl+qxtH5ytNOIf8S4BkgK9yA7AFjAi5yP4TVk=;
        b=YH4FJZY0upvJTUpXmjaCdZdlUacabtaIyggRPkBqdsb989bFpWanTMTAJC51+VbD1K
         ft5yC3P8kpC+bLpP/50V4dxmrme9CnASEjDUDR3mQLheW+ZEi0xTWTaBDibrjmXiqyr8
         EPGv3ydCa8XT9oZ4FdqeRbwotGxgNC4LIdIrOj/o2T7Gi7bN+40FHhdnqcaWB9AFQTX2
         z4PE1Z0KNUupehW0Cmi98GMhGR6iPyXSgO6uHBxICxtJ8K19qW1q60x9BZzPab+k7iAo
         3+bPQW+FHA9BCTy6gtLky4ZZTeHSemqzsUncw8Y7DqoWCf0/RgvzR1/NnOGDvAecy0Va
         7k8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262679; x=1798867479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ExcqbgCl+qxtH5ytNOIf8S4BkgK9yA7AFjAi5yP4TVk=;
        b=lA+mS/+8/PvlvGLY1yJnPalwgyzt/sjeREHmMuC2I/GXA6IWgX9MOGZJ5x9qiGaqft
         vIlbd3F3Y44cwDhfsVXTioS/+Hp80+hFUoXK3sH/MVFaDwEJY6n3fLJ4LYpM/vTqb/DW
         RrZz0Ap694OX/IATpTPrLrG0k1Q0D84kALdUDmaHpfgmHIul5P87CcSRqzEYLGu6xPj2
         NobOhScumB2kLComb99Ffgh4DM5mlLdGXgOySac40kw+gM7pEkQ2IplDCnrQfqfmd7V3
         hLKAb+XBkS8kmQ1s2UY9gnYx/BUkd5KUQ5ktDOxqK3c2wGqTQUW+ri6n11I5m6IWRXlb
         zdmA==
X-Forwarded-Encrypted: i=1; AL+hErGYToZsKmWxS4IFY8eQ0BIjlh40RPKl0q+H5Stz0y2UdKrggzBJ2cYmiHqjRWa4b1aszR89uIfQ8x+qI55jJ+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLFmcRsCyXX9arYWJ6hpiywTr0mwMwEdVQw6vhpaMgtxCLf3Dk
	ZQJbCFDEIXneHhbDpodOzTJMj4QkDPrsPdvZPLSAK/t+wFJ1q7a/ufXa
X-Gm-Gg: AZFdTZeG41JyelhtjlqiB3OS6k0k12jb1dAsxQsIN5ZYXlJT/7kS2Cc5gQtwLZsH37d
	1YfsTDC4o3nLz4dFRNm00mtttl5GGyzJ9qR3wLMvgwgyCvVmt/HBNkVGnvEdYiccFAix7zS6Nri
	D2hTMx0gXWCImpP/iZbISaN9CgOLJETcupS5Ro/5cf2LlcNttKeAunnzSJqCDd3qyvxfzfSrYv+
	SIRpYCJYyvipl3F/ulnQFju3ly/mJvebrUEmkjTN4CIf62sAV4iCZAn9ekZmEmswUH2QiGwF0ag
	b9TFiuHK/vWSzDxDiitDmMtx8l6TYIcyemp8Iqzm6O2KVoK5IUIK+TmxiD1USDhxG6ACgCmiaoZ
	Oq6XDzFtdD2vwfEm/X1obbBQq4dzqg+2zoWpaac9nJi29Wi2+BBBHqC8ET4kTvGfGlvqd0FoauP
	/0ER4IrnrJ9d1Y7ZU8X4XnLohw7IswBU9CA/Z9RfKrwHYasyHiMNIXcNHX1JDuKXm8XHGRekdQp
	u20luXGiIWz+O2qYA8tOXzIEGjKJP88GUJLHiUSPGrAihaH4sAvsUGAoKRAB9xYY7VUcjFB/C1N
	nZUP6x6KhdeAOEJgeLUCzBAAXizYDOSVocnFS9ATIfskaZ8DuQc2/L1LIWIAPHPI/BNM7eVGszg
	xmkWBwaf8nBsOmRlKEYe+6Lug83ZL0ZiU7w==
X-Received: by 2002:a17:90b:1dcd:b0:3b9:6a50:d4c9 with SMTP id 98e67ed59e1d1-3bbbb4c6d7amr10210486a91.47.1798262678956;
        Fri, 25 Dec 2026 21:24:38 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm36520361a91.4.2026.12.25.21.24.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:38 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 6/6] locking/mutex: Use a clist for the waiters
Date: Sat, 26 Dec 2026 13:24:16 +0800
Message-Id: <20261226052416.87131-7-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261226052416.87131-1-jiangshanlai@gmail.com>
References: <20261226052416.87131-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

struct mutex points to its first waiter, and the waiters are linked into
a circular list without a head. __mutex_add_waiter(),
__mutex_remove_waiter() and the __ww_waiter_*() iterators open code the
handling of that list.

This is the layout of a compact list (clist). Replace the first_waiter
pointer with a struct clist_head and use the clist functions instead of
the open coded list handling. The list head gets back the name wait_list
which it had before commit 25500ba7e77c ("locking/mutex: Remove the
list_head from struct mutex"), and __mutex_waiter_is_first() comes back
as well. The size of struct mutex does not change.

In __mutex_lock_common(), check whether the waiter is first after
reacquiring wait_lock. Both the handoff request and the decision to
spin use the result under wait_lock, so there is no need to sample
the head of the queue before taking the lock.

clist_del() poisons the list pointers of every waiter it removes, while
the open coded version left the last waiter linked to itself. Nothing
uses the list pointers of a waiter after it has been removed, and
debug_mutex_remove_waiter() reinitializes them.

No functional change intended.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 include/linux/mutex.h        |  4 +--
 include/linux/mutex_types.h  |  2 +-
 kernel/locking/mutex-debug.c |  2 +-
 kernel/locking/mutex.c       | 51 ++++++++++++++----------------------
 kernel/locking/ww_mutex.h    | 27 +++----------------
 5 files changed, 27 insertions(+), 59 deletions(-)

diff --git a/include/linux/mutex.h b/include/linux/mutex.h
index 734048c02f4f5..fee6b11f98dc7 100644
--- a/include/linux/mutex.h
+++ b/include/linux/mutex.h
@@ -12,7 +12,7 @@
 #define __LINUX_MUTEX_H
 
 #include <asm/current.h>
-#include <linux/list.h>
+#include <linux/clist.h>
 #include <linux/spinlock_types.h>
 #include <linux/lockdep.h>
 #include <linux/atomic.h>
@@ -79,7 +79,7 @@ do {									\
 #define __MUTEX_INITIALIZER(lockname) \
 		{ .owner = ATOMIC_LONG_INIT(0) \
 		, .wait_lock = __RAW_SPIN_LOCK_UNLOCKED(lockname.wait_lock) \
-		, .first_waiter = NULL \
+		, .wait_list = CLIST_HEAD_INIT \
 		__DEBUG_MUTEX_INITIALIZER(lockname) \
 		__DEP_MAP_MUTEX_INITIALIZER(lockname) }
 
diff --git a/include/linux/mutex_types.h b/include/linux/mutex_types.h
index 24ed599fdda88..f52685d3eb638 100644
--- a/include/linux/mutex_types.h
+++ b/include/linux/mutex_types.h
@@ -44,7 +44,7 @@ context_lock_struct(mutex) {
 #ifdef CONFIG_MUTEX_SPIN_ON_OWNER
 	struct optimistic_spin_queue osq; /* Spinner MCS lock */
 #endif
-	struct mutex_waiter	*first_waiter __guarded_by(&wait_lock);
+	struct clist_head	wait_list __guarded_by(&wait_lock);
 #ifdef CONFIG_DEBUG_MUTEXES
 	void			*magic;
 #endif
diff --git a/kernel/locking/mutex-debug.c b/kernel/locking/mutex-debug.c
index 785decd9d0c0e..8777546ff1d29 100644
--- a/kernel/locking/mutex-debug.c
+++ b/kernel/locking/mutex-debug.c
@@ -37,7 +37,7 @@ void debug_mutex_lock_common(struct mutex *lock, struct mutex_waiter *waiter)
 void debug_mutex_wake_waiter(struct mutex *lock, struct mutex_waiter *waiter)
 {
 	lockdep_assert_held(&lock->wait_lock);
-	DEBUG_LOCKS_WARN_ON(!lock->first_waiter);
+	DEBUG_LOCKS_WARN_ON(clist_empty(&lock->wait_list));
 	DEBUG_LOCKS_WARN_ON(waiter->magic != waiter);
 }
 
diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
index 942a939cee957..c547e86a41ea4 100644
--- a/kernel/locking/mutex.c
+++ b/kernel/locking/mutex.c
@@ -47,7 +47,7 @@ static void __mutex_init_generic(struct mutex *lock)
 {
 	atomic_long_set(&lock->owner, 0);
 	scoped_guard (raw_spinlock_init, &lock->wait_lock) {
-		lock->first_waiter = NULL;
+		INIT_CLIST_HEAD(&lock->wait_list);
 	}
 #ifdef CONFIG_MUTEX_SPIN_ON_OWNER
 	osq_lock_init(&lock->osq);
@@ -197,6 +197,13 @@ static inline void __mutex_clear_flag(struct mutex *lock, unsigned long flag)
 	atomic_long_andnot(flag, &lock->owner);
 }
 
+static inline bool
+__mutex_waiter_is_first(struct mutex *lock, struct mutex_waiter *waiter)
+	__must_hold(&lock->wait_lock)
+{
+	return clist_is_first(&waiter->list, &lock->wait_list);
+}
+
 /*
  * Add @waiter to the @lock wait_list and set the FLAG_WAITERS flag if it's
  * the first waiter.
@@ -209,46 +216,26 @@ __mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter,
 		   struct mutex_waiter *pos)
 	__must_hold(&lock->wait_lock)
 {
-	struct mutex_waiter *first = lock->first_waiter;
-
 	hung_task_set_blocker(lock, BLOCKER_TYPE_MUTEX);
 	debug_mutex_add_waiter(lock, waiter, current);
 
 	if (pos) {
-		/*
-		 * Insert @waiter before @pos.
-		 */
-		list_add_tail(&waiter->list, &pos->list);
-		/*
-		 * If @pos == @first, then @waiter will be the new first.
-		 */
-		if (pos == first)
-			lock->first_waiter = waiter;
-		return;
-	}
-
-	if (first) {
-		list_add_tail(&waiter->list, &first->list);
+		clist_add_before(&waiter->list, &pos->list, &lock->wait_list);
 		return;
 	}
 
-	INIT_LIST_HEAD(&waiter->list);
-	lock->first_waiter = waiter;
-	__mutex_set_flag(lock, MUTEX_FLAG_WAITERS);
+	clist_add_tail(&waiter->list, &lock->wait_list);
+	if (__mutex_waiter_is_first(lock, waiter))
+		__mutex_set_flag(lock, MUTEX_FLAG_WAITERS);
 }
 
 static void
 __mutex_remove_waiter(struct mutex *lock, struct mutex_waiter *waiter)
 	__must_hold(&lock->wait_lock)
 {
-	if (list_empty(&waiter->list)) {
+	if (clist_is_singular(&lock->wait_list))
 		__mutex_clear_flag(lock, MUTEX_FLAGS);
-		lock->first_waiter = NULL;
-	} else {
-		if (lock->first_waiter == waiter)
-			lock->first_waiter = list_next_entry(waiter, list);
-		list_del(&waiter->list);
-	}
+	clist_del(&waiter->list, &lock->wait_list);
 
 	debug_mutex_remove_waiter(lock, waiter, current);
 	hung_task_clear_blocker();
@@ -369,7 +356,7 @@ bool ww_mutex_spin_on_owner(struct mutex *lock, struct ww_acquire_ctx *ww_ctx,
 	 * Similarly, stop spinning if we are no longer the
 	 * first waiter.
 	 */
-	if (waiter && data_race(lock->first_waiter != waiter))
+	if (waiter && data_race(!__mutex_waiter_is_first(lock, waiter)))
 		return false;
 
 	return true;
@@ -725,9 +712,8 @@ __mutex_lock_common(struct mutex *lock, unsigned int state, unsigned int subclas
 
 		schedule_preempt_disabled();
 
-		first = lock->first_waiter == &waiter;
-
 		raw_spin_lock_irqsave(&lock->wait_lock, flags);
+		first = __mutex_waiter_is_first(lock, &waiter);
 		raw_spin_lock(&current->blocked_lock);
 		/*
 		 * As we likely have been woken up by task
@@ -779,7 +765,8 @@ __mutex_lock_common(struct mutex *lock, unsigned int state, unsigned int subclas
 		 * Wound-Wait; we stole the lock (!first_waiter), check the
 		 * waiters as anyone might want to wound us.
 		 */
-		if (!ww_ctx->is_wait_die && lock->first_waiter != &waiter)
+		if (!ww_ctx->is_wait_die &&
+		    !__mutex_waiter_is_first(lock, &waiter))
 			__ww_mutex_check_waiters(lock, ww_ctx, &wake_q);
 	}
 
@@ -1054,7 +1041,7 @@ static noinline void __sched __mutex_unlock_slowpath(struct mutex *lock, unsigne
 	/*
 	 * Failing that, pick first on the wait list.
 	 */
-	waiter = lock->first_waiter;
+	waiter = clist_first_entry(&lock->wait_list, struct mutex_waiter, list);
 	if (!next && waiter) {
 		next = get_task_struct(waiter->task);
 
diff --git a/kernel/locking/ww_mutex.h b/kernel/locking/ww_mutex.h
index d62b49b53ec3f..941f477e2a6e7 100644
--- a/kernel/locking/ww_mutex.h
+++ b/kernel/locking/ww_mutex.h
@@ -23,7 +23,7 @@ static inline struct mutex_waiter *
 __ww_waiter_first(struct mutex *lock)
 	__must_hold(&lock->wait_lock)
 {
-	return lock->first_waiter;
+	return clist_first_entry(&lock->wait_list, struct mutex_waiter, list);
 }
 
 /*
@@ -35,15 +35,7 @@ static inline struct mutex_waiter *
 __ww_waiter_next(struct mutex *lock, struct mutex_waiter *w)
 	__must_hold(&lock->wait_lock)
 {
-	w = list_next_entry(w, list);
-	/*
-	 * Terminate if the next entry is the first again, that has already
-	 * been observed.
-	 */
-	if (lock->first_waiter == w)
-		return NULL;
-
-	return w;
+	return clist_next_entry(w, &lock->wait_list, list);
 }
 
 /*
@@ -55,25 +47,14 @@ static inline struct mutex_waiter *
 __ww_waiter_prev(struct mutex *lock, struct mutex_waiter *w)
 	__must_hold(&lock->wait_lock)
 {
-	/*
-	 * Terminate at the first entry, the previous entry of first is the
-	 * last and that has already been observed.
-	 */
-	if (lock->first_waiter == w)
-		return NULL;
-
-	return list_prev_entry(w, list);
+	return clist_prev_entry(w, &lock->wait_list, list);
 }
 
 static inline struct mutex_waiter *
 __ww_waiter_last(struct mutex *lock)
 	__must_hold(&lock->wait_lock)
 {
-	struct mutex_waiter *w = lock->first_waiter;
-
-	if (w)
-		w = list_prev_entry(w, list);
-	return w;
+	return clist_last_entry(&lock->wait_list, struct mutex_waiter, list);
 }
 
 static inline void
-- 
2.39.5 (Apple Git-154)

