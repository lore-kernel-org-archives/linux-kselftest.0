Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891883;
	b=yTeDF7ctL4jM5VE4ln0DXV8MQ164IBy3c8PnBwqaI1Y+05ghh1boh8V9oemdv0u/1HLS
	 JenK6CaBa4mheHdoe6aHcFFOrgJLkW1DnfbCUvRYYCYEuhPmB5XWj3lkL2OfdJXQFRfh1
	 oyPhylxBR7VPB6DKtQk/uLsGQDfnMxHkEuUPxS0N6LE4EVThfg9iWGJpdqiVJ+x7Wd3Jr
	 mFYqWCzBBOF1l/ILFp52t5x6oBBZWWI4TW0Q6/hrSRar7ygtNuvYnX0bNMmbLCJiGd4ao
	 enlcZBsmeqUx4eSjiz7riSZWM+LXkArsQGiSU3j62C/E3MNwCS+5C55ZnCcc37jDEsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=buFrn/RF0KLI9z7WGEHO44WCc5pA+QCHEatm43eKn/w=;
	b=wLeWbQSVVLOg3phbyXiKsxBeZ1KrkbnQSkAzb8BVsFL82J4Z8hPilCSMt4aRciD0yqow
	 HQqprxl/k0bX5BcegPwfE7FfN3758evQcbbi0WvMNuNDJMh/QjZYR/ODtXJUWp4gA2RmI
	 LnqTAJXrDkXzKbY5UXGF9os8B4j5+M901FHs86YFCTtI2wPB12ZRI428h6IvtpfivtK1G
	 4BYfCh3YEhmQOCq+COpN/f7pNXjJJ9iVbCZ+NUfzz+P/G3OOFIGYCqrqGvSb6rxME1xuL
	 2bIgbsQ9H3cHEaEjvmXNYQCPduT3QZHPcv2FuZ1zjwNkPnFjXMITq8X5PWL5KZn29Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N0/uTnR0";
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33C6606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0/uTnR0
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so207159a12.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891882; x=1797496682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buFrn/RF0KLI9z7WGEHO44WCc5pA+QCHEatm43eKn/w=;
        b=N0/uTnR0Pc9geqFaCDpXxedHr1kchAUdiUIYQtpMa56JuD3QGPw9Q/X3c0fXAwDHmJ
         az/KbO72zjbMhatbE9n8u8d+J0jGoEBABV5GoWQ8xqz0tl7nMIg2NfXwC/Vw0vMNritj
         YcX+xL8Ut1tNnzcgDV3zcNye8/PHpmg12Vx6IvNZJX1D6e5ESnTTPPJ1b+Cij74Sz40r
         oKT1q2EjTBOQikl5krVncHAQxdt2oSSzXDBX0fENki9pzTcReVsylGV27a9clhIBZSK6
         0lwW9wOAXUned+XcVSpaCSglKab7ui9ajNnVlb/ka9KhIeo5gnlhSXWAwrE8osgS4T6i
         O86g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891882; x=1797496682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=buFrn/RF0KLI9z7WGEHO44WCc5pA+QCHEatm43eKn/w=;
        b=K+s43QCP8G7sF/aMj6w08HsxpXzystnlPOH79tTxvmoUsF5/njeywxjue5VEPo7B+n
         bXBrfce8y1wVyPp+Om2Vm4FNfnxGds4JXrJFZWAtlpiUPxXMQ3OhyuXKChP/BOXohxyN
         0Zs/J7OskNhrQ6c9l1bZ7nPaOdL1cJhxl4ummqQBJCXHfey1OSaDSDJ7FxPUe4maOt34
         /wA5dJJCuyJdkdgzgxlGIaOW4LOCNHUKq5kVgszpMyfyJzW/aRbszE/QB7BrQF1guphQ
         Eqw0Wsp1mGmbdFuShRS22XAxhDQdQwJsS+u0JmUCj1ycsbeHhtO4Qhz7SaJq1D5sULyy
         L/iw==
X-Forwarded-Encrypted: i=1; AL+hErHSRzejOy9sxRJXvUiORIRKFC80cWv+OrGWDrlQPKVMk1cd+53/lG4/JJ5HJuScJncy7DpiNSw23fBl6ZnykkA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UX0iaZuaM7YZuZszY2XvgsbyGQ05iVirqgPGDx0BBVtcif95S
	SoJozeRpHoY9pQGkj0i+5aTg5XjWVnGIvMXzpxxsQ7ZqLXO/qmQqfHPL
X-Gm-Gg: AZFdTZdMAnLaEiNH/axbAQNw83jCHQQjHf0n8ZKyXAU8MFeIxJrJqrm6NzsXJv1fIEd
	bvNSrnnxR5g57OOtX64Qygd0K2F9bhdk+KyMvwVzF80EZ7fMjvQ5dsaJh0RwJWLpfZsQfdIIkAt
	zS7dQcyCX1QapMnRVA+hjyxWRLrpO1qwiBfk4uUAMctuR5StAjl2oKlAULS/GkNXqz1h3Hg+KxF
	xoIdt+Vf9TQEuosOLYQzb+wmQH56rFcsIHllbk7pIqt2fjeKyIXg4yhp4OxplDsmRkYqfQcqUOo
	mci7pMoB2Pggff/wc7KJfsgDhGG0PrWXWJbW2OGLIqPVzrFv6M3YhZjv2g0w2FAXzd2aqOIPmmj
	wI+tsCq4LxJ+c8b9Lwa1yYv5xdvbCHWt1dBHyMQEuiXYpf8eyuiZpcUZkbBAa/peGk/Tgs3cFv/
	VvFGTQ3vu9L71Ast8DAe6b5XdxPwelu7ct6ps6xTgD4pUJea2j29+5tVHW10ezvsbu0v89r+FcK
	Nq8LSbLhQZ0MyvIU9uh3Q80R1x/zOfqh1cc6I0qrh5kOVnK1fYGHlBbwhfHcnWpCiTdZo//Ntdm
	hZAiWPWRaaknoRV28ljEe7YmvSYG8eEV4w==
X-Received: by 2002:a05:6a21:9098:b0:3fa:cfec:2270 with SMTP id adf61e73a8af0-41c5ac08cb8mr5244736637.14.1796891882162;
        Thu, 10 Dec 2026 00:38:02 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm3034572a12.20.2026.12.10.00.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:38:01 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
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
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 2/2] selftests/bpf: Cover CO-RE integer type differences
Date: Thu, 10 Dec 2026 16:37:24 +0800
Message-ID: <20261210083724.1489-3-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261210083724.1489-1-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com>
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

Use long long in the type_based___diff fixture where the BPF program
expects long. On 64-bit targets these have the same size and signedness
but different BTF names.

Include comm in the local task_struct to check that plain char array
elements match across BPF and kernel builds. Also check that neither
signed char nor unsigned char array elements match the kernel's plain
char elements. Testing both makes the check independent of the default
signedness of plain char.

Codex assisted with adding the char regression cases and running the
CO-RE selftests.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 .../testing/selftests/bpf/prog_tests/core_reloc.c |  2 ++
 .../selftests/bpf/progs/core_reloc_types.h        |  4 +++-
 .../selftests/bpf/progs/test_core_reloc_kernel.c  | 15 +++++++++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc.c b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
index 98b3c5fb1..70c05059f 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
@@ -559,6 +559,8 @@ static const struct core_reloc_test_case test_cases[] = {
 			.comm = "test_progs",
 			.comm_len = sizeof("test_progs"),
 			.local_task_struct_matches = true,
+			.signed_char_task_struct_matches = false,
+			.unsigned_char_task_struct_matches = false,
 		},
 		.output_len = sizeof(struct core_reloc_kernel_output),
 		.raw_tp_name = "sys_enter",
diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools/testing/selftests/bpf/progs/core_reloc_types.h
index 6d758e74b..38d9a3c0a 100644
--- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
+++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
@@ -14,6 +14,8 @@ struct core_reloc_kernel_output {
 	char comm[sizeof("test_progs")];
 	int comm_len;
 	bool local_task_struct_matches;
+	bool signed_char_task_struct_matches;
+	bool unsigned_char_task_struct_matches;
 };
 
 /*
@@ -990,7 +992,7 @@ struct a_complex_struct___diff {
 		struct a_struct___forward *a;
 		void *b;
 	} x;
-	volatile long y;
+	volatile long long y;
 };
 
 union a_union___diff {
diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
index ee4a601dc..38f145c2c 100644
--- a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
+++ b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
@@ -22,6 +22,8 @@ struct core_reloc_kernel_output {
 	char comm[sizeof("test_progs")];
 	int comm_len;
 	bool local_task_struct_matches;
+	bool signed_char_task_struct_matches;
+	bool unsigned_char_task_struct_matches;
 };
 
 struct task_struct {
@@ -37,9 +39,18 @@ struct mm_struct___wrong {
 
 struct task_struct___local {
     int pid;
+    char comm[16];
     struct mm_struct___wrong *mm;
 };
 
+struct task_struct___signed_char {
+	signed char comm[16];
+};
+
+struct task_struct___unsigned_char {
+	unsigned char comm[16];
+};
+
 #define CORE_READ(dst, src) bpf_core_read(dst, sizeof(*(dst)), src)
 
 SEC("raw_tracepoint/sys_enter")
@@ -109,6 +120,10 @@ int test_core_kernel(void *ctx)
 		comm);
 
 	out->local_task_struct_matches = bpf_core_type_matches(struct task_struct___local);
+	out->signed_char_task_struct_matches =
+		bpf_core_type_matches(struct task_struct___signed_char);
+	out->unsigned_char_task_struct_matches =
+		bpf_core_type_matches(struct task_struct___unsigned_char);
 #else
 	data.skip = true;
 #endif
