Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854931;
	b=5aWHAFKg2bmCdGTxepLxjc3jkraqEMJK2RDJ5OPllUxaKBybAUNfdFdRGVIl2lfmJtDh
	 kKDKwrF+qMMa1dW3xn1IRHjrdNxlWqJJ/vH/O5Kno50K9sBFwQ/oejHV1CVQc5rCBM6YF
	 F/Xb+spMPLVQtKnIbYbI/MMf/1AbJebWIdHrX6eX/ap2I1lBLRyXlBjWsuP4DFv7oyiS+
	 f2Fb1UompRjwxj8odOQSn9QFvaV8baopIERFrzE/ytuws/XeTMOW4m4BILcBZqG+SXteO
	 pbnsOAfRWRqKPOu7gNN2SkQ6oHUtHReUSAez+0P8j/P1Jl71h9bN8oO7PlFsaFwmTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gk6V2mLZcaIt+3j5qRFhB6TachnD8guD8w92sGpyMMY=;
	b=fYoyFc51SXCESYlBm+YdPvSXNYH64AW3fNDkvyRW6FOdj6Ldf2vAvfCwmytX1cKFkPB+
	 QyThiW7P2eilTndI6MgEcx3AY8cSzqG5QMmxGhAFARWJ6JmlOzIirdJogggaA9gGk7H2k
	 7wJugg20rG9RODcrSBeRxv1dxb9eg19We5urU3A4BngSFE8UUnOk0b9/QwtZ1ljWMHPLC
	 iBrtZEh1UInTzyClzaeLZEROZ6u0DEFHKmQ+0yh8KebTb1zCAPZR9XL3hT25uzXgaIj2z
	 WnCt9AoH9ugCN4/bfKa5EUoObVGZFXhcJJVc+9IHmfzKdrc+Fej/MObD9K7HETRNqyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QV1ulhW1;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D9E606A683
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 01:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D9E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QV1ulhW1
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f547eb30e1so34164275ad.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 17:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798854930; x=1799459730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gk6V2mLZcaIt+3j5qRFhB6TachnD8guD8w92sGpyMMY=;
        b=QV1ulhW1cH/iZP4tuypNgrUTgJY0OFB+z5ZgKU627ItuVQutlL1g3yCiQjOMwhrXt9
         IKgABEmOONsczuB4gtGXzcEvzveQPPV42Zj3/K649QfXwkZxlawPxwjjJegrb6l5HIQi
         BLUGYiMykgs6ZT5Gi4y/o5D6+m9yWIG8HapWxOdxZMUWeqlc1Cn372sl+0nWWypUeQxV
         X+WN+yqFMHjdUyqqYJFVX9eCczPp7WbER+ReG/m0yBcmatmV2hC6MPpT/z45o2ccSe/N
         COEDOGzsiNvRZg6tq4hr2th9Agco8HdVmeom9zxgAmohOdMbcOdhBHbW7Iow86nJmgBJ
         fW6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798854930; x=1799459730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gk6V2mLZcaIt+3j5qRFhB6TachnD8guD8w92sGpyMMY=;
        b=s5mdkuG37m4VmrFYPIk96/6wxoVpGunkDxPaCwXhp6mHJbrG+2obbAnPNuQYOFAQm3
         qD79qkoVhynRcRN338OuArRTdGGaBWX4ad2SOGYZW4hkj3/ifH3UsjHBk1l4qkFpj5DK
         rPaaBRIZis2H4vbbtGrldl/abItsqyWX0N8B8SZXAHvn/jp2XkIEu9bnRxrCIqQRPuJy
         18PZ3l3cW3cqvFtIXXk1sIEkw9ljgHvzshJ6osK3Ffb0PpIHRVXE6AVDXpRB4C/YICaf
         PHxG6hmljsL7cUPMkPzHHIe5Djklm9OWTnwVxdeaq5JQb0uPqtFFWjqn6u/jb0ui6q9x
         /frw==
X-Forwarded-Encrypted: i=1; AL+hErFWID1OQb0Mf3FNMnQvtoCMar6cfsbhUf8Ht9IH8EaXTfjcQALDpFHpmtdFD/l6CEI6P8Zm8XdrzD6//uPfTpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGotoPLw7idfwzBWIs+p04AroxKCZFFpLcwxdyvUYuv6KixL3kL
	3LJsuV+fW+F2vNN368i7Tj/56NqVQAPv48j/NbHodE/MeCIOqBkLietu
X-Gm-Gg: AZFdTZcBQwNokRf5uK/ASsqH+FPGUo+T2s8p34GliawLdSyqT5gpCycMDx1XWndtKke
	T+E6otvd2fogrNYRYJGLA/qDoHPQeQZCVONz7xNHc9ytCxzwbhgWVbs00d5Cl6g741LlCuWh28x
	gYXWoJbFbKE3bHtW2jhyNJaacIvYqjtjh4t0xZQ0joX92ivqpjL/4OhmmI4cf2RbADSB+zFzGXa
	U8DxqpxAe3I6MGKl6cSTRVUu3kYBWpsGPw72ttQQL6Z8vJ6SG5yu5D1rPnINSI7/NQqO2TICc/O
	NwBrCv6hQENARM49bhgl8ggmSu30VDrFNzPcWoXZavj+Gwa6TRYqGjOSY6GEuBp8FNqPD3m9sOC
	hdTFLxlL38OLIwLv1Dtu359fhOVRiCtuXtF0TNfOsIxYQQqugUd5m2bWV9HSz7dpPaZB2FjHkC1
	rSKVC0vED1IaCe/cI2yZjZfMdoNEsyPqfO5GmHKqpuUgGnDRp7DaJOG+hx7kj3/w4zvxf535zvU
	xjVRiaeQ5D6NqWt6P3GSvmph122NcmKEW/Bf5Sev6Jdm6oKHts0l6vBEEgfkIvsYxc36J4rk5vT
	i0nPXPGH7SbbKpI2pmNj97f04UdYJfm91ElSAYhfL+nb8cnypkjUwF8IapQ=
X-Received: by 2002:a17:903:986:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f772325d6fmr274605755ad.35.1798854930448;
        Fri, 01 Jan 2027 17:55:30 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm256215765ad.29.2027.01.01.17.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:55:28 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: skyman-wftw@hotmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 3/3] selftests/bpf: Test retries that remove a raised bound
Date: Sat,  2 Jan 2027 09:55:01 +0800
Message-ID: <20270102015502.4111122-4-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102015502.4111122-1-ewilde1311@gmail.com>
References: <20270102015502.4111122-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

Test a loop in which two offsets change together, so that a join raises
the size of the context. The first pass without errors has a trip count
for the loop, and the loop must not get may_goto in a later pass. The
same loop without a bound must still get may_goto.

Also test the size of the context of a large syscall program. Both paths
require 64 bytes, (off, len) is (0, 64) or (56, 8). Without the previous
patch a test run with 64 bytes fails with -EINVAL. Check that 64 bytes
are enough and that 56 bytes are rejected.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 .../selftests/bpf/prog_tests/syscall.c        | 23 ++++++
 tools/testing/selftests/bpf/progs/syscall.c   | 26 +++++++
 .../selftests/bpf/progs/verifier_passes.c     | 75 +++++++++++++++++++
 3 files changed, 124 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/syscall.c b/tools/testing/selftests/bpf/prog_tests/syscall.c
index 0be8301c0ffd..ff1dabc50d74 100644
--- a/tools/testing/selftests/bpf/prog_tests/syscall.c
+++ b/tools/testing/selftests/bpf/prog_tests/syscall.c
@@ -72,10 +72,33 @@ static void test_syscall_update_outer_map(void)
 	syscall__destroy(skel);
 }
 
+static void test_syscall_ctx_size_large_prog(void)
+{
+	char ctx[64] = {};
+	LIBBPF_OPTS(bpf_test_run_opts, opts,
+		.ctx_in = ctx,
+		.ctx_size_in = sizeof(ctx),
+	);
+	struct syscall *skel;
+	int prog_fd;
+
+	skel = syscall__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "skel_load"))
+		return;
+
+	prog_fd = bpf_program__fd(skel->progs.ctx_size_large_prog);
+	ASSERT_OK(bpf_prog_test_run_opts(prog_fd, &opts), "64 bytes");
+	opts.ctx_size_in = sizeof(ctx) - 8;
+	ASSERT_EQ(bpf_prog_test_run_opts(prog_fd, &opts), -EINVAL, "56 bytes");
+	syscall__destroy(skel);
+}
+
 void test_syscall(void)
 {
 	if (test__start_subtest("load_prog"))
 		test_syscall_load_prog();
 	if (test__start_subtest("update_outer_map"))
 		test_syscall_update_outer_map();
+	if (test__start_subtest("ctx_size_large_prog"))
+		test_syscall_ctx_size_large_prog();
 }
diff --git a/tools/testing/selftests/bpf/progs/syscall.c b/tools/testing/selftests/bpf/progs/syscall.c
index b698cc62a371..cfca3332182c 100644
--- a/tools/testing/selftests/bpf/progs/syscall.c
+++ b/tools/testing/selftests/bpf/progs/syscall.c
@@ -206,3 +206,29 @@ int update_outer_map(void *ctx)
 		bpf_sys_close(outer_fd);
 	return ret;
 }
+
+/*
+ * Both paths require 64 bytes of context: (off, len) is (0, 64) or (56, 8). Joining the two
+ * ranges raises the bound to 120 bytes. The padding makes one pass cost more than BPF_MIN_BUDGET.
+ */
+SEC("syscall")
+__naked int ctx_size_large_prog(void)
+{
+	asm volatile (
+	"r6 = r1;"
+	".rept 20000;"
+	"r0 = 0;"
+	".endr;"
+	"call %[bpf_get_prandom_u32];"
+	"r1 = 0;"
+	"r2 = 64;"
+	"if r0 s> 0 goto 1f;"
+	"r1 = 56;"
+	"r2 = 8;"
+"1:	r1 += r6;"
+	"r3 = 0;"
+	"call %[bpf_probe_read_kernel];"
+	"r0 = 0;"
+	"exit;"
+	:: __imm(bpf_get_prandom_u32), __imm(bpf_probe_read_kernel) : __clobber_all);
+}
diff --git a/tools/testing/selftests/bpf/progs/verifier_passes.c b/tools/testing/selftests/bpf/progs/verifier_passes.c
index bd3c40e8657c..b89b79a4e77e 100644
--- a/tools/testing/selftests/bpf/progs/verifier_passes.c
+++ b/tools/testing/selftests/bpf/progs/verifier_passes.c
@@ -3293,6 +3293,81 @@ __naked void join_raises_ctx_size(void)
 	:: __imm(bpf_get_prandom_u32), __imm(bpf_probe_read_kernel) : __clobber_all);
 }
 
+/*
+ * r8 + r9 is at most 100, a join raises it to 200. The pass that keeps them apart prunes a trip,
+ * and has no trip count. But the pass before has one.
+ */
+SEC("syscall")
+__description("pessimized: a loop that is proven to end gets no may_goto later")
+__success __log_level(2)
+__msg("has trip count") __msg("pass 1") __not_msg("has no trip count")
+__naked void retry_keeps_trip_count(void)
+{
+	asm volatile (
+	"r6 = r1;"
+	"call %[bpf_get_prandom_u32];"
+	"r7 = r0;"
+	"r7 &= 255;"
+	"r8 = 0;"
+	"r9 = 100;"
+"1:	if r7 == 0 goto 9f;"
+	"r7 -= 1;"
+	"r1 = r6;"
+	"r1 += r8;"
+	"r1 += r9;"
+	"r2 = 1;"
+	"r3 = 0;"
+	"call %[bpf_probe_read_kernel];"
+	"if r8 == 0 goto 2f;"
+	"if r8 == 100 goto 3f;"
+	"r8 = 0;"
+	"r9 = 100;"
+	"goto 1b;"
+"2:	r8 = 100;"
+	"r9 = 0;"
+	"goto 1b;"
+"3:	r8 = 30;"
+	"r9 = 30;"
+	"goto 1b;"
+"9:	r0 = 0;"
+	"exit;"
+	:: __imm(bpf_get_prandom_u32), __imm(bpf_probe_read_kernel) : __clobber_all);
+}
+
+/* The same, but no pass can show that the loop ends */
+SEC("syscall")
+__description("pessimized: a loop that is not proven to end gets may_goto")
+__success __log_level(2) __msg("has no trip count")
+__naked void retry_keeps_may_goto(void)
+{
+	asm volatile (
+	"r6 = r1;"
+	"r8 = 0;"
+	"r9 = 100;"
+"1:	call %[bpf_get_prandom_u32];"
+	"if r0 == 0 goto 9f;"
+	"r1 = r6;"
+	"r1 += r8;"
+	"r1 += r9;"
+	"r2 = 1;"
+	"r3 = 0;"
+	"call %[bpf_probe_read_kernel];"
+	"if r8 == 0 goto 2f;"
+	"if r8 == 100 goto 3f;"
+	"r8 = 0;"
+	"r9 = 100;"
+	"goto 1b;"
+"2:	r8 = 100;"
+	"r9 = 0;"
+	"goto 1b;"
+"3:	r8 = 30;"
+	"r9 = 30;"
+	"goto 1b;"
+"9:	r0 = 0;"
+	"exit;"
+	:: __imm(bpf_get_prandom_u32), __imm(bpf_probe_read_kernel) : __clobber_all);
+}
+
 SEC("raw_tp")
 __description("pessimized: a join does not change a constant offset")
 __success __log_level(2) __not_msg("pass 1")
-- 
2.53.0

