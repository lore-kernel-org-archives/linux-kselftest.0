Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333683;
	b=qS7qsgbGcBc/a1xvRfca4/joJ6vz/TsRiBIboGvCyAGX/2PMWkTNnYvduB2m2AJsF91K
	 TY3R/cyO5JoAgblZ+zxnV8nFKnEr4zvmWY7XQ8B4cwe/uugushqyYcCv9PL8ipPZXWxFP
	 uMpIuXJh+n7SnSaMZcQzLfKZ2XDB+G/r5ZB+HrOEKPhh543HvLwM9rbfv+QOq/TMvmsTq
	 g3scmXtvyqLmyHOCsg23JLBHF1ew9t97njg/BLv2dPJ/jStMgJvJcs3SX/l6pcFBXXrzy
	 tQYwGy7w0UOqnWGH/EC7knDNSD0D+PR1bm0KuDZjQmonKdLuAi9UMS1id+3npNC+FZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333683;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9vCzm43B2B5Vq3x3RLbILqiM9/OPC90ZLaK9AkatpjM=;
	b=yLg7K5+kSPPaYbNpkna9w4PL7fDL0OLUhbg9YVYwj4RHDiNxkZzs8CSYL/nAsDVG3zWN
	 dnXxVsuXW+poGU1JnUWAT0kP4PvWzC/Q1/WA4xJ+KV+IZ97JHkPpw0LhFYM7F5ZFd+89x
	 a8gblsKboLITYGVczX5+txr6D6iKDolFWo4D33WxlkQ7qROqDG0YYi3qzNXqBFOTzu0BF
	 irmEnA6PmxEzXRh8gjayyELPcfdFdPcmxxvnxIdlAv79y+j1/GCPg2ofqKyaRfYbf9jTK
	 EMaCSJ9c8d5LgIDkzmQ3rchGwahls3NY5/xxTd/HgQY8m/0jJFhFHlePVJOG/vkr+1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A1ehMqML;
	arc=none smtp.remote-ip=91.218.175.87
Received: from mta0.migadu.com (out-87.mta0.migadu.com [91.218.175.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF88A606A6A7
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF88A606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A1ehMqML
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cCXZnkqYOYx0AqJwvEiOWipArlN/uIBA7vXrmJdks0A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797333680; v=1; x=1797938480;
 b=A1ehMqMLwba23+NDtQ0bT4u2LDyl7ozQKFkHJ2MR6rg0QH/Ta7dMU87cqxFMkLxNKd1AtBlp
 11k6zL1WAPUS0JAIDXZYEL1k4h6Xf2AKaMan9rzzojq1AaCVCfwNDlJWCTvXqbpgRCGCe8A0VJu
 xc8fgFvuZ9I4EwxY07K/bymU=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 42f136daa3b13cf2;
	Tue, 15 Dec 2026 11:21:19 +0000
X-Mizu-Trace-ID: 42f136daa3b13cf2
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Balbir Singh <balbirs@nvidia.com>,
	Balbir Singh <bsingharora@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Yiyang Chen <cyyzero16@gmail.com>,
	"Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
	Shuah Khan <shuah@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH v2 2/3] taskstats: fill missing fields in TGID accounting
Date: Tue, 15 Dec 2026 11:21:08 +0000
Message-ID: <20261215112109.2101048-3-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215112109.2101048-1-bradley.morgan@linux.dev>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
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
in ac_tgetime, set from the group leader, not summed. Well, the
counter bit is a edge case within itself, dead threads counted once
at exit, live threads counted on each query, the live scan is never
written back so a thread is never counted twice..

Hiwater and exe are sampled once per group, outside the siglock.
Yiyang pointed out every thread shares one mm, so reading it per
thread just bounces mm_users for the same numbers, and sashiko
flagged get_task_mm() and get_task_exe_file() taking alloc_lock
under siglock with IRQs off, mmput() can sleep in there. So the
query path picks one live thread under the sighand lock, drops
the lock, then samples that thread. The exit path samples the
exiting thread before taking siglock, taskstats runs before
exit_mm() so the mm is still there. A failed sample leaves the
stored exe alone instead of clobbering it with zeroes when the
leader is already going away.

Link: https://lkml.indiana.edu/2603.3/10973.html
Link: https://lkml.indiana.edu/2603.3/13249.html
Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/linux/tsacct_kern.h |  3 ++
 kernel/taskstats.c          | 92 ++++++++++++++++++++++++++++++++++++-
 kernel/tsacct.c             | 23 ++++++++++
 3 files changed, 116 insertions(+), 2 deletions(-)

diff --git a/include/linux/tsacct_kern.h b/include/linux/tsacct_kern.h
index d8ddce26e..01f06f331 100644
--- a/include/linux/tsacct_kern.h
+++ b/include/linux/tsacct_kern.h
@@ -23,12 +23,15 @@ static inline void bacct_add_tsk(struct user_namespace *user_ns,
 
 #ifdef CONFIG_TASK_XACCT
 extern void xacct_add_tsk(struct taskstats *stats, struct task_struct *p);
+extern void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p);
 extern void acct_update_integrals(struct task_struct *tsk);
 extern void acct_account_cputime(struct task_struct *tsk);
 extern void acct_clear_integrals(struct task_struct *tsk);
 #else
 static inline void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
 {}
+static inline void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
+{}
 static inline void acct_update_integrals(struct task_struct *tsk)
 {}
 static inline void acct_account_cputime(struct task_struct *tsk)
diff --git a/kernel/taskstats.c b/kernel/taskstats.c
index bf517788b..a5d5e88b8 100644
--- a/kernel/taskstats.c
+++ b/kernel/taskstats.c
@@ -22,6 +22,8 @@
 #include <net/genetlink.h>
 #include <linux/atomic.h>
 #include <linux/sched/cputime.h>
+#include <linux/sched/mm.h>
+#include <linux/mm.h>
 
 /*
  * Maximum length of a cpumask that can be specified in
@@ -212,7 +214,7 @@ static int fill_stats_for_pid(pid_t pid, struct taskstats *stats)
 static void tgid_stats_add_task(struct taskstats *stats,
 				struct task_struct *tsk, u64 now_ns)
 {
-	u64 delta, utime, stime;
+	u64 delta, utime, stime, utimescaled, stimescaled;
 
 	/*
 	 * Each accounting subsystem calls its functions here to
@@ -228,17 +230,88 @@ static void tgid_stats_add_task(struct taskstats *stats,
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
+	/* extended accounting, summed, hiwater sampled once outside */
+	xacct_add_tgid_tsk(stats, tsk);
+}
+
+struct tgid_mm_sample {
+	u64 hiwater_rss;
+	u64 hiwater_vm;
+	u64 exe_dev;
+	u64 exe_inode;
+	bool have_mm;
+	bool have_exe;
+};
+
+/* Every thread shares one mm, sample it once, no siglock held. */
+static void sample_tgid_mm(struct task_struct *tsk,
+			   struct tgid_mm_sample *sample)
+{
+	struct file *exe_file;
+	struct mm_struct *mm;
+
+	memset(sample, 0, sizeof(*sample));
+	mm = get_task_mm(tsk);
+	if (mm) {
+		sample->hiwater_rss =
+			get_mm_hiwater_rss(mm) * PAGE_SIZE / 1024;
+		sample->hiwater_vm =
+			get_mm_hiwater_vm(mm) * PAGE_SIZE / 1024;
+		sample->have_mm = true;
+		mmput(mm);
+	}
+	exe_file = get_task_exe_file(tsk);
+	if (exe_file) {
+		sample->exe_dev =
+			huge_encode_dev(exe_file->f_inode->i_sb->s_dev);
+		sample->exe_inode = exe_file->f_inode->i_ino;
+		sample->have_exe = true;
+		fput(exe_file);
+	}
+}
+
+/* A failed sample leaves the stored values alone, no clobber. */
+static void apply_tgid_mm_sample(struct taskstats *stats,
+				 const struct tgid_mm_sample *sample)
+{
+	if (sample->have_mm) {
+		if (sample->hiwater_rss > stats->hiwater_rss)
+			stats->hiwater_rss = sample->hiwater_rss;
+		if (sample->hiwater_vm > stats->hiwater_vm)
+			stats->hiwater_vm = sample->hiwater_vm;
+	}
+	if (sample->have_exe) {
+		stats->ac_exe_dev = sample->exe_dev;
+		stats->ac_exe_inode = sample->exe_inode;
+	}
 }
 
 static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
 {
-	struct task_struct *tsk, *first;
+	struct task_struct *tsk, *first, *live = NULL;
+	struct tgid_mm_sample sample;
 	unsigned long flags;
 	int rc = -ESRCH;
 	u64 now_ns;
@@ -263,10 +336,19 @@ static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
 		if (tsk->exit_state)
 			continue;
 
+		if (!live) {
+			get_task_struct(tsk);
+			live = tsk;
+		}
 		tgid_stats_add_task(stats, tsk, now_ns);
 	}
 
 	unlock_task_sighand(first, &flags);
+	if (live) {
+		sample_tgid_mm(live, &sample);
+		apply_tgid_mm_sample(stats, &sample);
+		put_task_struct(live);
+	}
 	rc = 0;
 out:
 	rcu_read_unlock();
@@ -281,15 +363,21 @@ static int fill_stats_for_tgid(pid_t tgid, struct taskstats *stats)
 
 static void fill_tgid_exit(struct task_struct *tsk)
 {
+	struct tgid_mm_sample sample;
 	unsigned long flags;
 	u64 now_ns;
 
+	if (!READ_ONCE(tsk->signal->stats))
+		return;
+
+	sample_tgid_mm(tsk, &sample);
 	spin_lock_irqsave(&tsk->sighand->siglock, flags);
 	if (!tsk->signal->stats)
 		goto ret;
 
 	now_ns = ktime_get_ns();
 	tgid_stats_add_task(tsk->signal->stats, tsk, now_ns);
+	apply_tgid_mm_sample(tsk->signal->stats, &sample);
 ret:
 	spin_unlock_irqrestore(&tsk->sighand->siglock, flags);
 	return;
diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c..8b8c4fac1 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -119,6 +119,29 @@ void xacct_add_tsk(struct taskstats *stats, struct task_struct *p)
 	stats->cancelled_write_bytes = 0;
 #endif
 }
+
+/* Same math as xacct_add_tsk(), summed. Hiwater is sampled once. */
+void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
+{
+	u64 coremem, virtmem;
+
+	/* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integrals */
+	coremem = p->acct_rss_mem1 * PAGE_SIZE;
+	do_div(coremem, 1000 * KB);
+	stats->coremem += coremem;
+	virtmem = p->acct_vm_mem1 * PAGE_SIZE;
+	do_div(virtmem, 1000 * KB);
+	stats->virtmem += virtmem;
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

