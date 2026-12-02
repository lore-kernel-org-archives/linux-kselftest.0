Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245484;
	b=guX9MTeKeiagjSf/Z9ZHNo1qMs7reX73fWgntlp4lDbtqCwAG7vXZTB7/djxwj+T0wll
	 GNptMc123iEtuUqrmpwalfk269Dsd98k+3LjJvxTT7TH6j/zL3aSoiVog+0vwIsyrwYjI
	 JrYAD5EjXwcME1J/SBSXsF9/RRnGigQAw7/bpy66xP+TyCbvgAIWvgvdQLqNPdv0vc+al
	 Mh0BfY8QCAklIqmL4OSTfhdqoINF8vHOSg/OZEQEwrhTbzKiam0ZNhQT4UwvQQPSZIJ96
	 4GfsvlYvh3yOEIGaz88xpQMQi5q8ySLBYjfeK4wIPO1MqdODzpMEsZPTAb33xbbaDsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NWeGMx8JwRICZbLhCDvD/uhWGMjI8IONuafq0FP66IY=;
	b=ewRUbRvuMPiNjKRouj09jhdLQ2I9OPPMlPvFo2oRmhvLckWGrkwG6K1NSUPDsHmwPyPj
	 1E9LM1JPOqXiPS8lMDbJI9zumq0KWp2qaT1L4qOFGjanxBVjj92UAGrrnFR10s/ym60WG
	 Koh1fVeUDSDDHpScBqPAxr2pdPxVVBt5bkPkpM5aqYWRV3laO3q9GFRSrch/N7aH2eW0K
	 Nokx4SQDzSyj9X7eXSeWkHvPbHRCH7iWZH6V0qhPY3EtIvOpPvofS7o8xB/LwZSDf+GK/
	 JxVKA8cqTfpl09LCYll2UkmnovPzwX7JTymA1Pag3gKw7tJMy5dN5Nnj4Zgg+mZ+B4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="cB//YBtr";
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C328A606A683
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 21:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C328A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cB//YBtr
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-574f8578e48so11998820b6e.2
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 13:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245483; x=1796850283; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWeGMx8JwRICZbLhCDvD/uhWGMjI8IONuafq0FP66IY=;
        b=cB//YBtrEilzM6EZlSsu7vIl3S61HIIuFf4dA6+5j4XZPWLdt8LhFoUZR6nD81aPcB
         dPD4t+hFZooS+yobUHh8TE7URzfeCXjrEfgIbPtArBIxH+YKX/SmmK1qGCErilFomV5M
         i+LznvUGCjygnh/HbYEwkuqSxurjSSEYyzgYS5ceNXxqdM1IFG5m+KiYaPSiMAQ5nYi4
         S6bXLQUq3CR1XxtJGkk917hkTDVJCRghfbgejT4Kjz5JcdLe8BymanZlsBEp04qdD6vS
         dTl681GVC9yu3Qa69RuilMdoe8WyB3dU0bU3/BoNOLtYWcpicvR7pqKnfyYHm4uYJeEA
         /dqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245483; x=1796850283;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NWeGMx8JwRICZbLhCDvD/uhWGMjI8IONuafq0FP66IY=;
        b=apMuDJH6M+3sndPXqK0EulMWJP38wEQhw8K5Mun01vQZcw41HbY/+M1VvbGFnVlpah
         Afl+naeH1BjjU/2ZRcydJyRjzisUAoWOToLfwBf4FMw/7+Of8YuY4f0d5QCZ5GjxOKs8
         8FYZ6+U9epi0ACfKp32ndz3yR1AUxLVuzXXZIwLFg151kw+xatzIcQW9Ae/MwiT0hUMV
         JmN8eR5BCD5Yd/7HZzogWC3vBJg+qjphnRKvqCiFxq7qdE7mkuqkMW695iH8/kooA7Pl
         DgeSjrxpiK11NU9uv3nszoA4uszLZQ20G/wEQDw0p0cVj7IN1QvebzSNQjdQIVJcV6QH
         TJrg==
X-Forwarded-Encrypted: i=1; AL+hErEN6sXzeoSSiLEBPdzqIM65nW9vuHbjLNpDdZF+OgN3CTQ/a6N6htnxcA5nIGXbTfsRWnp70f19J6i+3ha3xlM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5hIqa/hSoEt6jwh0ePazZLebCZdXUCxX1QFKI18MldfPyOzd/
	nFDZ1gmxCfnHpRTF4s+3TWGeq66YuJjCc0ODeo9uZIxQqgQC5lZGvLjs2Gm3EeFgq32sg3yRUpz
	H+FUSgW6twQ==
X-Received: from jagp27-n2.prod.google.com ([2002:a05:6638:9b:20b0:61c:b6b7:f372])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:16a1:b0:572:d0fb:ae64
 with SMTP id 5614622812f47-57a0bb6f16fmr40889340b6e.54.1796245482398; Wed, 02
 Dec 2026 13:04:42 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:04 -0800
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
Message-ID: <20261202210415.517651-15-bgardon@google.com>
Subject: [PATCH bpf-next v4 14/17] selftests/bpf: Add negative and verifier
 tests for BPF OOM kfuncs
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

Add selftest coverage for BPF OOM kfunc safety boundaries:
- Verifier rejection of bpf_oom_kill_process() from SEC("syscall"), and
  rejection of bpf_out_of_memory() / bpf_oom_proactive_kill() from
  bpf_oom_ops struct_ops callbacks (oom_lock deadlock guard).
- Runtime rejection of init (pid 1, -EPERM) and unknown flags (-EINVAL)
  in bpf_oom_proactive_kill().
- Global (origin__nullable == NULL) proactive termination.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
 .../bpf/prog_tests/test_oom_kfunc_neg.c       | 79 +++++++++++++++++++
 .../bpf/progs/test_oom_fail_ops_oom.c         | 21 +++++
 .../bpf/progs/test_oom_fail_ops_proactive.c   | 23 ++++++
 .../bpf/progs/test_oom_fail_syscall.c         | 15 ++++
 4 files changed, 138 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_ops_proactive.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c

diff --git a/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
new file mode 100644
index 000000000000..8cfe9e3e85bb
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/test_oom_kfunc_neg.c
@@ -0,0 +1,79 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <sys/wait.h>
+#include <test_progs.h>
+#include <bpf/bpf.h>
+
+#include "memory_holder.h"
+#include "progs/test_oom_proactive_kill.h"
+#include "test_oom_proactive_kill.skel.h"
+#include "test_oom_fail_syscall.skel.h"
+#include "test_oom_fail_ops_oom.skel.h"
+#include "test_oom_fail_ops_proactive.skel.h"
+
+/*
+ * Serialized because the global proactive kill subtest acquires oom_lock and
+ * invokes the OOM killer, which can collide with other OOM tests under -j.
+ */
+void serial_test_oom_kfunc_neg(void)
+{
+	struct test_oom_proactive_kill *skel = NULL;
+	struct proactive_kill_args args = {};
+	struct memory_holder worker;
+	int prog_fd, status = 0;
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = &args,
+		.ctx_size_in = sizeof(args),
+	);
+
+	memory_holder_init(&worker);
+
+	/* Verifier rejection checks for kfunc context restrictions */
+	RUN_TESTS(test_oom_fail_syscall);
+	RUN_TESTS(test_oom_fail_ops_oom);
+	RUN_TESTS(test_oom_fail_ops_proactive);
+
+	skel = test_oom_proactive_kill__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	prog_fd = bpf_program__fd(skel->progs.proactive_kill_prog);
+
+	/* Init (pid 1) must be rejected with -EPERM via oom_unkillable_task() */
+	args.cgroup_id = 0;
+	args.pid = 1;
+	args.wait_on_oom_lock = 1;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_init"))
+		ASSERT_EQ((int)topts.retval, -EPERM, "reject_init");
+
+	/* Invalid flags must be rejected with -EINVAL */
+	if (!ASSERT_OK(memory_holder_spawn(&worker, 0, 0, 0, false), "spawn_child") ||
+	    !ASSERT_OK(memory_holder_start(&worker), "start_child") ||
+	    !ASSERT_OK(memory_holder_wait_ready(&worker), "wait_child"))
+		goto cleanup;
+
+	args.cgroup_id = 0;
+	args.pid = worker.pid;
+	args.flags = ~0ULL;
+	args.wait_on_oom_lock = 0;
+	if (ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_bad_flags"))
+		ASSERT_EQ((int)topts.retval, -EINVAL, "reject_bad_flags");
+
+	/* Global proactive kill (origin__nullable == NULL) must succeed */
+	args.cgroup_id = 0;
+	args.pid = worker.pid;
+	args.flags = 0;
+	args.wait_on_oom_lock = 1;
+	if (!ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &topts), "run_global") ||
+	    !ASSERT_OK((int)topts.retval, "global_retval"))
+		goto cleanup;
+
+	ASSERT_EQ(waitpid(worker.pid, &status, 0), worker.pid, "waitpid_global");
+	worker.pid = -1;
+	ASSERT_TRUE(WIFSIGNALED(status) && WTERMSIG(status) == SIGKILL,
+		    "global_sigkill");
+
+cleanup:
+	memory_holder_cleanup(&worker);
+	test_oom_proactive_kill__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
new file mode 100644
index 000000000000..ba6b15c6e407
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_oom.c
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_out_of_memory is not allowed")
+int BPF_PROG(ops_call_out_of_memory, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	return bpf_out_of_memory(oc->memcg, 0, 0);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_oom_ops = {
+	.name = "fail_ops_oom",
+	.handle_out_of_memory = (void *)ops_call_out_of_memory,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_ops_proactive.c b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_proactive.c
new file mode 100644
index 000000000000..24ba2bac1d85
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_ops_proactive.c
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("struct_ops.s/handle_out_of_memory")
+__failure __msg("calling kernel function bpf_oom_proactive_kill is not allowed")
+int BPF_PROG(ops_call_proactive_kill, struct oom_control *oc,
+	     struct cgroup *cgrp)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+
+	return bpf_oom_proactive_kill(oc->memcg, task, "disallowed", 0);
+}
+
+SEC(".struct_ops.link")
+struct bpf_oom_ops fail_proactive_ops = {
+	.name = "fail_ops_proactive",
+	.handle_out_of_memory = (void *)ops_call_proactive_kill,
+};
diff --git a/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
new file mode 100644
index 000000000000..e6aa7017f500
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_oom_fail_syscall.c
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+SEC("syscall")
+__failure __msg("calling kernel function bpf_oom_kill_process is not allowed")
+int syscall_call_oom_kill_process(void *ctx)
+{
+	struct task_struct *task = bpf_get_current_task_btf();
+
+	return bpf_oom_kill_process(NULL, task, "disallowed");
+}
-- 
2.56.1.911.g883d8bcb20-goog

