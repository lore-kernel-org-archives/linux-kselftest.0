Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907645;
	b=4Y5xQmpuYSyZyS3PEAFCR0t1+SObAICmzpFprw4i7xo02EskYrcJvJQ0E3uEgyu4PJyl
	 mYIvrInxsgcOtS050T+9mAtJ69FMOC+4S8gnV9d2yrUeNKdX3XeLsb+7GgtFp5YU3srQ5
	 8b+Ua4w/snjcbik3djXJ3sGhscyn1O7YRz+T36hZb3JTVgK/fCLVE2SnXeNWE8wVE45tD
	 L27zRJr11VAkCbBy1EGbTmq3WUvfeoEmsYVGK049cb8KCwaXcrc7wojiBJ8EvHI/BZFZk
	 jfoaaGxJboaTFe+0rlUCGatZ0PR/lApEyPlXIqm1iqpLUbmePl50Y7SfV+kWmKfvLGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MFntligQ4JDHbWj3k4yoRbblfdAEiR75E4qFtJiRqic=;
	b=HqZ5th/ftooBaTkA+4jRx206CFVlRubDwfpbln395jLORv8cQbRPAoeS2mPfGXgGeSpr
	 eix9SWnTxrVX8307wLND9NaZ0Q/gWCjwp75KQbhKDgolsxErUXhJyxLf9KB33XfhYwMx8
	 aZVQjAqQJ1dgSI9JS5z4+PTMwTJsHJ8RF+GxT4W2iCvNhEj0XWCpZrUEPRkzuCyVhSRYu
	 84AAyHfv7kmWJOuSLpu9lCKtYW9vRueE/fjaCJXIViCtwj6Mgct7mxTjA7mj4+5c5bUcd
	 faS/PPZ0UEq7B/X3GlGbB4pwXEArwbzXedOmxM55C/Ijh4sXwi97UAvKVZgl7tRj1mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUPdCDYX;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E07E606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 13:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E07E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUPdCDYX
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8629fc8ad64so289642a34.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 05:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907644; x=1797512444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFntligQ4JDHbWj3k4yoRbblfdAEiR75E4qFtJiRqic=;
        b=GUPdCDYXSDdPd00c3lP/m85JGbXGrht9juf+ZvGTJSwlj7gxRmeGcS9GGS5ip0T6HL
         5F2uzXeN5G6LNZ+FEZS1DQgl4LsceriECnRyqxD1pHwJjHh92nyFn1i94uMpLxs8qzGL
         VFJJJCZ5eaC62z8XlYsRI2ofesdhQ4TpCPn9DRiKO4KaTOOub1D8p8Os2Sxeo08UfI9Y
         wlf6f3LM0v9pk1unZJTmMNn4FmPRpxev7OilTNbP/SJCli155cywHAw5feR6F8lba5Y8
         nsQkyqw7Feb07pb0QVOoNctIs5sr8yNk/q95bWwqa5ZdeAdHlNNiU6pr+IlKKoAhR7xf
         YKcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907644; x=1797512444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFntligQ4JDHbWj3k4yoRbblfdAEiR75E4qFtJiRqic=;
        b=Kh0iIRNWsgQdCPSXcnjb9crfcl2lvqAh5Zl5VIryXEy1BhJUwcUv34AZp+FwA0Tlph
         INuUr0zI6hgqo3lgxUYn4PQa3yxyeNccUzhaWtmN+AHJBWDpBox2oyAsWGUTaU7aJmqQ
         sIJXGhmPcuA7pVF+JjcpV4tvSrV5j0ML4P97EeUnHGSd2chWgeqflw1CumX+g1t8S7c7
         d70vHwW5O47rIq3NHpMKOFds85wtFAqvu4P0xCzwem8gYQaZ5HHq+OgBEocG+HiNXmP9
         XdAV8VbMeCunTtneNCGMfXwa+Ut/P7yYmrZjeJsA/xXsmZFiP3flvqRl04eWf+WmTvYb
         IlrA==
X-Forwarded-Encrypted: i=1; AL+hErGhwxQVjBtt2H7LHW2x12kaDiXUYWG1H8LfaI5dyP2zj6qqQgYZU0d5Fb/Zo2WPfJR5QWRQPx0ckVkg1xcCd3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sE/2Qf88ojfKIS8Sndh6SW4o4qviSw4fESlp9KnQoRsmJQKOp
	XFRVlOC/m0UFTXO5lVoHIPS6rvEQLXyFrt9jdzBfxJ5kB++s/wDJ2uvt
X-Gm-Gg: AZFdTZcfS7Feaxot6hycvF1GK3IWL0LMUenaOruDEl3HckSOPSH0nr0BfJejXEAe0BG
	Olaql1/wqnygOACCSrlM4XGx2HAgZTlAmPJwSmGlJIwoeypPH4bOArM5iIqK5KtGBIjygt0Ve7m
	rYx2ZvblqUwguIJsNuo8Qy2A+kJLjnVunjZoYaoPSzmwMJbBHa9EYH5b/cuhPS/hFkGzRBOxSLl
	ObAPn9lfryDk5JFVyqGBzct62M5iYRF6AeycY+LRO7KY9rbd8lXA4O0SJcuZCplTa6kY2IhzpYi
	Ke31r+08wflAcVbk65dDuyukflheBHhw+2h9QAo5WX0Lex2sDS7KCQDghE01jajMZFIK3KnJm8U
	tAU201GCbWdxDtOyU7qzR+JRyoB/LMi13/mzYB08a5dcl8waA4uz5pMozxi9WJo63TFEkpEDGMV
	ndV4lKlZCWHgeeji9uTl0qDsaC0fF7I4JxZGA/ksD4PhK4CkmtvJfoFuq3N/4nbvi5uw0Y/UgYJ
	jPw7Ey7Hv1DB3x+rPnMOauy7HhbM7baXLCBB7xTjo3uN/2OTRBQX+oUWVkb3K2rQr+ZpIYPbQvl
	KJLp5jD9UXfxSmnj1fbOUpRqIAHl79OIG7w2QRMkENJYJc7WpxsogvuOv56HdQ==
X-Received: by 2002:a05:6830:6414:b0:863:acd7:a749 with SMTP id 46e09a7af769-8643c35b8fdmr5406997a34.7.1796907643237;
        Thu, 10 Dec 2026 05:00:43 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:14::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9666f6sm5219276a34.15.2026.12.10.05.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:42 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Krush Chavan <krushchavan@outlook.com>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH] mm/selftests: add a test for mempolicy
Date: Thu, 10 Dec 2026 05:00:41 -0800
Message-ID: <20261210130042.3674640-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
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

Krush Chavan recently reported that the mm selftests barely cover
mm/mempolicy.c. Given that there are many ways that userspace interacts
with mempolicies, let's add a mempolicy selftest to cover the many
user-visible mempolicy changes that can be made.

We can start simple by checking the basic operations, like
get_mempolicy(), set_mempolicy(), and mbind(). Add mempolicy.c to the
selftest files, and check that those three functions behave as expected
for each policy mode, for the task and for the policy of a VMA. It also
checks a few invalid arguments.

Also add a "mempolicy" category to run_vmtests.sh and CONFIG_NUMA to the
config of the mm selftests. Finally, add this as an entry in the NUMA
placement section of MAINTAINERS.

These tests can be run on one node and need no privileges. If the kernel
lacks NUMA support, the tests are skipped.

These tests were written with the help of an LLM. I reviewed and tested
the tests myself.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 MAINTAINERS                                  |   1 +
 tools/testing/selftests/mm/Makefile          |   2 +
 tools/testing/selftests/mm/config            |   1 +
 tools/testing/selftests/mm/ksft_mempolicy.sh |   4 +
 tools/testing/selftests/mm/mempolicy.c       | 336 +++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh    |   4 +
 6 files changed, 348 insertions(+)
 create mode 100755 tools/testing/selftests/mm/ksft_mempolicy.sh
 create mode 100644 tools/testing/selftests/mm/mempolicy.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 87fd8c40cad4f..d4798d6d68953 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17752,6 +17752,7 @@ F:	include/linux/mempolicy.h
 F:	include/uapi/linux/mempolicy.h
 F:	mm/memory-tiers.c
 F:	mm/mempolicy.c
+F:	tools/testing/selftests/mm/mempolicy.c
 
 MEMORY MANAGEMENT - OOM KILLER
 M:	Michal Hocko <mhocko@suse.com>
diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47dec..f0399ddb5acc9 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -76,6 +76,7 @@ ifneq (,$(filter $(ARCH),arm64 riscv riscv64 x86 x86_64 loongarch32 loongarch64)
 TEST_GEN_FILES += memfd_secret
 endif
 TEST_GEN_FILES += memory-failure
+TEST_GEN_FILES += mempolicy
 TEST_GEN_FILES += migration
 TEST_GEN_FILES += mkdirty
 TEST_GEN_FILES += mlock-random-test
@@ -160,6 +161,7 @@ TEST_PROGS += ksft_madv_guard.sh
 TEST_PROGS += ksft_madv_populate.sh
 TEST_PROGS += ksft_memfd_secret.sh
 TEST_PROGS += ksft_memory_failure.sh
+TEST_PROGS += ksft_mempolicy.sh
 TEST_PROGS += ksft_migration.sh
 TEST_PROGS += ksft_mkdirty.sh
 TEST_PROGS += ksft_mlock.sh
diff --git a/tools/testing/selftests/mm/config b/tools/testing/selftests/mm/config
index 06f78bd232e2e..f21bb33518387 100644
--- a/tools/testing/selftests/mm/config
+++ b/tools/testing/selftests/mm/config
@@ -14,3 +14,4 @@ CONFIG_UPROBES=y
 CONFIG_MEMORY_FAILURE=y
 CONFIG_HWPOISON_INJECT=m
 CONFIG_PROC_MEM_ALWAYS_FORCE=y
+CONFIG_NUMA=y
diff --git a/tools/testing/selftests/mm/ksft_mempolicy.sh b/tools/testing/selftests/mm/ksft_mempolicy.sh
new file mode 100755
index 0000000000000..e1c5641aa2793
--- /dev/null
+++ b/tools/testing/selftests/mm/ksft_mempolicy.sh
@@ -0,0 +1,4 @@
+#!/bin/sh -e
+# SPDX-License-Identifier: GPL-2.0
+
+./run_vmtests.sh -t mempolicy
diff --git a/tools/testing/selftests/mm/mempolicy.c b/tools/testing/selftests/mm/mempolicy.c
new file mode 100644
index 0000000000000..0c958a4aa2a8c
--- /dev/null
+++ b/tools/testing/selftests/mm/mempolicy.c
@@ -0,0 +1,336 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Basic testing for NUMA memory policies.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <linux/mempolicy.h>
+
+#include "kselftest_harness.h"
+#include "vm_util.h"
+
+/* The largest MAX_NUMNODES the kernel can have */
+#define MAX_NODES	1024
+#define LONG_BITS	(8 * sizeof(unsigned long))
+#define MASK_LONGS	(MAX_NODES / LONG_BITS)
+/* The kernel reads one bit less than maxnode */
+#define MAXNODE		(MAX_NODES + 1)
+
+/* How many times interleaving goes around the nodes. */
+#define ROUNDS		4
+
+/* The system call wrappers return 0 or -errno. */
+static long sys_set_mempolicy(int mode, const unsigned long *nmask,
+			      unsigned long maxnode)
+{
+	return syscall(__NR_set_mempolicy, mode, nmask, maxnode) ? -errno : 0;
+}
+
+static long sys_mbind(void *start, unsigned long len, int mode,
+		      const unsigned long *nmask, unsigned long maxnode,
+		      unsigned int flags)
+{
+	return syscall(__NR_mbind, start, len, mode, nmask, maxnode, flags) ?
+		-errno : 0;
+}
+
+static long sys_get_mempolicy(int *mode, unsigned long *nmask,
+			      unsigned long maxnode, void *addr,
+			      unsigned long flags)
+{
+	return syscall(__NR_get_mempolicy, mode, nmask, maxnode, addr, flags) ?
+		-errno : 0;
+}
+
+static void set_node(unsigned long *mask, int node)
+{
+	mask[node / LONG_BITS] |= 1UL << (node % LONG_BITS);
+}
+
+static bool test_node(const unsigned long *mask, int node)
+{
+	return mask[node / LONG_BITS] & (1UL << (node % LONG_BITS));
+}
+
+/* The weight of node for weighted interleaving. */
+static int il_weight(int node)
+{
+	char path[PATH_MAX];
+	unsigned long weight;
+
+	snprintf(path, sizeof(path),
+		 "/sys/kernel/mm/mempolicy/weighted_interleave/node%d", node);
+	if (read_num(path, &weight))
+		return 1;
+	return weight;
+}
+
+enum nodes {
+	NO_NODES,	/* an empty nodemask */
+	LAST_NODE,	/* the last node the task may allocate from */
+	ALL_NODES,	/* all the nodes the task may allocate from */
+};
+
+FIXTURE(mempolicy)
+{
+	int nodes[MAX_NODES];		/* the nodes the task may allocate from */
+	int nr_nodes;
+	unsigned long mask[MASK_LONGS];	/* the nodemask of the policy */
+	int expected[MAX_NODES];	/* pages per node, -1 for any number */
+	int nr_pages;
+	size_t page_size;
+};
+
+FIXTURE_VARIANT(mempolicy)
+{
+	int mode;	/* the mode, with any mode flags */
+	enum nodes nodes;
+	int shown;	/* the mode that get_mempolicy() reports */
+};
+
+#define POLICY(_name, _mode, _nodes, _shown)			\
+	FIXTURE_VARIANT_ADD(mempolicy, _name) {			\
+		.mode = _mode,					\
+		.nodes = _nodes,				\
+		.shown = _shown,				\
+	}
+
+POLICY(default,		MPOL_DEFAULT,		NO_NODES,  MPOL_DEFAULT);
+POLICY(local,		MPOL_LOCAL,		NO_NODES,  MPOL_LOCAL);
+POLICY(preferred,	MPOL_PREFERRED,		LAST_NODE, MPOL_PREFERRED);
+POLICY(preferred_local,	MPOL_PREFERRED,		NO_NODES,  MPOL_LOCAL);
+POLICY(preferred_many,	MPOL_PREFERRED_MANY,	LAST_NODE, MPOL_PREFERRED_MANY);
+POLICY(bind,		MPOL_BIND,		LAST_NODE, MPOL_BIND);
+POLICY(bind_static,	MPOL_BIND | MPOL_F_STATIC_NODES, LAST_NODE,
+			MPOL_BIND | MPOL_F_STATIC_NODES);
+POLICY(bind_relative,	MPOL_BIND | MPOL_F_RELATIVE_NODES, LAST_NODE,
+			MPOL_BIND | MPOL_F_RELATIVE_NODES);
+POLICY(bind_balancing,	MPOL_BIND | MPOL_F_NUMA_BALANCING, LAST_NODE,
+			MPOL_BIND | MPOL_F_NUMA_BALANCING);
+POLICY(interleave,	MPOL_INTERLEAVE,	ALL_NODES, MPOL_INTERLEAVE);
+POLICY(weighted_interleave, MPOL_WEIGHTED_INTERLEAVE, ALL_NODES,
+			MPOL_WEIGHTED_INTERLEAVE);
+
+FIXTURE_SETUP(mempolicy)
+{
+	unsigned long allowed[MASK_LONGS] = {};
+	int mode, last, i, n;
+	long ret;
+
+	ret = sys_get_mempolicy(&mode, allowed, MAXNODE, NULL,
+				MPOL_F_MEMS_ALLOWED);
+	if (ret == -ENOSYS)
+		SKIP(return, "NUMA memory policies are not supported");
+	ASSERT_EQ(ret, 0);
+	for (n = 0; n < MAX_NODES; n++)
+		if (test_node(allowed, n))
+			self->nodes[self->nr_nodes++] = n;
+	ASSERT_GT(self->nr_nodes, 0);
+	last = self->nr_nodes - 1;
+
+	/* A relative nodemask numbers the nodes the task may allocate from. */
+	if (variant->nodes == LAST_NODE)
+		set_node(self->mask, variant->mode & MPOL_F_RELATIVE_NODES ?
+			 last : self->nodes[last]);
+	else if (variant->nodes == ALL_NODES)
+		for (i = 0; i < self->nr_nodes; i++)
+			set_node(self->mask, self->nodes[i]);
+
+	self->nr_pages = ROUNDS * self->nr_nodes;
+	for (i = 0; i < self->nr_nodes; i++) {
+		if (variant->nodes == NO_NODES)
+			self->expected[i] = -1;
+		else if (variant->nodes == LAST_NODE)
+			self->expected[i] = i == last ? self->nr_pages : 0;
+		else if (variant->mode == MPOL_WEIGHTED_INTERLEAVE)
+			self->expected[i] = ROUNDS * il_weight(self->nodes[i]);
+		else
+			self->expected[i] = ROUNDS;
+	}
+	if (variant->nodes == ALL_NODES)
+		for (self->nr_pages = 0, i = 0; i < self->nr_nodes; i++)
+			self->nr_pages += self->expected[i];
+
+	self->page_size = getpagesize();
+}
+
+FIXTURE_TEARDOWN(mempolicy)
+{
+}
+
+/*
+ * Check that get_mempolicy() reports mode and mask for the policy of addr,
+ * or for the policy of the task if addr is NULL.
+ */
+static bool policy_ok(void *addr, int mode, const unsigned long *mask)
+{
+	unsigned long got[MASK_LONGS];
+	int got_mode;
+	long ret;
+
+	ret = sys_get_mempolicy(&got_mode, got, MAXNODE, addr,
+				addr ? MPOL_F_ADDR : 0);
+	if (ret) {
+		ksft_print_msg("get_mempolicy() failed: %s\n", strerror(-ret));
+		return false;
+	}
+	if (got_mode != mode) {
+		ksft_print_msg("Mode is %#x instead of %#x\n", got_mode, mode);
+		return false;
+	}
+	if (memcmp(got, mask, sizeof(got))) {
+		ksft_print_msg("Nodemask is %#lx... instead of %#lx...\n",
+			       got[0], mask[0]);
+		return false;
+	}
+	return true;
+}
+
+/*
+ * Fault in the pages at mem, and check that they are on the nodes that the
+ * policy picks.
+ */
+static bool pages_ok(FIXTURE_DATA(mempolicy) *self, char *mem)
+{
+	int count[MAX_NODES] = {};
+	bool ok = true;
+	int node, i, p;
+	long ret;
+
+	memset(mem, 1, self->nr_pages * self->page_size);
+	for (p = 0; p < self->nr_pages; p++) {
+		ret = sys_get_mempolicy(&node, NULL, 0, mem + p * self->page_size,
+					MPOL_F_NODE | MPOL_F_ADDR);
+		if (ret) {
+			ksft_print_msg("get_mempolicy() failed: %s\n",
+				       strerror(-ret));
+			return false;
+		}
+		for (i = 0; i < self->nr_nodes && self->nodes[i] != node; i++)
+			;
+		if (i == self->nr_nodes) {
+			ksft_print_msg("Page %d is on node %d\n", p, node);
+			return false;
+		}
+		count[i]++;
+	}
+	for (i = 0; i < self->nr_nodes; i++) {
+		if (self->expected[i] < 0 || count[i] == self->expected[i])
+			continue;
+		ksft_print_msg("Node %d has %d pages instead of %d\n",
+			       self->nodes[i], count[i], self->expected[i]);
+		ok = false;
+	}
+	return ok;
+}
+
+static char *map_pages(FIXTURE_DATA(mempolicy) *self)
+{
+	size_t len = self->nr_pages * self->page_size;
+	char *mem;
+
+	mem = mmap(NULL, len, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	/* Interleaving goes by folio, so keep to small ones. */
+	if (mem != MAP_FAILED)
+		madvise(mem, len, MADV_NOHUGEPAGE);
+	return mem;
+}
+
+TEST_F(mempolicy, task_policy)
+{
+	char *mem;
+
+	ASSERT_EQ(sys_set_mempolicy(variant->mode, self->mask, MAXNODE), 0);
+	EXPECT_TRUE(policy_ok(NULL, variant->shown, self->mask));
+
+	mem = map_pages(self);
+	ASSERT_NE(mem, MAP_FAILED);
+	EXPECT_TRUE(pages_ok(self, mem));
+}
+
+TEST_F(mempolicy, vma_policy)
+{
+	char *mem;
+
+	mem = map_pages(self);
+	ASSERT_NE(mem, MAP_FAILED);
+	ASSERT_EQ(sys_mbind(mem, self->nr_pages * self->page_size,
+			    variant->mode, self->mask, MAXNODE, 0), 0);
+	EXPECT_TRUE(policy_ok(mem, variant->shown, self->mask));
+	EXPECT_TRUE(pages_ok(self, mem));
+}
+
+TEST_F(mempolicy, fork)
+{
+	int status;
+	char *mem;
+	pid_t pid;
+
+	mem = map_pages(self);
+	ASSERT_NE(mem, MAP_FAILED);
+	ASSERT_EQ(sys_set_mempolicy(variant->mode, self->mask, MAXNODE), 0);
+	ASSERT_EQ(sys_mbind(mem, self->nr_pages * self->page_size,
+			    variant->mode, self->mask, MAXNODE, 0), 0);
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (!pid)
+		_exit(!(policy_ok(NULL, variant->shown, self->mask) &&
+			policy_ok(mem, variant->shown, self->mask) &&
+			pages_ok(self, mem)));
+
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status));
+	EXPECT_EQ(WEXITSTATUS(status), 0);
+}
+
+TEST(invalid_arguments)
+{
+	unsigned long mask[MASK_LONGS] = {};
+	size_t page_size = getpagesize();
+	char *mem, *hole;
+	int mode;
+
+	if (sys_set_mempolicy(MPOL_DEFAULT, NULL, 0) == -ENOSYS)
+		SKIP(return, "NUMA memory policies are not supported");
+
+	mem = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(mem, MAP_FAILED);
+	hole = mem + page_size;
+	ASSERT_EQ(munmap(hole, page_size), 0);
+
+	/* Unknown modes, and mode flags that exclude each other. */
+	EXPECT_EQ(sys_set_mempolicy(MPOL_MAX, NULL, 0), -EINVAL);
+	EXPECT_EQ(sys_set_mempolicy(MPOL_BIND | MPOL_F_STATIC_NODES |
+				    MPOL_F_RELATIVE_NODES, NULL, 0), -EINVAL);
+
+	/* MPOL_BIND needs nodes, and MPOL_LOCAL takes none. */
+	EXPECT_EQ(sys_set_mempolicy(MPOL_BIND, mask, MAXNODE), -EINVAL);
+	set_node(mask, 0);
+	EXPECT_EQ(sys_set_mempolicy(MPOL_LOCAL, mask, MAXNODE), -EINVAL);
+
+	/* mbind() needs a page aligned range that is mapped. */
+	EXPECT_EQ(sys_mbind(mem + 1, page_size, MPOL_LOCAL, NULL, 0, 0),
+		  -EINVAL);
+	EXPECT_EQ(sys_mbind(hole, page_size, MPOL_LOCAL, NULL, 0, 0), -EFAULT);
+
+	/* An address needs MPOL_F_ADDR, and must be mapped. */
+	EXPECT_EQ(sys_get_mempolicy(&mode, NULL, 0, mem, 0), -EINVAL);
+	EXPECT_EQ(sys_get_mempolicy(&mode, NULL, 0, hole, MPOL_F_ADDR),
+		  -EFAULT);
+
+	munmap(mem, page_size);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b3266..d10fab766b916 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -79,6 +79,8 @@ separated by spaces:
 	test transparent huge pages
 - hugetlb
 	test hugetlbfs huge pages
+- mempolicy
+	test NUMA memory policies
 - migration
 	invoke move_pages(2) to exercise the migration entry code
 	paths in the kernel
@@ -452,6 +454,8 @@ CATEGORY="thp" run_test ./transhuge-stress -d 20
 
 CATEGORY="thp" run_test ./folio_split_race_test
 
+CATEGORY="mempolicy" run_test ./mempolicy
+
 CATEGORY="migration" run_test ./migration
 
 CATEGORY="mkdirty" run_test ./mkdirty
-- 
2.53.1-Meta

