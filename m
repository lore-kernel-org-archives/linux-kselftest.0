Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506971;
	b=U9hfWzv8b9GBS9zrm/Ss3oxkG7oN+s8qjcnSX0O8RiVvKbmxzYhjNF7cko688r2LI0Tr
	 zgucNmJRRGUaVS1XXk9RYKXHy7W3rc+8bL0jfVJngYwYwy4Au5Z+Wigd9Wgt3vn7Gjdl2
	 Nyv4U5nfkrJMNt/+9xK5jD3NkmOx9VNIzlvm3Y2QAxbqEjxXAZk5p6YlBEb1vzY90rqQy
	 EqVKICKnVAmfg742QD2IeI1iEVlDZ6xW1kMf1+07KjtkBNpmxgMQ+BrKfPI9sNBYvio2q
	 QOfZo8Lb0q7AZKXH1y+qx0zIAqXePtYCTvEwv4rZWm2srOObKOt1uhsHgpgwxW+lZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506971;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=iDE6Fpr/4TAvizNI+UACAZn6hW1l1qe9aIptzYXpNfE=;
	b=u96uQT0stQwoTgfPI3CCboWefEqn0jqQjrzwnObpI2iIB2+gOCiUDbTy4M2dUgcAtXTn
	 L31R5e60IiU/rO4HAIE9MwTjLdS4Frjm1+BnnYpdt0xnZN4eJf2l0D8ZTx3nc1Ms0+QqV
	 Dkjk+s7MBDHciasRNXWrFCZZ0YL5mKzp7xXWDuGCdVSHq90c13apnqcME8NSh7rfbOMSe
	 08FamAG2mR1mJ+Ebauu22vcQ9Asy6wOXDoBKC+EmBfOSd5D869frQCgPDnqRn10bdKg82
	 fHd891DjYHy5dH6cC+i7oAfYflVes8/OthpZOmWHJkHm2qfDTFyYh3FjTlGeoYsjRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=luke.archi;
	spf=pass smtp.mailfrom=luke.archi;
	dkim=pass header.d=luke.archi header.i=@luke.archi header.a=rsa-sha256 header.s=protonmail3 header.b=DafUwKhF;
	arc=none smtp.remote-ip=109.224.244.21
Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2159D606A330;
	Tue, 29 Dec 2026 01:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2159D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=luke.archi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=luke.archi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=luke.archi header.i=@luke.archi header.a=rsa-sha256 header.s=protonmail3 header.b=DafUwKhF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=luke.archi;
	s=protonmail3; t=1798506968; x=1798766168;
	bh=iDE6Fpr/4TAvizNI+UACAZn6hW1l1qe9aIptzYXpNfE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=DafUwKhFOVsb/HKara6GGjyoXEmiSU803GmPTyyFe3sNJHze3H7rrmBwhanOzB1TV
	 MgFWPRInQDfSVU5/7tghmBEY81frwQIQf+/ZM7XGJuy6lqZmKitnzr7kn4zRKfaLRX
	 TNVMSEwtopn7SBYVgIIQ2aEYDdff3SdLKk50P0KpBo2dFwWLFqLsdDV0YYCXQzHgkL
	 D78q4uuGPSqNTKnFHa7c+pEIeWMDkijIhKcY/xZcVnCnR5e+tTJ6NQtcxEtZl30OYc
	 QzLIMy4CUc8MTzB88oqDhsCy1yDidIIrtX48I4gsEDMR2XYC/g4e+Un9xS92DkAdo7
	 tHueCpEN8rDeQ==
Date: Tue, 29 Dec 2026 01:16:01 +0000
To: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>
From: "Jinyuan (Luke) Lu" <t@luke.archi>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, linux-kernel@vger.kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, James Sawyer <jamessawyer@outlook.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev, Thomas Gleixner <tglx@kernel.org>, Sahil Chandna <chandna.sahil@gmail.com>
Subject: [PATCH bpf 2/2] selftests/bpf: Test RCU grace periods during BPF_PROG_TEST_RUN
Message-ID: <20261229011511.24743-3-t@luke.archi>
In-Reply-To: <20261229011511.24743-1-t@luke.archi>
References: <20261229011511.24743-1-t@luke.archi>
Feedback-ID: 108370102:user:proton
X-Pm-Message-ID: 3441e4872c9d8e24a157b5a691e774a2ea535935
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Start two test runs with a huge repeat count on the same CPU, so that they
preempt each other. Once both have started, wait for RCU 20 times. All
waits together must finish within 5 seconds.

Without the fix, the test failed in all 40 runs on a KASAN kernel with
2 CPUs, with preempt=3Dfull and preempt=3Dlazy. On PREEMPT_RT without the f=
ix,
it passed with 2 CPUs but hung with 8 CPUs, despite the 10-second alarms.
With the fix, it passed with both.

Signed-off-by: Jinyuan (Luke) Lu <t@luke.archi>
---
 .../selftests/bpf/prog_tests/prog_run_rcu.c   | 125 ++++++++++++++++++
 .../selftests/bpf/progs/test_prog_run_rcu.c   |  19 +++
 2 files changed, 144 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/prog_run_rcu.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_prog_run_rcu.c

diff --git a/tools/testing/selftests/bpf/prog_tests/prog_run_rcu.c b/tools/=
testing/selftests/bpf/prog_tests/prog_run_rcu.c
new file mode 100644
index 000000000..a444f90ed
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/prog_run_rcu.c
@@ -0,0 +1,125 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+#include <sched.h>
+#include <test_progs.h>
+#include <network_helpers.h>
+#include <sys/wait.h>
+
+#include "test_prog_run_rcu.skel.h"
+
+#define NR_RUNNERS=09=092 /* size of started[] in the program */
+#define NR_GRACE_PERIODS=0920
+#define RUN_SECS=09=0910
+#define BUDGET_NS=09=09(5 * 1000000000ULL)
+
+/* Repeats until a signal arrives. The alarm is for the case that the pare=
nt
+ * is stuck waiting for RCU.
+ */
+static void run_forever(int prog_fd, int cpu, int runner)
+{
+=09struct __sk_buff skb =3D { .mark =3D runner };
+=09LIBBPF_OPTS(bpf_test_run_opts, topts,
+=09=09.data_in =3D &pkt_v4,
+=09=09.data_size_in =3D sizeof(pkt_v4),
+=09=09.ctx_in =3D &skb,
+=09=09.ctx_size_in =3D sizeof(skb),
+=09=09.repeat =3D 0xffffffff,
+=09);
+=09cpu_set_t cpus;
+=09sigset_t set;
+
+=09CPU_ZERO(&cpus);
+=09CPU_SET(cpu, &cpus);
+=09if (sched_setaffinity(0, sizeof(cpus), &cpus))
+=09=09_exit(1);
+
+=09signal(SIGALRM, SIG_DFL);
+=09sigemptyset(&set);
+=09sigaddset(&set, SIGALRM);
+=09sigprocmask(SIG_UNBLOCK, &set, NULL);
+=09alarm(RUN_SECS);
+=09bpf_prog_test_run_opts(prog_fd, &topts);
+=09_exit(1);
+}
+
+static pid_t reap(pid_t pid)
+{
+=09pid_t ret;
+
+=09do {
+=09=09ret =3D waitpid(pid, NULL, 0);
+=09} while (ret < 0 && errno =3D=3D EINTR);
+=09return ret;
+}
+
+static bool all_started(struct test_prog_run_rcu *skel)
+{
+=09int i;
+
+=09for (i =3D 0; i < NR_RUNNERS; i++)
+=09=09if (!READ_ONCE(skel->bss->started[i]))
+=09=09=09return false;
+=09return true;
+}
+
+/* BPF_PROG_TEST_RUN must not hold up RCU grace periods while it repeats. =
Two
+ * runners share a CPU, so that they preempt each other between the runs.
+ */
+void test_prog_run_rcu(void)
+{
+=09struct test_prog_run_rcu *skel;
+=09pid_t pids[NR_RUNNERS];
+=09int i, cpu, err, nr =3D 0;
+=09cpu_set_t cpus;
+=09__u64 start;
+
+=09/* membarrier() does not wait for RCU on one CPU or with nohz_full. */
+=09if (!ASSERT_OK(sched_getaffinity(0, sizeof(cpus), &cpus), "getaffinity"=
))
+=09=09return;
+=09err =3D kern_sync_rcu();
+=09if (CPU_COUNT(&cpus) < 2 || (err && (errno =3D=3D EINVAL || errno =3D=
=3D ENOSYS))) {
+=09=09test__skip();
+=09=09return;
+=09}
+=09if (!ASSERT_OK(err, "kern_sync_rcu"))
+=09=09return;
+=09for (cpu =3D CPU_SETSIZE - 1; !CPU_ISSET(cpu, &cpus); cpu--)
+=09=09;
+
+=09skel =3D test_prog_run_rcu__open_and_load();
+=09if (!ASSERT_OK_PTR(skel, "open_and_load"))
+=09=09return;
+
+=09for (nr =3D 0; nr < NR_RUNNERS; nr++) {
+=09=09pids[nr] =3D fork();
+=09=09if (!ASSERT_GE(pids[nr], 0, "fork"))
+=09=09=09goto cleanup;
+=09=09if (!pids[nr])
+=09=09=09run_forever(bpf_program__fd(skel->progs.mark_started), cpu, nr);
+=09}
+
+=09start =3D get_time_ns();
+=09while (!all_started(skel) && get_time_ns() - start < BUDGET_NS)
+=09=09usleep(1000);
+=09if (!ASSERT_TRUE(all_started(skel), "runners started"))
+=09=09goto cleanup;
+
+=09start =3D get_time_ns();
+=09for (i =3D 0; i < NR_GRACE_PERIODS; i++) {
+=09=09if (!ASSERT_OK(kern_sync_rcu(), "kern_sync_rcu"))
+=09=09=09break;
+=09=09if (get_time_ns() - start > BUDGET_NS)
+=09=09=09break;
+=09}
+=09ASSERT_EQ(i, NR_GRACE_PERIODS, "grace periods within the time budget");
+
+cleanup:
+=09while (nr--) {
+=09=09/* The result counts only if the runners were still active. */
+=09=09if (!ASSERT_EQ(waitpid(pids[nr], NULL, WNOHANG), 0, "runner active")=
)
+=09=09=09continue;
+=09=09kill(pids[nr], SIGKILL);
+=09=09ASSERT_EQ(reap(pids[nr]), pids[nr], "runner reaped");
+=09}
+=09test_prog_run_rcu__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/test_prog_run_rcu.c b/tools/=
testing/selftests/bpf/progs/test_prog_run_rcu.c
new file mode 100644
index 000000000..84c982fe1
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_prog_run_rcu.c
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <stdbool.h>
+#include <bpf/bpf_helpers.h>
+
+bool started[2];
+
+/* The test passes the number of the runner as mark. */
+SEC("tc")
+int mark_started(struct __sk_buff *skb)
+{
+=09__u32 runner =3D skb->mark;
+
+=09if (runner < 2)
+=09=09started[runner] =3D true;
+=09return 0;
+}
+
+char _license[] SEC("license") =3D "GPL";

