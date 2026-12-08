Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713768;
	b=Qz9jHBP0J3pNPBK8BUintn8dm2OnrqYLa7oOPH/NdoZ0Nft4Kd3YroTCUxuwp/VTeUu1
	 D6Qp5GuKOdK3qwqPywsTZIfX0DiWsGT/o5wec40pmmeIkoIxqNwTLnPjR/3nccD2qeahi
	 l8mFG5Fh9SzvmCXfbafPV3m+elDahCRAaTxTRokKqS3dNi++6Hf5ReVFWzHVBCBnQyhta
	 o+FGkq3IrRVP49WYimwvXzr8bWuNWhMXD80mZeObycDSXC1IH1FOP63rVorWt9qvG1grR
	 qxbC2CZYwszk3mGDY86vGpivN4s95KpSHzZV6Rwt2M/emq9v3hL1QQlZX1ZiLfFZ1eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713768;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=815vEH8RKrWzNcbxXFYLMlAShUNvOLi43vUsbJSLPXI=;
	b=OJaBr5YAAj9AipoSC8EN+hZB5mAQ9KAMREs3reZOyP75abEB1Zy5whT1qzQWQp7nuAqy
	 EmKjxqBvlKzfezXRZvq1Z87sPq5EE/6V+l7nEDQdZYt5CwCQoK4tm9iQQjQHtOzJp1bgH
	 2QxoiAJbAn6sXZdNp62Jdpuh4keGsj/ry7Ub4vz10I2Gu5WEuOF+Qw3bTluiQA4HCd1ip
	 FGrfvs0X5+LkQ0OSW9hkvNQcWSPFe/IQfwOe98/XgssFDuJan4CijmlfIuA7q1LAqlpuf
	 2N7weywI6/7JHGEZKRIt88GXLKawxCryhFLQtGt2G7oY6281q2hBoX8z+TYiWenthjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ubuntu.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF43606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 07:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF43606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so5225088eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 23:09:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713767; x=1797318567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=815vEH8RKrWzNcbxXFYLMlAShUNvOLi43vUsbJSLPXI=;
        b=2WVU6CQNTWfk3KPHsjIRPQI/Fawqf9DAmDjHDlQd1cxoQX9j075Q2gUA7vnCFLL9Qd
         +Y33smpg68QK5q9IEXjqHpR0fXM4MpJaiWpaDsxZuCzIsL7IHTVaWNerz7NE/K4Tsq4G
         UvO9qokQuWYVYpnqXnzS4RjaKgQZNeiY93g+PEcx1RASMBmtDsHofppjE6eOgTeYqnYQ
         epeYpwLYfubVDRTI6jdK8SRYHGqox3Ry+QocRLHyD/Do05FVHfuQQZS1Zq2P/sQZskxc
         PH2vCJ1vTp7Jlc6YGpbZDA8HYrH24LNNzp9EcceOwf4K95FGA4b2XsN9oRDVFUq0SqCw
         2L5w==
X-Forwarded-Encrypted: i=1; AL+hErF35hAonRnIOUWiAWYJTrgkLZhbIqfLYa36EYWCOMDL/hSGDmrh59AQW86SBGWLuAIPe1P8zgTbQ3/P3PYtJmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZZFcu/pbiTN3ICxDeJ6xdvIIylsMxGVtbzHa1FBBHzPA1QtVh
	gnUNiUYEfrjwZ9wdpXrNnpaA5SmBZsGcjrlZt7AFQxzyPdYbd86sr6i3
X-Gm-Gg: AZFdTZdZnJKCCL4ljOizePlD/5jkRKCJpGQYFMI4Golb7UnbEhp/BCGKs7ZlCf8hN39
	dAtCiuc7rvTwsJ4d7J9U361Hw7qHhUYJa6Yy9SyVzEFmQnPXSR/uXrepc8BFHzV48jdFwPQXz9H
	ro2xkrnFqIIO7sGLBhHkh8ToOjtfzx/sh1NZnznA+qrZFV3rFGFc7uuINjWwLjKRXEBC01cgYAm
	ttCaB+Zif5OLtu/F7Ef7uERpHS/F8GFBorq8Kybwov6bk9TSSN4bPtH99W1HvZwQf6kQI0lnPJI
	SbgEzlZsLbEtgCJ64VmE7VyQPRErheJoahtchvKOtFOcU6+mgE41t3BCrqPUvD9mEvjN2ZYpQNh
	nduMR684wm6wimJTRI53QWS9+hEjYiSF7NKRqwWAv8z5lgkw5wkq6ljcXwcIpurxgv33Jzcc6Fv
	mKReyiv5P4BDFcwhdtjJXp44Q2bJtAHlRyQAAo//6DQJlgP/f3p/zgCyOhoY9Drb3j+vWZh+xtS
	Y/e6/woiPs3kLVZ8wNPJGhcPg8A9zz7EXs1N664cog2lF9f2/cZzRjkGknf74zu4VD8dDI4AF+g
	VZR2Z6y1jjBe5nrdvwiAP7wWXyncg0p2K4U=
X-Received: by 2002:a05:693c:885a:b0:385:b8f4:756a with SMTP id 5a478bee46e88-387520dbf61mr12885236eec.12.1796713766932;
        Mon, 07 Dec 2026 23:09:26 -0800 (PST)
Received: from x1c ([103.158.43.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49652858eec.27.2026.12.07.23.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:09:26 -0800 (PST)
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
To: bpf@vger.kernel.org
Cc: varunrmallya@gmail.com,
	kc@kcsrk.info,
	ngs@cse.iitm.ac.in,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	yonghong.song@linux.dev,
	memxor@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test raw_tp test_run ctx backing for tail calls
Date: Tue,  8 Dec 2026 12:39:05 +0530
Message-ID: <20261208070905.128385-3-r41k0u@ubuntu.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208070905.128385-1-r41k0u@ubuntu.com>
References: <axPUDKyHAFXUXdp_@x1c>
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
returns 42 only if everything past the bytes supplied by test_run
reads as zero.  The 8-byte run checks the zero-fill without KASAN;
on unpatched kernels the target reads past the copy, which may or
may not read as non-zero.  The zero-length run covers the minimum
backing for an empty ctx; on unpatched kernels it faults on a NULL
ctx, so it runs last.

Signed-off-by: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
---
 .../selftests/bpf/prog_tests/tailcalls.c      | 46 +++++++++++++++++++
 .../selftests/bpf/progs/tailcall_raw_tp_ctx.c | 37 +++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c

diff --git a/tools/testing/selftests/bpf/prog_tests/tailcalls.c b/tools/testing/selftests/bpf/prog_tests/tailcalls.c
index 88d223110ec..e4a3d878976 100644
--- a/tools/testing/selftests/bpf/prog_tests/tailcalls.c
+++ b/tools/testing/selftests/bpf/prog_tests/tailcalls.c
@@ -17,6 +17,50 @@
 #include "tailcall_callback.skel.h"
 #include "tailcall_bpf2bpf2.skel.h"
 #include "tailcall_bpf2bpf_fexit.skel.h"
+#include "tailcall_raw_tp_ctx.skel.h"
+
+/*
+ * test_tailcall_raw_tp_ctx checks that a raw_tp program run through
+ * BPF_PROG_TEST_RUN gets a fully backed ctx when it can be reached by
+ * a tail call.  The caller supplies 8 bytes of ctx and tail-calls a
+ * target that reads 96 bytes; without the backing the target reads
+ * past the copy, which an unpatched kernel may or may not report as
+ * non-zero.  The zero-length run covers the minimum backing for an
+ * empty ctx; it faults on a NULL ctx on unpatched kernels, so it runs
+ * last.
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
+	ASSERT_OK(err, "test_run 8-byte ctx");
+	ASSERT_EQ(topts.retval, 42, "ctx backed with zeros");
+
+	LIBBPF_OPTS(bpf_test_run_opts, topts_empty);
+	err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.caller), &topts_empty);
+	ASSERT_OK(err, "test_run empty ctx");
+	ASSERT_EQ(topts_empty.retval, 42, "empty ctx backed with zeros");
+out:
+	tailcall_raw_tp_ctx__destroy(skel);
+}
 
 /* test_tailcall_1 checks basic functionality by patching multiple locations
  * in a single program for a single tail call slot with nop->jmp, jmp->nop
@@ -2138,4 +2182,6 @@ void test_tailcalls(void)
 		test_tailcall_bpf2bpf_fexit_links();
 	if (test__start_subtest("tailcall_large_stack"))
 		test_tailcall_large_stack();
+	if (test__start_subtest("tailcall_raw_tp_ctx"))
+		test_tailcall_raw_tp_ctx();
 }
diff --git a/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c b/tools/testing/selftests/bpf/progs/tailcall_raw_tp_ctx.c
new file mode 100644
index 00000000000..d21b91d231a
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
+	/*
+	 * The test runs the caller with an 8-byte or empty ctx.  Everything
+	 * past the supplied bytes must read as zero: without the test_run
+	 * ctx backing, these reads go out of bounds.  The verifier only
+	 * accepts constant-offset ctx loads, so the loop must unroll.
+	 */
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

