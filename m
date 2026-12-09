Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833474;
	b=mw9TpXLb07jLDvXtNMlyTpG1ggU28WTWrGE07mpgByEl5AZ8P+E7iRoZjhKfVDrLQ0qb
	 6rGc7Ho+92+P5EqGMczgcs7kXE8Gos4NT6JjynbK/DCDPKS0zhQjbbQYYXZ9gfKvtXlEl
	 3d+xTCF15wqin3yR7eyTRvPFjVCg3kruEmeHr4bhixMoAwiSpgFWiTy0IWSBe8L+mT+qj
	 DxpyNCE0efVnC81VHL94cIMLqaxPCdexu86+DxaIQmZoDqAHgetySMDg2rqS6pmLYUdop
	 XAo8IhwKUPcBx7D/4TvnUxFYHxmDCOEKd50DDiKpfffRt8lglFcugu3+P5tAHYVpQbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833474;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mZIaB6urakFtmX+w0Vq2Ly/gzykjugk0QUPQUBIG0gY=;
	b=LCVQWnLCk0opDLWSYVV5JMzEsyw44jlNqlhYuI4PakbCCYx+fAN98RzUYPvbsGz3Wpg5
	 p6KLO9nzuVWSta1I5Nt/VYA5bc2AoEISmIXNsRrigXnvRRBrSX9q4nkxm4KPkZ0SEdPGh
	 SE7zdrK4be8Z3EdiOQtmCtCq1AhvQwtZr+GZNxgXb+Zze3opGtThst51NwEHm+1xZTo5H
	 xTCBpOsp9j+UMfAH8lO4EuukiBr0qRSyrj3HSlvhg0QxEeUcU3fvwfh78c/ep6uWoyvHv
	 FBylZRNx9+NvRz8d6eKG9uERQumaHuJEcsA4FA+qwe8s2SsVpUN3XP9lS/jujtFxPDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v+h3u9dx;
	arc=none smtp.remote-ip=91.218.175.252
Received: from mta0.migadu.com (out-252.mta0.migadu.com [91.218.175.252])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3829606A680
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 16:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3829606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v+h3u9dx
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qvWw5ce3pGqMB6meJkXOs2Eat4pZoGn+78hwYMc9ni4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796833471; v=1; x=1797438271;
 b=v+h3u9dxf1eT821TWtNdoBCQ7Tg5zWGgdU7l9KcrrgfGmgPQmvw8uEJl+AtUQvBr19v9HE3c
 efonLY8UUAXO2BWUtBVWuoYyxjGxWv+MR+z/Ukr5RoAgDZGOFqoYiBEkO4N12ytDhmsxN98wEs/
 VHduuqx4VMpzScQKWoCojvcU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 93abe27f015a09b6;
	Wed, 09 Dec 2026 16:24:31 +0000
X-Mizu-Trace-ID: 93abe27f015a09b6
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	balbirs@nvidia.com,
	bsingharora@gmail.com,
	oleg@redhat.com,
	cyyzero16@gmail.com,
	thomas.orgis@uni-hamburg.de,
	shuah@kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 2/3] taskstats: fill missing fields in TGID accounting
Date: Wed,  9 Dec 2026 16:24:22 +0000
Message-ID: <20261209162423.843454-3-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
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

The TGID record is still thin. tgid_stats_add_task() only
accumulates delay accounting plus ac_etime, ac_utime, ac_stime,
nvcsw and nivcsw, and everything else in the record stays zero.
Thomas has to count every thread himself to get the rest, which
is the exact overhead he wanted rid of.

You cant just call bacct_add_tsk() and xacct_add_tsk() here, they
assign instead of adding, and bacct sets per task identity fields
that make no sense summed across a group. So this adds an accumulate
version of the extended accounting in tsacct.c, xacct_add_tgid_tsk(),
and does the rest in tgid_stats_add_task() itself.

Sums across the group, ac_minflt, ac_majflt, the scaled times,
coremem, virtmem and the read and write stats. Max, not sum, for
hiwater_rss and hiwater_vm, a sum would be nonsense. Group walltime
in ac_tgetime, set from the group leader, not summed. Exe dev and
inode from the group leader only, every thread in the group shares
the same exe. Well, the counter bit is a edge case within itself,
dead threads counted once at exit, live threads counted on each
query, the live scan is never written back so a thread is never
counted twice..

The highwater and exe reads happen at exit time too, before
exit_mm() runs in do_exit(), so the mm is still there to read.
Whether get_task_mm() and get_task_exe_file() are safe under the
siglock there and under the sighand lock on the query path is an
open question, see the cover letter.

Link: https://lkml.indiana.edu/2603.3/10973.html
Link: https://lkml.indiana.edu/2603.3/13249.html
Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/linux/tsacct_kern.h |  3 +++
 kernel/taskstats.c          | 24 +++++++++++++++++++++++-
 kernel/tsacct.c             | 35 +++++++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/include/linux/tsacct_kern.h b/include/linux/tsacct_kern.h
index 000000000000..000000000000 100644
--- a/include/linux/tsacct_kern.h
+++ b/include/linux/tsacct_kern.h
@@ -21,6 +21,7 @@ extern void bacct_add_tsk(struct user_namespace *user_ns,
 
 #ifdef CONFIG_TASK_XACCT
 extern void xacct_add_tsk(struct taskstats *stats, struct task_struct *p);
+extern void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p);
 extern void acct_update_integrals(struct task_struct *tsk);
 extern void acct_account_cputime(struct task_struct *tsk);
 extern void acct_clear_integrals(struct task_struct *tsk);
@@ -28,5 +29,7 @@ extern void acct_clear_integrals(struct task_struct *tsk);
 static inline void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
 {}
+static inline void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
+{}
 static inline void acct_update_integrals(struct task_struct *tsk)
 {}
 static inline void acct_account_cputime(struct task_struct *tsk)
diff --git a/kernel/taskstats.c b/kernel/taskstats.c
index 000000000000..000000000000 100644
--- a/kernel/taskstats.c
+++ b/kernel/taskstats.c
@@ -209,10 +209,10 @@ static int fill_stats_for_pid(pid_t pid, struct taskstats *stats)
 	return 0;
 }
 
 static void tgid_stats_add_task(struct taskstats *stats,
 				struct task_struct *tsk, u64 now_ns)
 {
-	u64 delta, utime, stime;
+	u64 delta, utime, stime, utimescaled, stimescaled;
 
 	/*
 	 * Each accounting subsystem calls its functions here to
@@ -226,15 +226,37 @@ static void tgid_stats_add_task(struct taskstats *stats,
 	/* calculate task elapsed time in nsec */
 	delta = now_ns - tsk->start_time;
 	/* Convert to micro seconds */
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_etime += delta;
 
+	/* group walltime, same for every thread, set not summed */
+	delta = now_ns - tsk->group_leader->start_time;
+	do_div(delta, NSEC_PER_USEC);
+	stats->ac_tgetime = delta;
+
 	task_cputime(tsk, &utime, &stime);
 	stats->ac_utime += div_u64(utime, NSEC_PER_USEC);
 	stats->ac_stime += div_u64(stime, NSEC_PER_USEC);
 
+	task_cputime_scaled(tsk, &utimescaled, &stimescaled);
+	stats->ac_utimescaled += div_u64(utimescaled, NSEC_PER_USEC);
+	stats->ac_stimescaled += div_u64(stimescaled, NSEC_PER_USEC);
+
 	stats->nvcsw += tsk->nvcsw;
 	stats->nivcsw += tsk->nivcsw;
+
+	stats->ac_minflt += tsk->min_flt;
+	stats->ac_majflt += tsk->maj_flt;
+
+	/* total tasks over the group lifetime, one per thread */
+	stats->ac_tgid_tasks++;
+
+	/* extended accounting, summed except highwater which is a max */
+	xacct_add_tgid_tsk(stats, tsk);
+
+	/* exe info comes from the leader only, every thread shares it */
+	if (tsk == tsk->group_leader)
+		exe_add_tsk(stats, tsk);
 }
 
 static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 000000000000..000000000000 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -113,6 +113,41 @@ void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
 	stats->cancelled_write_bytes = 0;
 #endif
 }
+
+/* Same math as xacct_add_tsk(), summed, highwater is a max. */
+void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
+{
+	struct mm_struct *mm;
+	u64 coremem, virtmem, hiwater_rss, hiwater_vm;
+
+	/* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integrals */
+	coremem = p->acct_rss_mem1 * PAGE_SIZE;
+	do_div(coremem, 1000 * KB);
+	stats->coremem += coremem;
+	virtmem = p->acct_vm_mem1 * PAGE_SIZE;
+	do_div(virtmem, 1000 * KB);
+	stats->virtmem += virtmem;
+	mm = get_task_mm(p);
+	if (mm) {
+		/* adjust to KB unit */
+		hiwater_rss = get_mm_hiwater_rss(mm) * PAGE_SIZE / KB;
+		hiwater_vm = get_mm_hiwater_vm(mm) * PAGE_SIZE / KB;
+		if (hiwater_rss > stats->hiwater_rss)
+			stats->hiwater_rss = hiwater_rss;
+		if (hiwater_vm > stats->hiwater_vm)
+			stats->hiwater_vm = hiwater_vm;
+		mmput(mm);
+	}
+	stats->read_char += p->ioac.rchar & KB_MASK;
+	stats->write_char += p->ioac.wchar & KB_MASK;
+	stats->read_syscalls += p->ioac.syscr & KB_MASK;
+	stats->write_syscalls += p->ioac.syscw & KB_MASK;
+#ifdef CONFIG_TASK_IO_ACCOUNTING
+	stats->read_bytes += p->ioac.read_bytes & KB_MASK;
+	stats->write_bytes += p->ioac.write_bytes & KB_MASK;
+	stats->cancelled_write_bytes += p->ioac.cancelled_write_bytes & KB_MASK;
+#endif
+}
 #undef KB
 #undef MB
 
-- 
2.43.0
