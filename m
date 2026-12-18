Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614208;
	b=jkokS+m9CCxqvoY7GwtsOrESLEKUcryVsXiLzwKHVuyAswjKLBiWI1PFSXyqXq42hrhm
	 rZDOzBvIbs3FhDnhKMDn/WkgMTmGD7eWMKTss9EPNugNMbNgaHl6d0bg18+HPoecgnBIp
	 f798Bc3mBSWX0RK7j/p995etrGDQRKEq0H3c6g+8jLHvLKlupblGGYHbUIWSQPqONJd1i
	 Jzx/i8so6LBhuQt4KUU8R65OJ74BmNm2QhcXrS2D39mwksxGIXQUXBfhCRluuR8KehenX
	 nfRexYGM32laVKGUf7EWNMiOxgnkfkLpETw7hYRu3IM67LOdI2tkdfj40qhpUcMyatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614208;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SycPFdbz0iBKvzhOxvf+ybVht/1CX1SiRt1oIx+96To=;
	b=TVEVdourySVxltXE6pvTyRjfl1Cfjyrip22Ny5tCgtaYF6scl1+D1lhybwQ8r6FZIcbp
	 iT1rwbNMS5yLgYHHbMdVAg4FtJ38P2szMwQz/oztrdX9DS2+rCm2EXGRlP0pP1NJ+L9Tv
	 GxG+YdHchE2qtd5KSECPTIge2cwtmdlyGElg9iiuSXzVtzF+WhzzK9FphtAOiXtl1hFf7
	 Zlojcu4JLQrFG05MEbiFN2oDNYHE4mX5yUxnOa8g2eFvPhmLe4dto3zT0SZz9eImMVcdN
	 aadLySJc7M3BM9pEAkrRAGNQ3ygXjUbHX4rixGqQm+qAX0CjBKqw3Qz5H3kOe0gQjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=x5ObE+ux;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C371A606A332;
	Fri, 18 Dec 2026 17:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C371A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=x5ObE+ux
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614206;
	bh=SycPFdbz0iBKvzhOxvf+ybVht/1CX1SiRt1oIx+96To=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=x5ObE+uxylFfXvgT1B+YcgwjR1DD4RMgdbJx7C8pEhAJmF9jm6nsIMkO+43z/7Jt9
	 zRRB4kmBEN5gNxI83eDpWaodxtd52MHvtXjq5biEKOMf/q8BGyxu3EauLXc2IXTbLN
	 B+x9UTdZn/UCa7o1V6Agocq5pIreL39UEP1oPZSG2O3xFo2lCcBtMXW0iSHnjtgX2I
	 4MMgpgT2uB50t04vxNwLCl0PEqRqafRkh9Og6QW/kZPCrpegUsI62jEijMt3mekQ+n
	 iKVAdKSeeTSTibudVaRWroZZL8wg5jkos8xQsIJah7LiP2GTjujt8bZLzzpk8jEVvq
	 laeryesMytRJA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7y0Ssdzj6h;
	Fri, 18 Dec 2026 12:16:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: linux-kernel@vger.kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [RFC PATCH v17 03/51] selftests/sched: Test deadline affinity checks with an offline CPU
Date: Fri, 18 Dec 2026 12:15:55 -0500
Message-ID: <aab4274fb0c1df8515c83ed84c0c897d839eb6f9.1797611986.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

From: Juri Lelli <juri.lelli@redhat.com>

An offline CPU is attached to def_root_domain, the root domain of the
CPUs of isolated partitions. The SCHED_DEADLINE affinity checks of
sched_setattr() and sched_setaffinity() require the mask of a task to
hold every CPU of its root domain, offline ones included, so a task of
an isolated partition cannot become a deadline task, or set its mask,
while any other CPU is offline.

Add two cases to the hotplug cases of deadline_bw_test:

 - hotplug_isolated: with hp_cpu offline, a task of an isolated
   partition must be able to set the mask of a deadline task, and to
   become a deadline task. Both fail on tip with EBUSY and EPERM.

 - hotplug_sleeper_pinned: a deadline task asleep on hp_cpu when it
   goes offline stays there, in def_root_domain, while its bandwidth is
   counted in the housekeeping root domain. Pinning it to one CPU must
   still fail with EBUSY. This guards a fix of the first case against
   testing only the active CPUs of def_root_domain, which has none
   without isolated CPUs, so any mask would pass.

Make make_partition_cpus() a wrapper of make_partition_type(), which
can also make an isolated partition.

Signed-off-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../sched/deadline/deadline_bw_test.c         | 265 +++++++++++++++++-
 1 file changed, 260 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index d1fa05e34c22..e76ae748393a 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -354,22 +354,32 @@ static int has_word(const char *list, const char *w)
 	return 0;
 }
 
-/* Make @cg a partition root of the CPUs in @cpus. Return 0, or -1. */
-static int make_partition_cpus(const char *cg, const char *cpus)
+/*
+ * Make @cg a partition of the CPUs in @cpus, of type @type: "root" or
+ * "isolated". Return 0, or -1.
+ */
+static int make_partition_type(const char *cg, const char *cpus, const char *type)
 {
-	char path[PATH_MAX + 32], buf[32];
+	char path[PATH_MAX + 32], buf[32], want[32];
 
 	if (mkdir(cg, 0755) && errno != EEXIST)
 		return -1;
 	if (write_file(cg, "cpuset.cpus", cpus) ||
-	    write_file(cg, "cpuset.cpus.partition", "root"))
+	    write_file(cg, "cpuset.cpus.partition", type))
 		return -1;
 	snprintf(path, sizeof(path), "%s/cpuset.cpus.partition", cg);
-	if (read_file(path, buf, sizeof(buf)) || strcmp(buf, "root\n"))
+	snprintf(want, sizeof(want), "%s\n", type);
+	if (read_file(path, buf, sizeof(buf)) || strcmp(buf, want))
 		return -1;
 	return 0;
 }
 
+/* Make @cg a partition root of the CPUs in @cpus. Return 0, or -1. */
+static int make_partition_cpus(const char *cg, const char *cpus)
+{
+	return make_partition_type(cg, cpus, "root");
+}
+
 /* Make @cg a partition root of CPU @cpu. Return 0, or -1. */
 static int make_partition(const char *cg, int cpu)
 {
@@ -5423,6 +5433,249 @@ static int read_online(int **cpus, int iso);
 /* The shared state of the hotplug cases below, after that of the others */
 #define HP_STATE	(mv_state + 32)
 
+/*
+ * Enable the cpuset controller for the children of the root cgroup, as
+ * run_p_cases() does. Set *@added if it was not enabled. Return 0, or -1.
+ */
+static int cpuset_controller_on(int *added)
+{
+	char path[PATH_MAX + 32], buf[256];
+
+	*added = 0;
+	if (!root[0])
+		return -1;
+	snprintf(path, sizeof(path), "%s/cgroup.subtree_control", root);
+	if (read_file(path, buf, sizeof(buf)))
+		return -1;
+	if (strstr(buf, "cpuset"))
+		return 0;
+	if (write_file(root, "cgroup.subtree_control", "+cpuset"))
+		return -1;
+	*added = 1;
+	return 0;
+}
+
+static void cpuset_controller_off(int added)
+{
+	if (added && write_file(root, "cgroup.subtree_control", "-cpuset"))
+		ksft_print_msg("the cpuset controller stays enabled\n");
+}
+
+/*
+ * An offline CPU joins the default root domain, the root domain of the
+ * CPUs of isolated partitions. The mask of a deadline task must hold every
+ * CPU of its root domain that bandwidth is counted for: the active ones. A
+ * task of an isolated partition I cannot have hp_cpu in its mask. While
+ * hp_cpu is offline, a task of I must still be able to:
+ *  - set the mask of a deadline task: sched_setaffinity();
+ *  - become a deadline task: sched_setattr().
+ * The task becomes a deadline task first, with hp_cpu online, so that each
+ * call is tested on its own.
+ */
+static int hotplug_isolated(void)
+{
+	int iso = top_cpu(1) == hp_cpu ? top_cpu(2) : top_cpu(1);
+	atomic_int *st = HP_STATE;
+	int added, ret = KSFT_PASS, err;
+	char cg_i[PATH_MAX], cpu[16];
+	int *iso_cpus = NULL, niso;
+	pid_t pid;
+
+	niso = read_online(&iso_cpus, 1);
+	free(iso_cpus);
+	if (niso > 0) {
+		ksft_print_msg("isolcpus=domain: a task of I cannot hold every isolated CPU\n");
+		return KSFT_SKIP;
+	}
+	if (cpuset_controller_on(&added) ||
+	    snprintf(cg_i, sizeof(cg_i), "%s/deadline_bw_i", root) >= (int)sizeof(cg_i)) {
+		ksft_print_msg("no cpuset controller\n");
+		cpuset_controller_off(added);
+		return KSFT_SKIP;
+	}
+	snprintf(cpu, sizeof(cpu), "%d", iso);
+	if (make_partition_type(cg_i, cpu, "isolated")) {
+		ksft_print_msg("no isolated partition of CPU %d\n", iso);
+		remove_partition(cg_i);
+		cpuset_controller_off(added);
+		return KSFT_SKIP;
+	}
+	st[0] = 0;
+	pid = fork_child("a task of an isolated partition");
+	if (!pid) {
+		cpu_set_t set;
+
+		if (enter(cg_i, getpid())) {
+			st[0] = -1;
+			_exit(KSFT_SKIP);
+		}
+		st[1] = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+		st[0] = 1;
+		if (st[1] || wait_for(10000, st[0] == 2))
+			_exit(KSFT_SKIP);
+		CPU_ZERO(&set);
+		CPU_SET(iso, &set);
+		st[2] = sched_setaffinity(0, sizeof(set), &set) ? -errno : 0;
+		st[3] = set_other(0);
+		if (!st[3])
+			st[3] = set_deadline(0, 10 * NSEC_PER_MSEC, PERIOD);
+		st[0] = 3;
+		while (1)
+			pause();
+	}
+	if (pid < 0 || wait_for(5000, st[0] != 0) || st[0] < 0) {
+		ksft_print_msg("the task never entered I\n");
+		ret = KSFT_SKIP;
+		goto out;
+	}
+	if (st[1]) {
+		ksft_print_msg("a task of I refused SCHED_DEADLINE with all CPUs online: %s\n",
+			       strerror(-st[1]));
+		ret = KSFT_SKIP;
+		goto out;
+	}
+	err = cpu_online(hp_cpu, 0);
+	if (err) {
+		ksft_print_msg("offline of CPU %d refused: %s\n", hp_cpu, strerror(-err));
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	st[0] = 2;
+	if (wait_for(5000, st[0] == 3)) {
+		ksft_print_msg("the task of I never answered\n");
+		ret = KSFT_FAIL;
+	} else {
+		if (st[2]) {
+			ksft_print_msg("CPU %d offline: a deadline task of I, mask refused: %s\n",
+				       hp_cpu, strerror(-st[2]));
+			ret = KSFT_FAIL;
+		}
+		if (st[3]) {
+			ksft_print_msg("CPU %d offline: a task of I, SCHED_DEADLINE refused: %s\n",
+				       hp_cpu, strerror(-st[3]));
+			ret = KSFT_FAIL;
+		}
+	}
+	cpu_up(hp_cpu);
+out:
+	reap(pid);
+	remove_partition(cg_i);
+	cpuset_controller_off(added);
+	return ret;
+}
+
+static sem_t hp_sleeper_wake;
+
+/* Run on hp_cpu, then sleep there until the case wakes it up. */
+static void *hp_sleeper(void *arg)
+{
+	atomic_int *st = HP_STATE;
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(hp_cpu, &set);
+	if (sched_setaffinity(0, sizeof(set), &set)) {
+		st[0] = -1;
+		return NULL;
+	}
+	spin_ns(NSEC_PER_MSEC);
+	st[2] = gettid_();
+	st[0] = 1;
+	sem_wait_sig(&hp_sleeper_wake);
+	return NULL;
+}
+
+/*
+ * A sleeping task stays on the CPU it last ran on, even once that CPU is
+ * offline. The CPU is then in the default root domain, but the bandwidth
+ * of a deadline task asleep there is counted in the housekeeping root
+ * domain. Its mask must still hold every CPU of that root domain:
+ * sched_setaffinity() to a single CPU must fail with EBUSY.
+ *
+ * Without isolated CPUs, the default root domain then has no active CPU.
+ * A test against its active CPUs alone would accept any mask.
+ */
+static int hotplug_sleeper_pinned(void)
+{
+	atomic_int *st = HP_STATE;
+	int ret = KSFT_PASS, err;
+	pid_t pid, tid;
+
+	st[0] = 0;
+	pid = fork_child("a deadline sleeper on the CPU to take offline");
+	if (!pid) {
+		cpu_set_t all, one;
+		pthread_t t;
+
+		if (sched_getaffinity(0, sizeof(all), &all) ||
+		    sem_init(&hp_sleeper_wake, 0, 0) ||
+		    pthread_create(&t, NULL, hp_sleeper, NULL)) {
+			st[0] = -1;
+			_exit(KSFT_FAIL);
+		}
+		if (wait_for(5000, st[0] != 0) || st[0] < 0 ||
+		    wait_for(1000, proc_state_of(st[2]) == 'S')) {
+			st[0] = -1;
+			_exit(KSFT_FAIL);
+		}
+		/* Asleep: a wider mask leaves it on hp_cpu. */
+		if (sched_setaffinity(st[2], sizeof(all), &all))
+			st[3] = -errno;
+		else
+			st[3] = set_deadline(st[2], 10 * NSEC_PER_MSEC, PERIOD);
+		st[0] = 2;
+		if (st[3] || wait_for(10000, st[0] == 3))
+			_exit(KSFT_SKIP);
+		CPU_ZERO(&one);
+		CPU_SET(online[0], &one);
+		st[4] = sched_setaffinity(st[2], sizeof(one), &one) ? -errno : 0;
+		st[0] = 4;
+		sem_post(&hp_sleeper_wake);
+		join(t);
+		while (1)
+			pause();
+	}
+	if (pid < 0 || wait_for(10000, st[0] == 2 || st[0] < 0) || st[0] < 0) {
+		ksft_print_msg("the sleeper never slept on CPU %d\n", hp_cpu);
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	tid = st[2];
+	if (st[3]) {
+		ksft_print_msg("the sleeper refused SCHED_DEADLINE: %s\n", strerror(-st[3]));
+		ret = KSFT_SKIP;
+		goto out;
+	}
+	err = cpu_online(hp_cpu, 0);
+	if (err) {
+		ksft_print_msg("offline of CPU %d refused: %s\n", hp_cpu, strerror(-err));
+		ret = KSFT_FAIL;
+		goto out;
+	}
+	if (task_cpu_of(tid) != hp_cpu) {
+		ksft_print_msg("the sleeper left CPU %d at its offline\n", hp_cpu);
+		ret = KSFT_SKIP;
+	} else {
+		st[0] = 3;
+		if (wait_for(5000, st[0] == 4)) {
+			ksft_print_msg("the sleeper's process never answered\n");
+			ret = KSFT_FAIL;
+		} else if (!st[4]) {
+			ksft_print_msg("a deadline sleeper on offline CPU %d pinned to CPU %d\n",
+				       hp_cpu, online[0]);
+			ret = KSFT_FAIL;
+		} else if (st[4] != -EBUSY) {
+			ksft_print_msg("the pinning refused with %s, not EBUSY\n",
+				       strerror(-st[4]));
+			ret = KSFT_FAIL;
+		}
+	}
+	cpu_up(hp_cpu);
+out:
+	reap(pid);
+	return ret;
+}
+
 static int dl_iso;	/* the isolated CPU of hotplug_dl_isolated() */
 static sem_t dl_wake;
 
@@ -5780,6 +6033,8 @@ static const struct hp_case {
 } hp_cases[] = {
 	{ "hotplug_refused", hotplug_refused },
 	{ "hotplug_server", hotplug_server },
+	{ "hotplug_isolated", hotplug_isolated },
+	{ "hotplug_sleeper_pinned", hotplug_sleeper_pinned },
 	{ "hotplug_dl_isolated", hotplug_dl_isolated },
 };
 
-- 
2.47.3

