Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262673;
	b=wuwspRVOnvTBMc4z1OkaqRH4mYGssz3S7UIZzI49bRTmNpwtR3KB0nl/u1N/SxZzk8xD
	 UhU6HIE6msMUFKVmMdHsVtlg8HqRdxqyr0ZPcpRAVYjmmFkouRyjMoQ0de7ZAh2uEbmyd
	 20O7icUp8MkeDMLzLAe0B0KfP8KNEdtGNTPmo2QvAvHpoewymHSVJf/YlRv0gj9E9AM4w
	 qjSbTHBe5GNv6Pc+Ko0/k/7ONfrc7oW618L5mMAp5QA87kW9TaqLgdL6ZNTOj+kzbINyl
	 SxlRHhgOpk9EoeOmFJWdZ5jeb1228m9QpzccLyQ+m1EH2jTgbLK5Xj3FI08sDgcF6kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
	b=kSWfE879XE1mkfOoz9Vv+NT3OV7y8a7eL2Tcx79Vadmj8lDgVDAGWus4X17CRSi6KM70
	 Z260A5OWU062YWNJGEt9fv4TOpQ7xr7ARyROjD7g0Cv/7p1NQ3k1GEJaZBkfC6Iz3NJiX
	 mFFruL5ahkwgPqguxW6cdNTJXKftWUNHZ3+UYiTGqOiTroFqcJK7piU9K7X83eCcrXR7P
	 o/eDWixd6vc1we9E5hHHaS9WKDVLnOF4Sxi2f8YCufou2ke65K6YRx0MKsr4w06+2m69L
	 /7iILDuZ9x4UUcjzDUJD0mkYCbCnYaQ0vKRgE+iDGelKH74mWlHBEVkasf+FGtHUNNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGzkTo+9;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2EF606A690
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 05:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2EF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGzkTo+9
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce46f965939so200673a12.2
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 21:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262673; x=1798867473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
        b=qGzkTo+9I6+JH126kMMicXt2xll2u60Hn3E6wRHlzdERz47CHnF+UGluH+NXwnA2pt
         jkFRSJkEsKYPVLlPMk9nihHwytkkPiP5PUSdARouahqx1kaMFp2W7WF79p0yS0/lwULM
         x82Ir9UX1gaqGQ58RU4E382NdMQGAWiY1Dq8Ps9w5KVhYaSumRlmLzpIJOi+5J+fMQAx
         aVCuN3PWFHlq9L885a3jVNqg9OBRxUZHKW+nkrNh+MR77rZLcBwHByCKM/1p87tlMYa8
         nZa4MHCqa8vyysnc4WNO/wfqNJRRR1K5M7rrfQsQJrGl4Uu+vVHPMfEuvWiRb6MKrToT
         HsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262673; x=1798867473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IzeCOhpB6VkkWja3AQF4eH5TTVAueL0syG51fe0WSuw=;
        b=mAXCN9vC46L85HTqbber+1jHZEk8YnAu8rz0DU1pmpByEAVftqtCWIgjc9PqKPHLpi
         H48eyhPpn0SP+BkDbTYp0VcEEMB6guHq17XYZwz92KoHcZ1cFMYHwCfvOvWkwJnskq6o
         68Jr+wXGD0x3wVyZG0gko4ue6VwinvPUb6FMS7c+/XOZNelnDkR+p/ZZNyEWHFXEgP1R
         HEqoyW1Pe9ICc2b64Q6qguEGARPn0FSxZR0WWAY4XWe0jF79Wr/MPmC3i4sqDfUWs0qW
         pBP5lAPO1E2pecuN3h+ytcAjZp6CmyHzc3s4nlTiO0mp+I+lGCp1TgAGC5czd4RJhdE5
         +3cA==
X-Forwarded-Encrypted: i=1; AL+hErEaeD2doz+sN1Ex81XKrK/1lWNMixyUN5l8BwURnU2DuOpdFeHCS/81I/UNALsm4VFj3ROt0IAh3RKKMYlZJ/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1jlHECyHnI+TDNVkno2t2qZ7W7wa5oY96C18Yr0aEz9AVCq10
	Pf3I/N6kwI09DsQGXAZsf8ToH5D5j7d34W8avaptBBLXQGldMEix/dXt
X-Gm-Gg: AZFdTZcfSNMgQ6A4jE+PjGG2Zdd8ocl0rn9Z+msDRttFnDbcXfmd4rOavdWWKN2WK+t
	1fuaq79Wy+vilDGcV0JR/P+LalcwWJK0ApY/IOH2s7uHtxI60Ndlwl2uxiiq7dhX5OuW5tr3X2U
	KMe3Oiyx9A6isUGEBMQD5wZxNx/+q9EAbeRigtVQXZLKmvi/eLY9XaNj3hfucbvZ6JJUI8Qgqzc
	zKoVywJJa6/SSTQbgm4IcVkOeVc8CIhCo/Eupo9ojcGOqGUQwjznoRgs6lzSOK5Ah0ywo5ggakZ
	TiS0qNn+tbTrJUotun3UyjqCJwaS+H71ndK0sdY0TsrnOY0w5b86DDK0ywkXYvXDM03UlSiWXK4
	OSb7fraMbWS/m3d9EnMSlWtqALqTIbTZExStzpzzIbw97/1IQT8nlN3spug0lb/XTxxW+C5tPO6
	llhO9/5+j4gKqEGMkfX1XCeLhbJjEOvdoVOSGpj7+a9dE/scrN1Ovr9EeI8dHesFS7MFsxsaVQo
	qRsH2DK+FgTurZJyHSRkLKyhhFPyo38ZsVGHE4tMzDJxsY+vs89EXkg4T4T6jXSCI/05TWfDFNK
	l+3Omd0o1WPpXGu8VSJiShyLKCfxRBbMYP40zFKd/Sr40P8u6WReA4IGI5l2QoXLKDguGknRaAD
	1RztXkK9zAskj8TRJDh4YR8dUYUv12iTcMw==
X-Received: by 2002:a17:90a:d88c:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3bbbb456e37mr10641593a91.37.1798262672779;
        Fri, 25 Dec 2026 21:24:32 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm30627990a91.1.2026.12.25.21.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:32 -0800 (PST)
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
Subject: [PATCH 4/6] locking/semaphore: Use a clist for the waiters
Date: Sat, 26 Dec 2026 13:24:14 +0800
Message-Id: <20261226052416.87131-5-jiangshanlai@gmail.com>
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

struct semaphore points to its first waiter, and the waiters are linked
into a circular list without a head. down() and up() open code the
handling of that list.

This is the layout of a compact list (clist). Replace the first_waiter
pointer with a struct clist_head and use the clist functions instead of
the open coded list handling. The list head gets back the name wait_list
which it had before commit b9bdd4b68404 ("locking/semaphore: Remove the
list_head from struct semaphore"). The size of struct semaphore does not
change.

clist_del() poisons the list pointers of every waiter it removes, while
the open coded version left the last waiter linked to itself. Nothing
uses the list pointers of a waiter after it has been removed.

No functional change intended.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 drivers/acpi/osl.c         |  2 +-
 include/linux/semaphore.h  |  6 +++---
 kernel/locking/semaphore.c | 39 ++++++++++----------------------------
 3 files changed, 14 insertions(+), 33 deletions(-)

diff --git a/drivers/acpi/osl.c b/drivers/acpi/osl.c
index 5b7aefb48eeb0..0ee5f222fe862 100644
--- a/drivers/acpi/osl.c
+++ b/drivers/acpi/osl.c
@@ -1263,7 +1263,7 @@ acpi_status acpi_os_delete_semaphore(acpi_handle handle)
 
 	ACPI_DEBUG_PRINT((ACPI_DB_MUTEX, "Deleting semaphore[%p].\n", handle));
 
-	BUG_ON(sem->first_waiter);
+	BUG_ON(!clist_empty(&sem->wait_list));
 	kfree(sem);
 	sem = NULL;
 
diff --git a/include/linux/semaphore.h b/include/linux/semaphore.h
index a4c8651ef0217..012b1839a7512 100644
--- a/include/linux/semaphore.h
+++ b/include/linux/semaphore.h
@@ -8,14 +8,14 @@
 #ifndef __LINUX_SEMAPHORE_H
 #define __LINUX_SEMAPHORE_H
 
-#include <linux/list.h>
+#include <linux/clist.h>
 #include <linux/spinlock.h>
 
 /* Please don't access any members of this structure directly */
 struct semaphore {
 	raw_spinlock_t		lock;
 	unsigned int		count;
-	struct semaphore_waiter *first_waiter;
+	struct clist_head	wait_list;
 
 #ifdef CONFIG_DETECT_HUNG_TASK_BLOCKER
 	unsigned long		last_holder;
@@ -33,7 +33,7 @@ struct semaphore {
 {									\
 	.lock		= __RAW_SPIN_LOCK_UNLOCKED((name).lock),	\
 	.count		= n,						\
-	.first_waiter	= NULL						\
+	.wait_list	= CLIST_HEAD_INIT				\
 	__LAST_HOLDER_SEMAPHORE_INITIALIZER				\
 }
 
diff --git a/kernel/locking/semaphore.c b/kernel/locking/semaphore.c
index 233730c259330..43bf319122f69 100644
--- a/kernel/locking/semaphore.c
+++ b/kernel/locking/semaphore.c
@@ -226,7 +226,7 @@ void __sched up(struct semaphore *sem)
 
 	hung_task_sem_clear_if_holder(sem);
 
-	if (likely(!sem->first_waiter))
+	if (likely(clist_empty(&sem->wait_list)))
 		sem->count++;
 	else
 		__up(sem, &wake_q);
@@ -248,21 +248,6 @@ struct semaphore_waiter {
 	bool up;
 };
 
-static inline
-void sem_del_waiter(struct semaphore *sem, struct semaphore_waiter *waiter)
-{
-	if (list_empty(&waiter->list)) {
-		sem->first_waiter = NULL;
-		return;
-	}
-
-	if (sem->first_waiter == waiter) {
-		sem->first_waiter = list_first_entry(&waiter->list,
-						     struct semaphore_waiter, list);
-	}
-	list_del(&waiter->list);
-}
-
 /*
  * Because this function is inlined, the 'state' parameter will be
  * constant, and thus optimised away by the compiler.  Likewise the
@@ -271,15 +256,9 @@ void sem_del_waiter(struct semaphore *sem, struct semaphore_waiter *waiter)
 static inline int __sched ___down_common(struct semaphore *sem, long state,
 								long timeout)
 {
-	struct semaphore_waiter waiter, *first;
-
-	first = sem->first_waiter;
-	if (first) {
-		list_add_tail(&waiter.list, &first->list);
-	} else {
-		INIT_LIST_HEAD(&waiter.list);
-		sem->first_waiter = &waiter;
-	}
+	struct semaphore_waiter waiter;
+
+	clist_add_tail(&waiter.list, &sem->wait_list);
 	waiter.task = current;
 	waiter.up = false;
 
@@ -299,11 +278,11 @@ static inline int __sched ___down_common(struct semaphore *sem, long state,
 	}
 
  timed_out:
-	sem_del_waiter(sem, &waiter);
+	clist_del(&waiter.list, &sem->wait_list);
 	return -ETIME;
 
  interrupted:
-	sem_del_waiter(sem, &waiter);
+	clist_del(&waiter.list, &sem->wait_list);
 	return -EINTR;
 }
 
@@ -346,9 +325,11 @@ static noinline int __sched __down_timeout(struct semaphore *sem, long timeout)
 static noinline void __sched __up(struct semaphore *sem,
 				  struct wake_q_head *wake_q)
 {
-	struct semaphore_waiter *waiter = sem->first_waiter;
+	struct semaphore_waiter *waiter;
 
-	sem_del_waiter(sem, waiter);
+	waiter = clist_first_entry(&sem->wait_list, struct semaphore_waiter,
+				   list);
+	clist_del(&waiter->list, &sem->wait_list);
 	waiter->up = true;
 	wake_q_add(wake_q, waiter->task);
 }
-- 
2.39.5 (Apple Git-154)

