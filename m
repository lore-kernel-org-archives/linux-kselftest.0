Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796461816;
	b=e4E5W8pE9q9LG7MxAL3jbTnhYaSEDT4n7GaS1x/fSDHBtLiJAFDXd8bILOWw7d5KmwNj
	 vnRv7IK7h61IFsDGoKZWXlnOc7ZxkwjjwmW0KpUvwMtYtzvOsmawohZwFCCLnSMKYlutj
	 21vbgjwAQmWmZPqgN+3EuNqOHdtQBw0udLzrqs/IDFAGgiQ0DVFwuAT/lpMBFMrjOAcoF
	 DpCYlhUTrm/RVCLi1dRdvJm2le3TNd4iPIzYtrNhKyNq3xPThjkigmVlZvTA0NIebnvMr
	 xdu7lTpGHC0pAvVqLsAxVpw8AqerQd5sIr53uU2jN/1FHgP2gZOdgeTTIrBjlCdxMWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796461816;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zap3Y/TQx9f/VfuqN7DXqZU5WAnNpDAR+VIE9zcezWw=;
	b=3Ko8xzsTb+zGvKLptPA2mfF8durMrKnV5MVBKbaN6ISSmm7lJBBeVjeKV6+txSG2rxFl
	 n/YuecFs5O6bVgIqjADBrrA6AQT6si11zMqVEU6+MbKIVWGSGYK1VCdF6dcEf1L5YWvMk
	 B/PxeXVo/6Iy5a6n2cuGuEteoR0WROfIwIbid8egEnKSf8zfKPxHDBM6ZwJs6tF6hnYpe
	 NcGRheW02DrZYdjV9Z73tXO3EsjXHWpGVoIpCj/icY2DHasFgH+ibU2oyZt0gH5Mh+igG
	 Zp6YoeRWZRaNYcsPwZ9+1OhZIBuuCacpEVZKYK1MyqExQZbHDkO41xkvCDvvIUSqcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BE7606A322
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 09:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BE7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so4116862eec.1
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 01:10:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796461815; x=1797066615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zap3Y/TQx9f/VfuqN7DXqZU5WAnNpDAR+VIE9zcezWw=;
        b=asOxonijDt0fiZeMX46EW02GLO+YSlxV2ngSt5ILlhwPsIT1NKT97d1tydy4zhWO4W
         c+jmcVwV1BVB2InR7gu8KAIb7FxxIvFWNWSGRTk7/r0L8btQdBki2OZdFxgCuKtMzvIZ
         R/MvenrYk2hP/J3XOh/Xkr+1bYvI+kJIwr4Dco1b6vSwnmRevA8ZhNyMxapQTM6AIrdA
         WE2yZtfJKIrT/Vm/RggEUiVagnb/oQyswYjEJRRdtSxiBGnFGzizYQSzx4g8xpUxHhJU
         S31IY4AMzEW4ub7HoU5w6q0VgC5oGudHslwffGcGdSOEnYsGPWDsB287GPhNSSpMsLbA
         SOVw==
X-Forwarded-Encrypted: i=1; AL+hErFTuPaJaFW1dfeBdBJCQQ2x/zMHK9tzCA7NHQBaK2NgeP+WFjV8xJajIVpYwL2VaU+eNKDCAkAF9u+BAXlUU/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX7uYEUf4MysJwkQGZF+6P1vHgn/f/dxa4Ho4VZWElGdTp9ADJ
	4+NBx1tUUbVIdyRqMxOBo2klzCiAsRDCcbCW1vXl6fKkhzWvOkpL5lb5
X-Gm-Gg: AZFdTZfyL8tQi7yJbAI4fCkEFB4Qbgi3hHXxvn5MD3vDA7xPc7ZN/N1MDHvb0WSFEWy
	McLJK95PVLQaI4GeiKqOzdaBe9gEshdwbfZ8h+Ytds3Q9J+yoe5SBFPk6ulDtJtcbsIQ3IHMkWR
	1cPkwFDrpfnmphDV9YBSY2Hevp4RyVSrvQLYw2NwZPcQ6XXtOU41VQNU9zqVdY//HY6gruEVxmU
	05jaiFXZDIkIsnhlZXojRol5Hcr6OG6vKM1Q0RRtEyhG3duAFmYLN80RyjM5Fhpjim6TMNoZnrp
	172ek+E1NUT41N3qpyuidK6eBI8aYsf5eov6MgxJsv0K4tZsRz9I7681XcZ20/k6ycXeqO2xDaz
	IUh4LpjT5PX/nBqfQrAtc3BuZlZZdGa48W1qc52F/sfIdxdPf5GNcPAFW4XhxbCzZGKT2Euwle4
	a+wQpt2aVyN5I6wLpcszTrmJtamqX2PTw0/tnoY6Tv2JZcJ0NRsstayBTCPJ4hwSsFfBpMnmiMg
	2ftMOhCwps7Jww/lYvOFPzlzq35xfMld0mqYuArFBunTPgQkGUmEQiVI66/IxO7gQBtwkRFQO1a
	0pRHYJRaNnoGty/NKuhk+Mh09KYDrExv6Ejl4ATBRw==
X-Received: by 2002:a05:7301:4005:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-387521b78e4mr6208889eec.22.1796461814630;
        Sat, 05 Dec 2026 01:10:14 -0800 (PST)
Received: from x1c.tail178f29.ts.net ([2406:7400:bb:fb44:feef:834d:2032:98d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm18481629eec.3.2026.12.05.01.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:10:14 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	varunrmallya@gmail.com,
	kc@kcsrk.info,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	ngs@cse.iitm.ac.in,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf 2/2] selftests/bpf: Test raw_tp test_run ctx padding for tail calls
Date: Sat,  5 Dec 2026 14:39:34 +0530
Message-ID: <20261205090934.3813585-2-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205090934.3813585-1-r41k0u@ubuntu.com>
References: <axPUDKyHAFXUXdp_@x1c>
 <20261205090934.3813585-1-r41k0u@ubuntu.com>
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

Add tailcall_raw_tp_ctx: a raw_tp caller that only tail-calls
(max_ctx_offset 0) and a target that reads 96 bytes of ctx and
returns 42 only if everything past the 8 bytes supplied by test_run
reads as zero. Without the ctx padding in bpf_prog_test_run_raw_tp()
the target reads out of bounds and almost surely returns 1 instead.

Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
---
 .../selftests/bpf/prog_tests/tailcalls.c      | 38 +++++++++++++++++++
 .../selftests/bpf/progs/tailcall_raw_tp_ctx.c | 37 ++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c

diff --git a/tools/testing/selftests/bpf/prog_tests/tailcalls.c b/tools/testing/selftests/bpf/prog_tests/tailcalls.c
index 88d223110ec..be3bb858494 100644
--- a/tools/testing/selftests/bpf/prog_tests/tailcalls.c
+++ b/tools/testing/selftests/bpf/prog_tests/tailcalls.c
@@ -17,6 +17,42 @@
 #include "tailcall_callback.skel.h"
 #include "tailcall_bpf2bpf2.skel.h"
 #include "tailcall_bpf2bpf_fexit.skel.h"
+#include "tailcall_raw_tp_ctx.skel.h"
+
+/* test_tailcall_raw_tp_ctx checks that a raw_tp program run through
+ * BPF_PROG_TEST_RUN gets a zero-padded ctx when it can be reached by a
+ * tail call.  The caller supplies 8 bytes of ctx and tail-calls a
+ * target that reads 96 bytes; without the padding the target reads
+ * out of bounds and (almost surely) non-zero memory, failing the
+ * retval check.
+ */
+static void test_tailcall_raw_tp_ctx(void)
+{
+	struct tailcall_raw_tp_ctx *skel;
+	__u64 ctx[12] = {};
+	int err, key = 0, prog_fd;
+
+	skel = tailcall_raw_tp_ctx__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+
+	prog_fd = bpf_program__fd(skel->progs.target);
+	err = bpf_map_update_elem(bpf_map__fd(skel->maps.jmp_table), &key,
+				  &prog_fd, BPF_ANY);
+	if (!ASSERT_OK(err, "jmp_table"))
+		goto out;
+
+	/* raw_tp test_run does not accept repeat */
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.ctx_in = ctx,
+		.ctx_size_in = 8,
+	);
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.caller), &topts);
+	ASSERT_OK(err, "test_run");
+	ASSERT_EQ(topts.retval, 42, "ctx padded with zeros");
+out:
+	tailcall_raw_tp_ctx__destroy(skel);
+}
 
 /* test_tailcall_1 checks basic functionality by patching multiple locations
  * in a single program for a single tail call slot with nop->jmp, jmp->nop
@@ -2138,4 +2174,6 @@ void test_tailcalls(void)
 		test_tailcall_bpf2bpf_fexit_links();
 	if (test__start_subtest("tailcall_large_stack"))
 		test_tailcall_large_stack();
+	if (test__start_subtest("tailcall_raw_tp_ctx"))
+		test_tailcall_raw_tp_ctx();
 }
diff --git a/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
new file mode 100644
index 00000000000..e8380d19892
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+
+struct {
+	__uint(type, BPF_MAP_TYPE_PROG_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u32);
+} jmp_table SEC(".maps");
+
+SEC("raw_tracepoint/sched_switch")
+int caller(void *ctx)
+{
+	bpf_tail_call(ctx, &jmp_table, 0);
+	return 0;
+}
+
+SEC("raw_tracepoint/sched_switch")
+int target(void *ctx)
+{
+	__u64 *a = ctx;
+
+	/* The test runs the caller with an 8-byte ctx.  Everything past
+	 * the first u64 must read as zero: without the test_run ctx
+	 * padding, these reads are out of bounds and leak whatever
+	 * memory follows the small copy.
+	 */
+#pragma clang loop unroll(full)
+	for (int i = 1; i < 12; i++) {
+		if (a[i])
+			return 1;
+	}
+	return 42;
+}
+
+char LICENSE[] SEC("license") = "GPL";
-- 
2.53.0

