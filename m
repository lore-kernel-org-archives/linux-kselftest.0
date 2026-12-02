Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245477;
	b=kvy0KHFtUZ1/yStT12ndYZGz6d74LgokULaykhC4ozEjwWHbmz0UloU1HBRLNI3rCYvG
	 PIBI0OnKYcunqrozgtedvCtqPRgTQgUL0eX7hKxl9D+sBIYNzKA0epp+WYTf1LRffAsSI
	 4lBgk1pW8xy/KS+iAEg7qITcNBUBoNKp5LsmGHkvVrBWG1HBlWJ2jB0UoVjnU6ZSVYLuq
	 jawILTcNnNyxw1RqFoDRZ+dmUCMuaqeBkPhNO/hWrNUOdMphKgeC1T1/XQ62kRw00Y+1i
	 5aXoBIxDkb5QaNc9BwCvaAmeA/NhYa8VDigWEuidv27mnWD282IKe7kJKFKnSThbQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ClrY9waFb2VvGq4AWhec5Gc0rp8E1Sue5c8Mo2vYSCo=;
	b=xG8qSx5O+UTNCRd5juKGuUtoCou8Uoqzvmgx3Tylfd0Ipkmem9NBxWfc69eAQ1RSj8I+
	 g19VSDg1pVN51d+VAkiqPLAXr93SK13KxgaKb+uaOejxvZ2/ma9B+KO4jtlXsmi7CXlbg
	 qflIGpwtBaMkvetcNoY0xI96t6Q1TEUkrVitvD6+jmBFFXKTZ2aCTGxn5hLoW7b7xkVXp
	 hwQrb13615G0oDwoftPW3wZpyaa0x+1qna+R60RuC5RivJrUiarlFcUXpNJFgKH3nksru
	 wYhEzMgrog02Z2LU8O4NnFH5Xp06uE4r7c8NG+SGSvGzPDL4xjOjYDLawlilgIZuo/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ggyRU52N;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFE9606A68D
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 21:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFE9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ggyRU52N
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4a7de733fa9so14021244b6e.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 13:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245476; x=1796850276; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ClrY9waFb2VvGq4AWhec5Gc0rp8E1Sue5c8Mo2vYSCo=;
        b=ggyRU52NWSDDKpZUxOnmGd2/vuBdvGxNF5NsqezQowJQq0vXVKxf219PLsSR2Ch5Zz
         Y1mI/qgNXsK/o8YaW/0DaWTqWfVMrdQly2dMRp0mEf+k9acF5Ux+ZJY3ds5KpII9HHmN
         YhcVFqVvYGLgq+rwESc6riP//YBrsQRPq5GcwMAi2U4fIAx7O/7tb8zQMDITftNKMaOU
         V+2vbCZ4kWFUxeKp/tMN312QpWEB0Ur8iAEtQL4w2gcykChlR2Ytscf0v1jY6OIh28SH
         +6kEITF/WnkckMvg/hcpfHJ+n4WSqQiVeo9U1zB9MzrxgbJekAkzvgdipV1Gsj6runs7
         I89g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245476; x=1796850276;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ClrY9waFb2VvGq4AWhec5Gc0rp8E1Sue5c8Mo2vYSCo=;
        b=soKS6z/9oYcOwhJUyLPWAv6RCaboZsdUUqD48qTTqtOsCRxDeASiANAfrCN2keyLvY
         bkb7DVPX2ypgZlpEQ2Eo/H7egh5qzVubul58UtqdI0jnZm07Gqf7C/D5QwOSGbcOyNmA
         A+O2oOyyPGLtKfRRmZ3meZagB520dB8/dKbnTADB8hBJqcLRxE6rh895th0uIR39Zp3s
         yI+uf0U7kKoKh9jb0vM209B4MtkbvB6z9+pAne/8aWh2wvjYf2Isenrs9yFuJw9JVjB6
         afY+k0qYvK49DPwnTxtoRLpEEVgGdgGAOom8M0UG8E7Ohq9djR1tTyCPgvImAgljzKcw
         447Q==
X-Forwarded-Encrypted: i=1; AL+hErFhoNmF48EtB/5RgMRLf8Qn+hWX2j8NtafevhaR3EFFyfWHq8t0TxfxnmEmvmCeOwGXQalE23TkgM7OMr7aJ6Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JjXnnKi8N7/mFk6eQsR0HxWwzpBYNpdOG2LdLdm9QqbfTSqbb
	mWx9MbElIYbTpqjkYJHkFoySy6XKJyN7Ncul9g/3fZPzL/J+N30XpWemuST5sn4P/KK9EMV9ZNg
	FUweabwa4RA==
X-Received: from ioyg3.prod.google.com ([2002:a05:6602:403:b0:9e9:e318:2af9])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a1f:b0:4d6:93c3:3e8e
 with SMTP id 5614622812f47-57a0d2e7173mr39099977b6e.65.1796245475472; Wed, 02
 Dec 2026 13:04:35 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:00 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-11-bgardon@google.com>
Subject: [PATCH bpf-next v4 10/17] selftests/bpf: Add PSI tracepoint OOM test
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Add a BPF selftest attaching to the psi_avgs_work_tp tracepoint to
monitor memory pressure in a cgroup throttled by memory.high.

When full memory stall growth exceeds 50 ms within an update interval,
the tracepoint schedules a sleepable bpf_task_work callback that invokes
bpf_out_of_memory() for the pressured cgroup, verifying that the
allocating task is terminated with SIGKILL and memory.events records
oom_kill 1.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Updated subject/body from stale "PSI struct ops test" to reflect the
  psi_avgs_work_tp tracepoint design.
- Indexed the BTF-flattened group->total array explicitly as
  total[PSI_AVGS * (NR_PSI_STATES - 1) + PSI_MEM_FULL], added missing
  SPDX header, removed redundant extern __ksym declarations, and
  dropped the first-interval skip.
- Replaced cgroup freezing and racy fork/migration with a sync pipe,
  removed dead struct_ops remnants and FD/child leaks, added runtime PSI
  skip check, verified SIGKILL, and renamed to serial_test_psi().

v3: https://lore.kernel.org/all/20260127024421.494929-18-roman.gushchin@linux.dev/

 .../selftests/bpf/prog_tests/test_psi.c       | 107 ++++++++++++++++++
 tools/testing/selftests/bpf/progs/test_psi.c  |  88 ++++++++++++++
 2 files changed, 195 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_psi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_psi.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_psi.c b/tools/testing/selftests/bpf/prog_tests/test_psi.c
new file mode 100644
index 000000000000..9f3fdf2d6c5b
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_psi.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+#include <bpf/btf.h>
+
+#include "cgroup_helpers.h"
+#include "memory_holder.h"
+
+#define MB (1024UL * 1024UL)
+#include "test_psi.skel.h"
+
+/*
+ * Serialized because this test attaches to the global psi_avgs_work_tp
+ * tracepoint and drives real memory pressure / OOM under memory.high, which
+ * can interfere with other OOM tests running concurrently under test_progs -j.
+ */
+void serial_test_psi(void)
+{
+	const char *parent_cg = "/psi_test";
+	const char *target_cg = "/psi_test/cg";
+	struct test_psi *skel = NULL;
+	struct memory_holder worker;
+	int parent_fd = -1, target_fd = -1;
+	int status = 0, err;
+	unsigned long long cg_id;
+	char buf[4096] = {};
+
+	memory_holder_init(&worker);
+
+	if (access("/proc/pressure/memory", R_OK) != 0) {
+		test__skip();
+		return;
+	}
+
+	err = setup_cgroup_environment();
+	if (!ASSERT_OK(err, "setup_cgroup_environment"))
+		return;
+
+	parent_fd = create_and_get_cgroup(parent_cg);
+	if (!ASSERT_GE(parent_fd, 0, "create parent cgroup"))
+		goto cleanup;
+
+	err = write_cgroup_file(parent_cg, "cgroup.subtree_control", "+memory");
+	if (!ASSERT_OK(err, "enable memory controller"))
+		goto cleanup;
+
+	target_fd = create_and_get_cgroup(target_cg);
+	if (!ASSERT_GE(target_fd, 0, "create target cgroup"))
+		goto cleanup;
+
+	cg_id = get_cgroup_id(target_cg);
+	if (!ASSERT_GT(cg_id, 0, "get_cgroup_id"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%lu", 40 * MB);
+	err = write_cgroup_file(target_cg, "memory.high", buf);
+	if (!ASSERT_OK(err, "set memory.high"))
+		goto cleanup;
+	write_cgroup_file(target_cg, "memory.swap.max", "0");
+
+	err = memory_holder_spawn(&worker, 500 * MB, MB, 0, true);
+	if (!ASSERT_OK(err, "spawn worker"))
+		goto cleanup;
+
+	snprintf(buf, sizeof(buf), "%d", worker.pid);
+	err = write_cgroup_file(target_cg, "cgroup.procs", buf);
+	if (!ASSERT_OK(err, "put child into cgroup"))
+		goto cleanup;
+
+	skel = test_psi__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto cleanup;
+
+	skel->bss->high_pressure_cgroup_id = cg_id;
+	skel->bss->my_pid = getpid();
+
+	err = test_psi__attach(skel);
+	if (!ASSERT_OK(err, "attach"))
+		goto cleanup;
+
+	/* Release worker now that it is inside target_cg and PSI BPF is attached */
+	if (!ASSERT_OK(memory_holder_start(&worker), "release worker"))
+		goto cleanup;
+
+	if (!ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid,
+		       "waitpid worker"))
+		goto cleanup;
+	worker.pid = -1;
+
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "worker terminated by SIGKILL");
+
+	if (ASSERT_OK(read_cgroup_file(target_cg, "memory.events",
+				       buf, sizeof(buf)),
+		      "read memory.events"))
+		ASSERT_OK_PTR(strstr(buf, "oom_kill 1"), "oom_kill count check");
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	if (target_fd >= 0)
+		close(target_fd);
+	if (parent_fd >= 0)
+		close(parent_fd);
+	test_psi__destroy(skel);
+	cleanup_cgroup_environment();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_psi.c b/tools/testing/selftests/bpf/progs/test_psi.c
new file mode 100644
index 000000000000..927c1b8323d0
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_psi.c
@@ -0,0 +1,88 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include "bpf_experimental.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include <bpf/bpf_core_read.h>
+
+char _license[] SEC("license") = "GPL";
+
+/* cgroup which will experience the high memory pressure */
+u64 high_pressure_cgroup_id;
+u32 my_pid = 0;
+
+/* last total full memory pressure value */
+u64 last_mem_full_total = 0;
+
+struct elem {
+	struct bpf_task_work tw;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, int);
+	__type(value, struct elem);
+} tw_map SEC(".maps");
+
+static int psi_oom_work(struct bpf_map *map, void *key, void *value)
+{
+	struct cgroup *cgrp;
+	struct mem_cgroup *memcg;
+
+	cgrp = bpf_cgroup_from_id(high_pressure_cgroup_id);
+	if (!cgrp)
+		return 0;
+
+	memcg = bpf_get_mem_cgroup(&cgrp->self);
+	if (memcg) {
+		bpf_out_of_memory(memcg, 0, BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK);
+		bpf_put_mem_cgroup(memcg);
+	}
+
+	bpf_cgroup_release(cgrp);
+	return 0;
+}
+
+static void schedule_oom_work(void)
+{
+	struct task_struct *task;
+	struct elem *val;
+	int key = 0;
+
+	task = bpf_task_from_pid(my_pid);
+	if (task) {
+		val = bpf_map_lookup_elem(&tw_map, &key);
+		if (val)
+			bpf_task_work_schedule_signal(task, &val->tw,
+						      &tw_map, psi_oom_work);
+		bpf_task_release(task);
+	}
+}
+
+SEC("tp_btf/psi_avgs_work_tp")
+int BPF_PROG(psi_avgs, struct psi_group *group)
+{
+	u64 current_total;
+	u64 growth;
+
+	/* Monitor only a single target cgroup */
+	if (group->cgroup_id != high_pressure_cgroup_id)
+		return 0;
+
+	/*
+	 * Check for memory pressure. BTF flattens the 2D array
+	 * total[NR_PSI_AGGREGATORS][NR_PSI_STATES - 1] in vmlinux.h.
+	 */
+	current_total = BPF_CORE_READ(group,
+				      total[PSI_AVGS * (NR_PSI_STATES - 1) +
+					    PSI_MEM_FULL]);
+	growth = current_total - last_mem_full_total;
+	last_mem_full_total = current_total;
+
+	/* Declare an OOM if growth > 50ms within the update period */
+	if (growth > 50000000)
+		schedule_oom_work();
+
+	return 0;
+}
-- 
2.56.1.911.g883d8bcb20-goog

