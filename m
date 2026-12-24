Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102734;
	b=WB6KrO3VmyqYYBb3vFluN4Tgno8y6RoJK1RjA+Jv9vrDD7OQyikHiCDqgOyZN/wAox4s
	 G+fwPpvelOs6ZZVZ24DRyynE6GSe/oT93cQq/oXnxqqJcmZTHuOQ+D/YNQhvLIRUH1lNR
	 1EE7B7IpBytZFSMj+ZcT11Cps3tv9RHlG+4CTBKSxOhQ2ZwVuwkj14Q6Q4eaNaAtXpPeM
	 NRYVg9BDBlI0uI1jXSS8lpvVwMc7DtR+YonxS0FqdyxLt/vGF+o/2KIfQ5CrCB+ulbUgH
	 TKr5ToZe7JhVvg3JGOXX+0JyAkA83iCqmICYs7yRnNPYgc14un9fMaR0kHhp5bQUBCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=sDe//nsRadxgb9SIOYqcjRlUOr7hR1Bm9h12p/Rx0Ns=;
	b=P9WgNiEITqpQwnBi0ORyg/UCuo8xtWwMpd2dmf7JydFa1yTIpUluvx3ZCwKGEK1QdkHy
	 goQ30+fCm4v3tyeGgq2sX0NQk4mNJYX2NuEWM3x0DnzUztzlliFa87y2bkZSWIriVdQx2
	 pWDf14jZiuB1QYrnatlix1iuDDPnFMs4TPXWARtmb7z683rlxU9D4c+M4Z2BZoYsKDQSr
	 YZl0ylkD+JNuJ7pXOHrSvPcJJHmG6cNlR4FJtkgQN83kA0XZxqynYDXvrKeIt98o91kpK
	 PQqtV/gov34fl8s4SWh3Mmkqh1KzUy5NaukJqTrkzFrwNLSb8WK6VOznP1ES2VLsvJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=LzLJqw5j;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4532D606A68E
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 08:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4532D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=LzLJqw5j
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d03109f4cso170965eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 00:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798102732; x=1798707532; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDe//nsRadxgb9SIOYqcjRlUOr7hR1Bm9h12p/Rx0Ns=;
        b=LzLJqw5jjO/LhEv0mOiopmE72D3NqSzL1RLkzn/iVPTL9VBkLyt+a7OKU5m419FseJ
         vPpTW9lDdEsAUKvnsHXw/4CeH18KB4CtDrZjfTHJG6wGfmKhGx9MZxKJlLCSw6pLYC1C
         1V5G2Ch4kgF6pOu844C0qzGdX1rSSIdFGbItjvCv/I6pK5s5nSD3l1oZlgnDG927Wc4o
         WAHtx3l8MTXPFNekf7fSHdvNhcxuI+jFpKCUikWaXaC3j9VeG+Z3WA/HF0fGfsn/+AD3
         QxjkfINvHIeZnWB9gMMx0PAMdakwU4nUYBDpJUNeVDxhbEZ5hjoTM6LNUe+1W0ClRMMh
         H5iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102732; x=1798707532;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDe//nsRadxgb9SIOYqcjRlUOr7hR1Bm9h12p/Rx0Ns=;
        b=twN8L1B1K+lUJkpGnUV0If3ZSWsclBCkF7uqtuoYmpw5+DZbN6mSHLZTs4q4/C6aY/
         AIQJdrdpKJdx2FOZV+kSGAljvCpD0GPXtsV9XJPWBtq4iZ5SaBQDktqcWezPpW3ITQQj
         pApBByHSA5cjV+oeo8DEWAPd06kcSHytNgcRDbK4/35gfWsgx7EWvDTo91oA0D4yIenX
         vdUTbY8GTW079lRcpnDebUL48eymvDWzjKWVyPAkhQb5P9PJaVOZ4abYzRqPCrb5Y1Os
         y5ewfuNdod/H1y5WAAkL/pfpO8KmF+jYaNr6Wx7s9beVI83woJQ56E6SOkwqccoI0agc
         lWMw==
X-Forwarded-Encrypted: i=1; AL+hErG23tQVkTKsHut3E7UFyEkvaTY9+AJTDNcgYvja2MWI30B5UJSorPBCgaklLwrf0nMPHjIJyQIUmHboj0KEydA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjg/ska1TdjRYbSe5r8Ssr3YDyvywF04qfi8C9KgNd5sMAPfCJ
	iJQl1Kyb5Kuvq0E38R2ijKVdvcCt/+2Mwtf+n1m35DLWv0wwRwxsDo+rOT05IAsg4UI=
X-Gm-Gg: AZFdTZdM9Ltduilne2HHu44z5VVg/UMHo+cvPVhgGLl/RyjvZxikSD9ngCQzO309TEh
	AiwVyfKQVm2Xp/PXA85voHG6w+yVG8NV8mizpGp3MezwDwv1QC4IE3INICTo6NAmBX/vLXnC9gg
	l5S9CGIyYnrHBVwSQt7+antuxSaccT5TOrIx+R15K4UzsDxr1frucW90EqfTYjBoC4CWxi2D/+7
	h1ADogG59xcIlLM5mbU8u6KBc6zA4Ect4BMdbxOMZMkJRXNZkJblv9E7RIQ2gD6lrMgkXXWbrfP
	7WUFX+8nuHh4zFIhhV5849bmiR/no0+bc5BYgk7QcgqrThK22lmr6MZ/Uk7r3zVrwJZj3NergDv
	Z7u+yV44Opgvuzy44pm5z0U42A5/nvLny0Fk39eCaEwwWyDBsCKmOqAVGZAQ+zr13rF9ax8GN4R
	larb8/a9UPR4cBBI1pOAhNP7H3mDGKwqKPxe0hi04m8LBkSU9UV8R1fA5i7zmgQatbklhBGXc3q
	ZB+BbMkJaqqh+jMIfu/WX14U7T+dkNbMbVxpCIu0oxwKH8NTuNDzW/GWvYkGiT74FWNPfu6e9KO
	nsB/BZTYNIsn8gqcDcmtHQI0ucQ6m1q4vquG4fKgxVn6v/CzT7vLF8k6gOfCwNgRrv4=
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr12429696eec.7.1798102732128;
        Thu, 24 Dec 2026 00:58:52 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm49602768eec.18.2026.12.24.00.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:58:51 -0800 (PST)
From: Nylon Chen <nylon.chen@sifive.com>
Date: Thu, 24 Dec 2026 00:58:47 -0800
Subject: [PATCH v3 3/3] selftests/riscv: Add vector misaligned load/store
 tests
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-riscv-vector-misaligned-v3-3-ccfa4e10bff0@sifive.com>
References: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
In-Reply-To: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Nylon Chen <nylon.chen@sifive.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102729; l=40497;
 i=nylon.chen@sifive.com; s=20260310; h=from:subject:message-id;
 bh=yqR1ewYokyyYGX7l4Isu5nOMEoBTnCGZSROpkiCZH3A=;
 b=wOKH8J+BcsOye4xxNN0gKupd5Dh8IE5cMzaMe06jh76FeUxaFl4obO+vnfXH3/AHyEWGZ8ndm
 rrOxjXHfEvpDDjquJpONgYR+6X0GLe+NSzXjGK+uG+cpLMlGTSG8r5L
X-Developer-Key: i=nylon.chen@sifive.com; a=ed25519;
 pk=+xtFLLbXfGd50d5UhR9oBzLTh+JLft7T60t3u7YMZPI=

Add a test for misaligned vector loads and stores, covering:
- Unit-stride and strided load/store, including x0 as stride
- Indexed ordered and unordered load/store, including 8-bit indexes
- Fault-only-first loads, including trimming of vl
- Whole register load/store
- Segment load/store (unit-stride, strided, indexed)
- Masked load/store
- vstart being reset after an access which trapped with a non-zero vstart
- Accesses crossing into a page which is not populated yet

The test is skipped unless hwprobe reports that misaligned vector accesses
work, either natively or through emulation. Only the inline assembly is
built with V, so that it can also be skipped on systems lacking V.

Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
 tools/testing/selftests/riscv/vector/.gitignore    |   1 +
 tools/testing/selftests/riscv/vector/Makefile      |   5 +-
 .../testing/selftests/riscv/vector/v_misaligned.c  | 424 ++++++++++++++++
 .../testing/selftests/riscv/vector/v_misaligned.h  | 550 +++++++++++++++++++++
 4 files changed, 979 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/riscv/vector/.gitignore b/tools/testing/selftests/riscv/vector/.gitignore
index 40a82baf364f..167d30010f49 100644
--- a/tools/testing/selftests/riscv/vector/.gitignore
+++ b/tools/testing/selftests/riscv/vector/.gitignore
@@ -4,3 +4,4 @@ v_initval
 v_exec_initval_nolibc
 vstate_ptrace
 validate_v_ptrace
+v_misaligned
diff --git a/tools/testing/selftests/riscv/vector/Makefile b/tools/testing/selftests/riscv/vector/Makefile
index 0ed09b69dd8a..ed6960e6ce6c 100644
--- a/tools/testing/selftests/riscv/vector/Makefile
+++ b/tools/testing/selftests/riscv/vector/Makefile
@@ -3,7 +3,7 @@
 # Originally tools/testing/arm64/abi/Makefile
 
 TEST_GEN_PROGS := v_initval vstate_prctl vstate_ptrace validate_v_ptrace \
-		  v_uaccess_stress
+		  v_uaccess_stress v_misaligned
 TEST_GEN_PROGS_EXTENDED := vstate_exec_nolibc v_exec_initval_nolibc
 TEST_GEN_LIBS := v_helpers.c sys_hwprobe.c
 
@@ -40,4 +40,7 @@ $(OUTPUT)/validate_v_ptrace: validate_v_ptrace.c $(OUTPUT)/sys_hwprobe.o $(OUTPU
 $(OUTPUT)/v_uaccess_stress: v_uaccess_stress.c
 	$(CC) -static -o $@ $(CFLAGS) $(LDFLAGS) $^
 
+$(OUTPUT)/v_misaligned: v_misaligned.c $(OUTPUT)/sys_hwprobe.o
+	$(CC) -static -o $@ $(CFLAGS) $(LDFLAGS) -march=rv64gc -mabi=lp64d $^
+
 EXTRA_CLEAN += $(TEST_GEN_OBJ)
diff --git a/tools/testing/selftests/riscv/vector/v_misaligned.c b/tools/testing/selftests/riscv/vector/v_misaligned.c
new file mode 100644
index 000000000000..1f42cca6d4a1
--- /dev/null
+++ b/tools/testing/selftests/riscv/vector/v_misaligned.c
@@ -0,0 +1,424 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ * Copyright (c) 2025 SiFive Inc.
+ *
+ * Authors:
+ *   Nylon Chen <nylon.chen@sifive.com>
+ *   Zong Li <zong.li@sifive.com>
+ */
+
+#include <setjmp.h>
+#include <signal.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#include "v_misaligned.h"
+#include "../hwprobe/hwprobe.h"
+
+#ifndef RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED
+#define RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED	1
+#endif
+
+/*
+ * Misaligned vector accesses only work if they are either handled by the
+ * hardware (SLOW/FAST) or emulated by the kernel (EMULATED). Otherwise they
+ * raise SIGBUS, which is the expected behavior and not something to test.
+ */
+static bool vector_misaligned_works(void)
+{
+	struct riscv_hwprobe pair = {
+		.key = RISCV_HWPROBE_KEY_MISALIGNED_VECTOR_PERF,
+	};
+
+	if (riscv_hwprobe(&pair, 1, 0, NULL, 0) || pair.key < 0)
+		return false;
+
+	return pair.value == RISCV_HWPROBE_MISALIGNED_VECTOR_EMULATED ||
+	       pair.value == RISCV_HWPROBE_MISALIGNED_VECTOR_SLOW ||
+	       pair.value == RISCV_HWPROBE_MISALIGNED_VECTOR_FAST;
+}
+
+/* Strided load/store tests (16/32/64-bit) */
+DEFINE_STRIDED_TEST(16, uint16_t, 0x1234, 0x1111, 2)
+DEFINE_STRIDED_TEST(32, uint32_t, 0x12345678, 0x11111111, 4)
+DEFINE_STRIDED_TEST(64, uint64_t, 0x1234567890abcdefULL, 0x1111111111111111ULL, 8)
+
+/* Unit-stride load/store tests (16/32/64-bit) */
+DEFINE_UNIT_STRIDE_TEST(16, uint16_t, 0x1234, 0x1111)
+DEFINE_UNIT_STRIDE_TEST(32, uint32_t, 0x12345678, 0x11111111)
+DEFINE_UNIT_STRIDE_TEST(64, uint64_t, 0x1234567890abcdefULL, 0x1111111111111111ULL)
+
+/* Indexed ordered load/store tests (16/32/64-bit) */
+DEFINE_INDEXED_ORDERED_TEST(16, uint16_t, 0x1234, 0x1111, 2)
+DEFINE_INDEXED_ORDERED_TEST(32, uint32_t, 0x12345678, 0x11111111, 4)
+DEFINE_INDEXED_ORDERED_TEST(64, uint64_t, 0x1234567890abcdefULL, 0x1111111111111111ULL, 8)
+
+/* Indexed unordered load/store tests (16/32/64-bit) */
+DEFINE_INDEXED_UNORDERED_TEST(16, uint16_t, 0x1234, 0x1111, 2)
+DEFINE_INDEXED_UNORDERED_TEST(32, uint32_t, 0x12345678, 0x11111111, 4)
+DEFINE_INDEXED_UNORDERED_TEST(64, uint64_t, 0x1234567890abcdefULL, 0x1111111111111111ULL, 8)
+
+/* Fault-only-first load tests (16/32/64-bit) */
+DEFINE_FAULT_ONLY_FIRST_TEST(16, uint16_t, 0x1234, 0x1111)
+DEFINE_FAULT_ONLY_FIRST_TEST(32, uint32_t, 0x12345678, 0x11111111)
+DEFINE_FAULT_ONLY_FIRST_TEST(64, uint64_t, 0x1234567890abcdefULL, 0x1111111111111111ULL)
+
+/* Whole register load/store tests (16/32/64-bit) */
+DEFINE_WHOLE_REG_TEST(16, uint16_t)
+DEFINE_WHOLE_REG_TEST(32, uint32_t)
+DEFINE_WHOLE_REG_TEST(64, uint64_t)
+
+/* Strided segment load/store tests (eew x nf combinations) */
+DEFINE_STRIDED_SEGMENT_TEST(16, 2)
+DEFINE_STRIDED_SEGMENT_TEST(16, 4)
+DEFINE_STRIDED_SEGMENT_TEST(16, 8)
+DEFINE_STRIDED_SEGMENT_TEST(32, 2)
+DEFINE_STRIDED_SEGMENT_TEST(32, 4)
+DEFINE_STRIDED_SEGMENT_TEST(32, 8)
+DEFINE_STRIDED_SEGMENT_TEST(64, 2)
+DEFINE_STRIDED_SEGMENT_TEST(64, 4)
+DEFINE_STRIDED_SEGMENT_TEST(64, 8)
+
+/* Unit-stride segment load/store tests (eew x nf combinations) */
+DEFINE_UNIT_STRIDE_SEGMENT_TEST(16, 2)
+DEFINE_UNIT_STRIDE_SEGMENT_TEST(16, 4)
+DEFINE_UNIT_STRIDE_SEGMENT_TEST(16, 8)
+DEFINE_UNIT_STRIDE_SEGMENT_TEST(32, 2)
+DEFINE_UNIT_STRIDE_SEGMENT_TEST(32, 4)
+DEFINE_UNIT_STRIDE_SEGMENT_TEST(32, 8)
+DEFINE_UNIT_STRIDE_SEGMENT_TEST(64, 2)
+DEFINE_UNIT_STRIDE_SEGMENT_TEST(64, 4)
+DEFINE_UNIT_STRIDE_SEGMENT_TEST(64, 8)
+
+/* Indexed unordered segment load/store tests (eew x nf combinations) */
+DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(16, 2, uint16_t)
+DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(16, 4, uint16_t)
+DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(16, 8, uint16_t)
+DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(32, 2, uint32_t)
+DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(32, 4, uint32_t)
+DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(32, 8, uint32_t)
+DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(64, 2, uint64_t)
+DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(64, 4, uint64_t)
+DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(64, 8, uint64_t)
+
+/* Indexed ordered segment load/store tests (eew x nf combinations) */
+DEFINE_INDEXED_ORDERED_SEGMENT_TEST(16, 2, uint16_t)
+DEFINE_INDEXED_ORDERED_SEGMENT_TEST(16, 4, uint16_t)
+DEFINE_INDEXED_ORDERED_SEGMENT_TEST(16, 8, uint16_t)
+DEFINE_INDEXED_ORDERED_SEGMENT_TEST(32, 2, uint32_t)
+DEFINE_INDEXED_ORDERED_SEGMENT_TEST(32, 4, uint32_t)
+DEFINE_INDEXED_ORDERED_SEGMENT_TEST(32, 8, uint32_t)
+DEFINE_INDEXED_ORDERED_SEGMENT_TEST(64, 2, uint64_t)
+DEFINE_INDEXED_ORDERED_SEGMENT_TEST(64, 4, uint64_t)
+DEFINE_INDEXED_ORDERED_SEGMENT_TEST(64, 8, uint64_t)
+
+/* Strided accesses with x0 as stride: all elements use the same address */
+#define DEFINE_ZERO_STRIDE_TEST(bits, type)					\
+static void test_zero_stride_##bits(void)					\
+{										\
+	uint8_t src[sizeof(type) + OFFSET], dst[sizeof(type) + OFFSET];		\
+	type elem[4];								\
+	bool ok = true;								\
+										\
+	for (size_t i = 0; i < sizeof(src); i++)				\
+		src[i] = i + 1;							\
+	memset(dst, 0, sizeof(dst));						\
+	asm volatile(V_PUSH "vsetivli zero, 4, e" #bits ", m2, ta, ma\n\t"	\
+		     "vlse" #bits ".v v2, (%0), zero\n\t"			\
+		     "vse" #bits ".v v2, (%1)\n\t"				\
+		     "vsse" #bits ".v v2, (%2), zero\n\t" V_POP			\
+		     :								\
+		     : "r"(src + OFFSET), "r"(elem), "r"(dst + OFFSET)		\
+		     : "memory");						\
+	for (int i = 0; i < 4; i++)						\
+		ok &= !memcmp(&elem[i], src + OFFSET, sizeof(type));		\
+	ok &= !memcmp(dst + OFFSET, src + OFFSET, sizeof(type));		\
+	ksft_test_result(ok, "zero_stride " #bits "\n");			\
+}
+
+DEFINE_ZERO_STRIDE_TEST(16, uint16_t)
+DEFINE_ZERO_STRIDE_TEST(32, uint32_t)
+DEFINE_ZERO_STRIDE_TEST(64, uint64_t)
+
+/* 8-bit indexes with wider data: only the data is misaligned */
+#define DEFINE_INDEX8_TEST(bits, type)						\
+static void test_index8_##bits(void)						\
+{										\
+	static const uint8_t index[4] = { 16, 0, 24, 8 };			\
+	uint8_t src[32 + OFFSET], dst[32 + OFFSET];				\
+	type elem[4];								\
+	bool ok = true;								\
+										\
+	for (size_t i = 0; i < sizeof(src); i++)				\
+		src[i] = i + 1;							\
+	memset(dst, 0, sizeof(dst));						\
+	asm volatile(V_PUSH "vsetivli zero, 4, e8, mf4, ta, ma\n\t"		\
+		     "vle8.v v1, (%3)\n\t"					\
+		     "vsetivli zero, 4, e" #bits ", m2, ta, ma\n\t"		\
+		     "vluxei8.v v2, (%0), v1\n\t"				\
+		     "vse" #bits ".v v2, (%1)\n\t"				\
+		     "vsuxei8.v v2, (%2), v1\n\t" V_POP				\
+		     :								\
+		     : "r"(src + OFFSET), "r"(elem), "r"(dst + OFFSET),		\
+		       "r"(index)						\
+		     : "memory");						\
+	for (int i = 0; i < 4; i++) {						\
+		ok &= !memcmp(&elem[i], src + OFFSET + index[i], sizeof(type));	\
+		ok &= !memcmp(dst + OFFSET + index[i],				\
+			      src + OFFSET + index[i], sizeof(type));		\
+	}									\
+	ksft_test_result(ok, "index8 " #bits "\n");				\
+}
+
+DEFINE_INDEX8_TEST(16, uint16_t)
+DEFINE_INDEX8_TEST(32, uint32_t)
+DEFINE_INDEX8_TEST(64, uint64_t)
+
+/* Inactive elements must be left alone, in registers and in memory */
+static void test_masked(void)
+{
+	const uint8_t mask = 0xa;	/* elements 1 and 3 */
+	const uint32_t old[4] = { 1, 2, 3, 4 };
+	uint8_t src[16 + OFFSET], dst[16 + OFFSET], want[16 + OFFSET];
+	uint32_t elem[4], want_elem[4];
+
+	for (size_t i = 0; i < sizeof(src); i++)
+		src[i] = i + 0x10;
+	memset(dst, 0xff, sizeof(dst));
+	memset(want, 0xff, sizeof(want));
+	memcpy(want_elem, old, sizeof(old));
+	for (int i = 1; i < 4; i += 2) {
+		memcpy(&want_elem[i], src + OFFSET + i * 4, 4);
+		memcpy(want + OFFSET + i * 4, src + OFFSET + i * 4, 4);
+	}
+
+	asm volatile(V_PUSH "vsetivli zero, 4, e32, m1, ta, mu\n\t"
+		     "vlm.v v0, (%3)\n\t"
+		     "vle32.v v1, (%4)\n\t"
+		     "vle32.v v1, (%0), v0.t\n\t"
+		     "vse32.v v1, (%1)\n\t"
+		     "vse32.v v1, (%2), v0.t\n\t" V_POP
+		     :
+		     : "r"(src + OFFSET), "r"(elem), "r"(dst + OFFSET),
+		       "r"(&mask), "r"(old)
+		     : "memory");
+	ksft_test_result(!memcmp(elem, want_elem, sizeof(elem)) &&
+			 !memcmp(dst, want, sizeof(dst)), "masked\n");
+}
+
+/*
+ * Only elements 2 and 3 are misaligned, so the access may trap with a non-zero
+ * vstart. It must be zero again once the instruction has completed.
+ */
+static void test_vstart_reset(void)
+{
+	static const uint32_t index[4] = { 0, 4, 9, 13 };
+	static uint64_t buf[4];
+	unsigned long vstart_load, vstart_store;
+
+	asm volatile(V_PUSH "vsetivli zero, 4, e32, m1, ta, ma\n\t"
+		     "vle32.v v2, (%3)\n\t"
+		     "vluxei32.v v1, (%2), v2\n\t"
+		     "csrr %0, vstart\n\t"
+		     "csrw vstart, zero\n\t"
+		     "vsuxei32.v v1, (%2), v2\n\t"
+		     "csrr %1, vstart\n\t"
+		     "csrw vstart, zero\n\t" V_POP
+		     : "=&r"(vstart_load), "=&r"(vstart_store)
+		     : "r"(buf), "r"(index)
+		     : "memory");
+	ksft_test_result(!vstart_load && !vstart_store, "vstart reset\n");
+}
+
+/* Element 2 crosses into an inaccessible page: vl must be trimmed */
+static void test_fault_only_first_trim(void)
+{
+	size_t page = sysconf(_SC_PAGESIZE);
+	unsigned long vl;
+	uint32_t elem[4];
+	uint8_t *buf, *src;
+
+	buf = mmap(NULL, 2 * page, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (buf == MAP_FAILED || mprotect(buf + page, page, PROT_NONE)) {
+		ksft_test_result_fail("fault_only_first trim: mmap failed\n");
+		return;
+	}
+
+	src = buf + page - 9;
+	for (int i = 0; i < 9; i++)
+		src[i] = i + 1;
+
+	asm volatile(V_PUSH "vsetivli zero, 4, e32, m1, ta, ma\n\t"
+		     "vle32ff.v v1, (%1)\n\t"
+		     "csrr %0, vl\n\t"
+		     "vse32.v v1, (%2)\n\t" V_POP
+		     : "=&r"(vl)
+		     : "r"(src), "r"(elem)
+		     : "memory");
+	/* Implementations may trim vl further, but not to zero */
+	ksft_test_result(vl >= 1 && vl <= 2 && !memcmp(elem, src, vl * 4),
+			 "fault_only_first trim\n");
+	munmap(buf, 2 * page);
+}
+
+/* The access crosses into a valid page that is not populated yet */
+static void test_unpopulated_page(void)
+{
+	size_t page = sysconf(_SC_PAGESIZE);
+	uint8_t want[16] = {}, elem[16];
+	uint8_t *buf, *addr;
+	bool ok;
+
+	buf = mmap(NULL, 2 * page, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (buf == MAP_FAILED) {
+		ksft_test_result_fail("unpopulated page: mmap failed\n");
+		return;
+	}
+
+	addr = buf + page - 7;
+	memset(addr, 0x5a, 7);
+	memset(want, 0x5a, 7);
+	asm volatile(V_PUSH "vsetivli zero, 4, e32, m1, ta, ma\n\t"
+		     "vle32.v v1, (%0)\n\t"
+		     "vse32.v v1, (%1)\n\t" V_POP
+		     :
+		     : "r"(addr), "r"(elem)
+		     : "memory");
+	ok = !memcmp(elem, want, sizeof(want));
+
+	ok &= !madvise(buf + page, page, MADV_DONTNEED);
+	memset(want, 0xa5, sizeof(want));
+	asm volatile(V_PUSH "vsetivli zero, 4, e32, m1, ta, ma\n\t"
+		     "vle32.v v1, (%1)\n\t"
+		     "vse32.v v1, (%0)\n\t" V_POP
+		     :
+		     : "r"(addr), "r"(want)
+		     : "memory");
+	ok &= !memcmp(addr, want, sizeof(want));
+	ksft_test_result(ok, "unpopulated page\n");
+	munmap(buf, 2 * page);
+}
+
+static sigjmp_buf test_env;
+
+static void signal_handler(int sig)
+{
+	siglongjmp(test_env, sig);
+}
+
+/* Each test reports one result. Turn unexpected signals into a failure. */
+#define RUN_TEST(fn, ...)						\
+do {									\
+	int sig = sigsetjmp(test_env, 1);				\
+									\
+	if (sig)							\
+		ksft_test_result_fail("%s: %s\n", #fn, strsignal(sig));	\
+	else								\
+		fn(__VA_ARGS__);					\
+} while (0)
+
+int main(void)
+{
+	ksft_print_header();
+
+	if (!vector_misaligned_works())
+		ksft_exit_skip("misaligned vector accesses are not supported or emulated\n");
+
+	ksft_set_plan(64);
+
+	signal(SIGBUS, signal_handler);
+	signal(SIGSEGV, signal_handler);
+	signal(SIGILL, signal_handler);
+
+	int VLEN = csr_read(CSR_VLENB);
+	int VEC_LEN = VLEN / 8;
+
+	/* stride */
+	RUN_TEST(test_misaligned_strided_load_store_16, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_load_store_32, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_load_store_64, VEC_LEN);
+
+	/* unit-stride  */
+	RUN_TEST(test_misaligned_unit_stride_load_store_16, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_load_store_32, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_load_store_64, VEC_LEN);
+
+	/* indexed_ordered  */
+	RUN_TEST(test_indexed_ordered_load_store_16, VEC_LEN);
+	RUN_TEST(test_indexed_ordered_load_store_32, VEC_LEN);
+	RUN_TEST(test_indexed_ordered_load_store_64, VEC_LEN);
+
+	/* indexed_unordered  */
+	RUN_TEST(test_indexed_unordered_load_store_16, VEC_LEN);
+	RUN_TEST(test_indexed_unordered_load_store_32, VEC_LEN);
+	RUN_TEST(test_indexed_unordered_load_store_64, VEC_LEN);
+
+	/* fault_only_first */
+	RUN_TEST(test_fault_only_first_load_16_misaligned, VEC_LEN);
+	RUN_TEST(test_fault_only_first_load_32_misaligned, VEC_LEN);
+	RUN_TEST(test_fault_only_first_load_64_misaligned, VEC_LEN);
+
+	/* whole_reg  */
+	RUN_TEST(whole_reg_16, VLEN);
+	RUN_TEST(whole_reg_32, VLEN);
+	RUN_TEST(whole_reg_64, VLEN);
+
+	/* unit-stride segment */
+	RUN_TEST(test_misaligned_unit_stride_segment_load_store_16_2, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_segment_load_store_16_4, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_segment_load_store_16_8, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_segment_load_store_32_2, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_segment_load_store_32_4, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_segment_load_store_32_8, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_segment_load_store_64_2, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_segment_load_store_64_4, VEC_LEN);
+	RUN_TEST(test_misaligned_unit_stride_segment_load_store_64_8, VEC_LEN);
+
+	/* strided segment */
+	RUN_TEST(test_misaligned_strided_segment_load_store_16_2, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_segment_load_store_16_4, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_segment_load_store_16_8, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_segment_load_store_32_2, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_segment_load_store_32_4, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_segment_load_store_32_8, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_segment_load_store_64_2, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_segment_load_store_64_4, VEC_LEN);
+	RUN_TEST(test_misaligned_strided_segment_load_store_64_8, VEC_LEN);
+
+	/* indexed unordered segment */
+	RUN_TEST(test_misaligned_indexed_unordered_segment_load_store_16_2, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_unordered_segment_load_store_16_4, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_unordered_segment_load_store_16_8, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_unordered_segment_load_store_32_2, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_unordered_segment_load_store_32_4, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_unordered_segment_load_store_32_8, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_unordered_segment_load_store_64_2, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_unordered_segment_load_store_64_4, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_unordered_segment_load_store_64_8, VEC_LEN);
+
+	/* indexed ordered segment */
+	RUN_TEST(test_misaligned_indexed_ordered_segment_load_store_16_2, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_ordered_segment_load_store_16_4, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_ordered_segment_load_store_16_8, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_ordered_segment_load_store_32_2, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_ordered_segment_load_store_32_4, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_ordered_segment_load_store_32_8, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_ordered_segment_load_store_64_2, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_ordered_segment_load_store_64_4, VEC_LEN);
+	RUN_TEST(test_misaligned_indexed_ordered_segment_load_store_64_8, VEC_LEN);
+
+	RUN_TEST(test_zero_stride_16);
+	RUN_TEST(test_zero_stride_32);
+	RUN_TEST(test_zero_stride_64);
+	RUN_TEST(test_index8_16);
+	RUN_TEST(test_index8_32);
+	RUN_TEST(test_index8_64);
+	RUN_TEST(test_masked);
+	RUN_TEST(test_vstart_reset);
+	RUN_TEST(test_fault_only_first_trim);
+	RUN_TEST(test_unpopulated_page);
+
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/riscv/vector/v_misaligned.h b/tools/testing/selftests/riscv/vector/v_misaligned.h
new file mode 100644
index 000000000000..c144fc4ad05e
--- /dev/null
+++ b/tools/testing/selftests/riscv/vector/v_misaligned.h
@@ -0,0 +1,550 @@
+/* SPDX-License-Identifier: BSD-2-Clause
+ *
+ * Copyright (c) 2025 SiFive Inc.
+ *
+ * Authors:
+ *   Nylon Chen <nylon.chen@sifive.com>
+ *   Zong Li <zong.li@sifive.com>
+ */
+
+#ifndef _V_MISALIGNED_H
+#define _V_MISALIGNED_H
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <stdint.h>
+#include "../../kselftest.h"
+
+#define __ASM_STR(x)	#x
+
+#define CSR_VSTART	0x8
+#define CSR_VLENB	0xc22
+
+#define OFFSET		1
+
+/*
+ * Only the inline assembly may contain vector instructions. The rest is built
+ * without V, so that the test can be skipped on systems lacking it, and so that
+ * the compiler never uses the vector registers.
+ */
+#define V_PUSH		".option push\n\t.option arch, +v\n\t"
+#define V_POP		".option pop\n\t"
+
+#define csr_read(csr)						\
+({								\
+	register unsigned long __v;				\
+	__asm__ __volatile__("csrr %0, " __ASM_STR(csr)		\
+		: "=r" (__v)					\
+		:						\
+		: "memory");					\
+	__v;							\
+})
+
+#define csr_write(csr, val)					\
+({								\
+	unsigned long __v = (unsigned long)(val);		\
+	__asm__ __volatile__("csrw " __ASM_STR(csr) ", %0"	\
+		:						\
+		: "rK" (__v)					\
+		: "memory");					\
+})
+
+static inline int check_result(const void *expected, const void *actual,
+			       size_t element_size, size_t vec_len)
+{
+	const uint8_t *expected_bytes = (const uint8_t *)expected;
+	const uint8_t *actual_bytes = (const uint8_t *)actual;
+
+	for (size_t i = 0; i < vec_len; i++) {
+		for (size_t j = 0; j < element_size; j++) {
+			if (expected_bytes[i * element_size + j] !=
+			    actual_bytes[i * element_size + j]) {
+				fprintf(stderr,
+					"Error: Expected 0x%02x, got 0x%02x at byte %zu of element %zu\n",
+					expected_bytes[i * element_size + j],
+					actual_bytes[i * element_size + j], j, i);
+				return 0;
+			}
+		}
+	}
+	return 1;
+}
+
+/*
+ * Macro to define strided load/store test functions
+ */
+#define DEFINE_STRIDED_TEST(bits, type, init_val, fill_val, stride_val)		\
+void test_misaligned_strided_load_store_##bits(int VEC_LEN)			\
+{										\
+	ksft_print_msg("start\n");						\
+	type *src_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	type *dst_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	if (!src_vec || !dst_vec) {						\
+		ksft_test_result_fail("memory allocation failed\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	for (size_t i = 0; i < VEC_LEN; i++) {					\
+		src_vec[i] = (init_val) + (i * (fill_val));			\
+		dst_vec[i] = (type)-1;						\
+	}									\
+	type *misaligned_load_addr = (type *)((uint8_t *)src_vec + OFFSET);	\
+	type *misaligned_store_addr = (type *)((uint8_t *)dst_vec + OFFSET);	\
+	asm volatile(V_PUSH "vsetvli zero, %0, e" #bits ", m1\n\t"		\
+		     "vlse" #bits ".v v1, (%1), %3\n\t"				\
+		     "vsse" #bits ".v v1, (%2), %3\n\t" V_POP			\
+		     :								\
+		     : "r"(VEC_LEN), "r"(misaligned_load_addr),			\
+		       "r"(misaligned_store_addr), "r"(stride_val)		\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  sizeof(type), VEC_LEN)) {				\
+		ksft_test_result_fail("strided " #bits " fail\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	ksft_test_result_pass("strided " #bits " pass\n");			\
+	free(src_vec);								\
+	free(dst_vec);								\
+}
+
+/*
+ * Macro to define unit-stride load/store test functions
+ */
+#define DEFINE_UNIT_STRIDE_TEST(bits, type, init_val, fill_val)			\
+void test_misaligned_unit_stride_load_store_##bits(int VEC_LEN)			\
+{										\
+	ksft_print_msg("start\n");						\
+	type *src_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	type *dst_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	if (!src_vec || !dst_vec) {						\
+		ksft_test_result_fail("memory allocation failed\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	for (size_t i = 0; i < VEC_LEN; i++) {					\
+		src_vec[i + OFFSET] = (init_val) + (i * (fill_val));		\
+		dst_vec[i + OFFSET] = (type)-1;					\
+	}									\
+	type *misaligned_load_addr = (type *)((uint8_t *)src_vec + OFFSET);	\
+	type *misaligned_store_addr = (type *)((uint8_t *)dst_vec + OFFSET);	\
+	asm volatile(V_PUSH "vsetvli zero, %0, e" #bits ", m1\n\t"		\
+		     "vle" #bits ".v v1, (%1)\n\t"				\
+		     "vse" #bits ".v v1, (%2)\n\t" V_POP			\
+		     :								\
+		     : "r"(VEC_LEN), "r"(misaligned_load_addr),			\
+		       "r"(misaligned_store_addr)				\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  sizeof(type), VEC_LEN)) {				\
+		ksft_test_result_fail("unit_stride " #bits " fail\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	ksft_test_result_pass("unit_stride " #bits " pass\n");			\
+	free(src_vec);								\
+	free(dst_vec);								\
+}
+
+/*
+ * Macro to define indexed ordered load/store test functions
+ */
+#define DEFINE_INDEXED_ORDERED_TEST(bits, type, init_val, fill_val, idx_mul)	\
+void test_indexed_ordered_load_store_##bits(int VEC_LEN)			\
+{										\
+	ksft_print_msg("start\n");						\
+	type *src_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	type *dst_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	type *index_vec = (type *)calloc(VEC_LEN, sizeof(type));		\
+	if (!src_vec || !dst_vec || !index_vec) {				\
+		ksft_test_result_fail("memory allocation failed\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		free(index_vec);						\
+		return;								\
+	}									\
+	for (size_t i = 0; i < VEC_LEN; i++) {					\
+		src_vec[i] = (init_val) + (i * (fill_val));			\
+		dst_vec[i] = (type)-1;						\
+		index_vec[i] = i * (idx_mul);					\
+	}									\
+	type *misaligned_load_addr = (type *)((uint8_t *)src_vec + OFFSET);	\
+	type *misaligned_store_addr = (type *)((uint8_t *)dst_vec + OFFSET);	\
+	asm volatile(V_PUSH "vsetvli zero, %0, e" #bits ", m1\n\t"		\
+		     "vle" #bits ".v v2, (%3)\n\t"				\
+		     "vloxei" #bits ".v v1, (%1), v2\n\t"			\
+		     "vsoxei" #bits ".v v1, (%2), v2\n\t" V_POP			\
+		     :								\
+		     : "r"(VEC_LEN), "r"(misaligned_load_addr),			\
+		       "r"(misaligned_store_addr), "r"(index_vec)		\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  sizeof(type), VEC_LEN)) {				\
+		ksft_test_result_fail("indexed_ordered " #bits " fail\n");	\
+		free(src_vec);							\
+		free(dst_vec);							\
+		free(index_vec);						\
+		return;								\
+	}									\
+	ksft_test_result_pass("indexed_ordered " #bits " pass\n");		\
+	free(src_vec);								\
+	free(dst_vec);								\
+	free(index_vec);							\
+}
+
+
+/*
+ * Macro to define indexed unordered load/store test functions
+ */
+#define DEFINE_INDEXED_UNORDERED_TEST(bits, type, init_val, fill_val, idx_mul)	\
+void test_indexed_unordered_load_store_##bits(int VEC_LEN)			\
+{										\
+	ksft_print_msg("start\n");						\
+	type *src_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	type *dst_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	type *index_vec = (type *)calloc(VEC_LEN, sizeof(type));		\
+	if (!src_vec || !dst_vec || !index_vec) {				\
+		ksft_test_result_fail("memory allocation failed\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		free(index_vec);						\
+		return;								\
+	}									\
+	for (size_t i = 0; i < VEC_LEN; i++) {					\
+		src_vec[i] = (init_val) + (i * (fill_val));			\
+		dst_vec[i] = (type)-1;						\
+		index_vec[i] = i * (idx_mul);					\
+	}									\
+	type *misaligned_load_addr = (type *)((uint8_t *)src_vec + OFFSET);	\
+	type *misaligned_store_addr = (type *)((uint8_t *)dst_vec + OFFSET);	\
+	asm volatile(V_PUSH "vsetvli zero, %0, e" #bits ", m1\n\t"		\
+		     "vle" #bits ".v v2, (%3)\n\t"				\
+		     "vluxei" #bits ".v v1, (%1), v2\n\t"			\
+		     "vsuxei" #bits ".v v1, (%2), v2\n\t" V_POP			\
+		     :								\
+		     : "r"(VEC_LEN), "r"(misaligned_load_addr),			\
+		       "r"(misaligned_store_addr), "r"(index_vec)		\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  sizeof(type), VEC_LEN)) {				\
+		ksft_test_result_fail("indexed_unordered " #bits " fail\n");	\
+		free(src_vec);							\
+		free(dst_vec);							\
+		free(index_vec);						\
+		return;								\
+	}									\
+	ksft_test_result_pass("indexed_unordered " #bits " pass\n");		\
+	free(src_vec);								\
+	free(dst_vec);								\
+	free(index_vec);							\
+}
+
+/*
+ * Macro to define fault-only-first load test functions
+ */
+#define DEFINE_FAULT_ONLY_FIRST_TEST(bits, type, init_val, fill_val)		\
+void test_fault_only_first_load_##bits##_misaligned(int VEC_LEN)		\
+{										\
+	ksft_print_msg("start\n");						\
+	type *src_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	type *dst_vec = (type *)calloc(VEC_LEN + OFFSET, sizeof(type));		\
+	if (!src_vec || !dst_vec) {						\
+		ksft_test_result_fail("memory allocation failed\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	for (size_t i = 0; i < VEC_LEN; i++) {					\
+		src_vec[i + OFFSET] = (init_val) + (i * (fill_val));		\
+		dst_vec[i + OFFSET] = (type)-1;					\
+	}									\
+	type *misaligned_load_addr = (type *)((uint8_t *)src_vec + OFFSET);	\
+	type *misaligned_store_addr = (type *)((uint8_t *)dst_vec + OFFSET);	\
+	asm volatile(V_PUSH "vsetvli zero, %0, e" #bits ", m1\n\t"		\
+		     "vle" #bits "ff.v v1, (%1)\n\t"				\
+		     "vse" #bits ".v v1, (%2)\n\t" V_POP			\
+		     :								\
+		     : "r"(VEC_LEN), "r"(misaligned_load_addr),			\
+		       "r"(misaligned_store_addr)				\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  sizeof(type), VEC_LEN)) {				\
+		ksft_test_result_fail("fault_only_first " #bits " fail\n");	\
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	ksft_test_result_pass("fault_only_first " #bits " pass\n");		\
+	free(src_vec);								\
+	free(dst_vec);								\
+}
+
+/*
+ * Macro to define unit-stride segment load/store test functions
+ */
+#define DEFINE_UNIT_STRIDE_SEGMENT_TEST(bits, nf_val)				\
+void test_misaligned_unit_stride_segment_load_store_##bits##_##nf_val(int VEC_LEN) \
+{										\
+	ksft_print_msg("start\n");						\
+	size_t eew = bits;							\
+	size_t nf = nf_val;							\
+	size_t element_size = eew / 8;						\
+	size_t total_size = VEC_LEN * nf * element_size;			\
+	uint8_t *src_vec = (uint8_t *)calloc(total_size + OFFSET, 1);		\
+	uint8_t *dst_vec = (uint8_t *)calloc(total_size + OFFSET, 1);		\
+	if (!src_vec || !dst_vec) {						\
+		ksft_test_result_fail("memory allocation failed\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	for (size_t i = 0; i < total_size; i++) {				\
+		src_vec[i + OFFSET] = (uint8_t)(i + 1);				\
+		dst_vec[i + OFFSET] = 0xff;					\
+	}									\
+	uint8_t *misaligned_load_addr = src_vec + OFFSET;			\
+	uint8_t *misaligned_store_addr = dst_vec + OFFSET;			\
+	asm volatile(V_PUSH "vsetvli zero, %0, e" #bits ", m1\n\t"		\
+		     "vlseg" #nf_val "e" #bits ".v v8, (%1)\n\t"			\
+		     "vsseg" #nf_val "e" #bits ".v v8, (%2)\n\t" V_POP		\
+		     :								\
+		     : "r"(VEC_LEN), "r"(misaligned_load_addr),			\
+		       "r"(misaligned_store_addr)				\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  element_size, VEC_LEN * nf)) {			\
+		ksft_test_result_fail("unit_stride_segment " #bits "_" #nf_val " fail\n"); \
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	ksft_test_result_pass("unit_stride_segment " #bits "_" #nf_val " pass\n"); \
+	free(src_vec);								\
+	free(dst_vec);								\
+}
+
+/*
+ * Macro to define strided segment load/store test functions
+ */
+#define DEFINE_STRIDED_SEGMENT_TEST(bits, nf_val)				\
+void test_misaligned_strided_segment_load_store_##bits##_##nf_val(int VEC_LEN)	\
+{										\
+	ksft_print_msg("start\n");						\
+	size_t eew = bits;							\
+	size_t nf = nf_val;							\
+	size_t element_size = eew / 8;						\
+	size_t total_size = VEC_LEN * nf * element_size;			\
+	uint8_t *src_vec = (uint8_t *)calloc(total_size + OFFSET, 1);		\
+	uint8_t *dst_vec = (uint8_t *)calloc(total_size + OFFSET, 1);		\
+	if (!src_vec || !dst_vec) {						\
+		ksft_test_result_fail("memory allocation failed\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	for (size_t i = 0; i < total_size; i++) {				\
+		src_vec[i + OFFSET] = (uint8_t)(i + 1);				\
+		dst_vec[i + OFFSET] = 0xff;					\
+	}									\
+	uint8_t *misaligned_load_addr = src_vec + OFFSET;			\
+	uint8_t *misaligned_store_addr = dst_vec + OFFSET;			\
+	size_t stride = nf * element_size;					\
+	asm volatile(V_PUSH "vsetvli zero, %0, e" #bits ", m1\n\t"		\
+		     "vlsseg" #nf_val "e" #bits ".v v8, (%1), %2\n\t"		\
+		     "vssseg" #nf_val "e" #bits ".v v8, (%3), %2\n\t" V_POP	\
+		     :								\
+		     : "r"(VEC_LEN), "r"(misaligned_load_addr),			\
+		       "r"(stride), "r"(misaligned_store_addr)			\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  element_size, VEC_LEN * nf)) {			\
+		ksft_test_result_fail("strided_segment " #bits "_" #nf_val " fail\n"); \
+		free(src_vec);							\
+		free(dst_vec);							\
+		return;								\
+	}									\
+	ksft_test_result_pass("strided_segment " #bits "_" #nf_val " pass\n"); \
+	free(src_vec);								\
+	free(dst_vec);								\
+}
+
+
+/*
+ * Macro to define indexed unordered segment load/store test functions
+ */
+#define DEFINE_INDEXED_UNORDERED_SEGMENT_TEST(bits, nf_val, idx_type)		\
+void test_misaligned_indexed_unordered_segment_load_store_##bits##_##nf_val(int VEC_LEN) \
+{										\
+	ksft_print_msg("start\n");						\
+	size_t eew = bits;							\
+	size_t nf = nf_val;							\
+	size_t element_size = eew / 8;						\
+	size_t total_size = VEC_LEN * nf * element_size;			\
+	uint8_t *src_vec = (uint8_t *)calloc(total_size + OFFSET, 1);		\
+	uint8_t *dst_vec = (uint8_t *)calloc(total_size + OFFSET, 1);		\
+	idx_type *index_vec = (idx_type *)calloc(VEC_LEN, sizeof(idx_type));	\
+	if (!src_vec || !dst_vec || !index_vec) {				\
+		ksft_test_result_fail("memory allocation failed\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		free(index_vec);						\
+		return;								\
+	}									\
+	for (size_t i = 0; i < total_size; i++) {				\
+		src_vec[i + OFFSET] = (uint8_t)(i + 1);				\
+		dst_vec[i + OFFSET] = 0xff;					\
+	}									\
+	for (size_t i = 0; i < VEC_LEN; i++)					\
+		index_vec[i] = i * nf * element_size;				\
+	uint8_t *misaligned_load_addr = src_vec + OFFSET;			\
+	uint8_t *misaligned_store_addr = dst_vec + OFFSET;			\
+	asm volatile(V_PUSH "vsetvli zero, %0, e" #bits ", m1\n\t"		\
+		     "vle" #bits ".v v16, (%3)\n\t"				\
+		     "vluxseg" #nf_val "ei" #bits ".v v8, (%1), v16\n\t"		\
+		     "vsuxseg" #nf_val "ei" #bits ".v v8, (%2), v16\n\t" V_POP	\
+		     :								\
+		     : "r"(VEC_LEN), "r"(misaligned_load_addr),			\
+		       "r"(misaligned_store_addr), "r"(index_vec)		\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  element_size, VEC_LEN * nf)) {			\
+		ksft_test_result_fail("indexed_unordered_segment " #bits "_" #nf_val " fail\n"); \
+		free(src_vec);							\
+		free(dst_vec);							\
+		free(index_vec);						\
+		return;								\
+	}									\
+	ksft_test_result_pass("indexed_unordered_segment " #bits "_" #nf_val " pass\n"); \
+	free(src_vec);								\
+	free(dst_vec);								\
+	free(index_vec);							\
+}
+
+/*
+ * Macro to define indexed ordered segment load/store test functions
+ */
+#define DEFINE_INDEXED_ORDERED_SEGMENT_TEST(bits, nf_val, idx_type)		\
+void test_misaligned_indexed_ordered_segment_load_store_##bits##_##nf_val(int VEC_LEN) \
+{										\
+	ksft_print_msg("start\n");						\
+	size_t eew = bits;							\
+	size_t nf = nf_val;							\
+	size_t element_size = eew / 8;						\
+	size_t total_size = VEC_LEN * nf * element_size;			\
+	uint8_t *src_vec = (uint8_t *)calloc(total_size + OFFSET, 1);		\
+	uint8_t *dst_vec = (uint8_t *)calloc(total_size + OFFSET, 1);		\
+	idx_type *index_vec = (idx_type *)calloc(VEC_LEN, sizeof(idx_type));	\
+	if (!src_vec || !dst_vec || !index_vec) {				\
+		ksft_test_result_fail("memory allocation failed\n");		\
+		free(src_vec);							\
+		free(dst_vec);							\
+		free(index_vec);						\
+		return;								\
+	}									\
+	for (size_t i = 0; i < total_size; i++) {				\
+		src_vec[i + OFFSET] = (uint8_t)(i + 1);				\
+		dst_vec[i + OFFSET] = 0xff;					\
+	}									\
+	for (size_t i = 0; i < VEC_LEN; i++)					\
+		index_vec[i] = i * nf * element_size;				\
+	uint8_t *misaligned_load_addr = src_vec + OFFSET;			\
+	uint8_t *misaligned_store_addr = dst_vec + OFFSET;			\
+	asm volatile(V_PUSH "vsetvli zero, %0, e" #bits ", m1\n\t"		\
+		     "vle" #bits ".v v16, (%3)\n\t"				\
+		     "vloxseg" #nf_val "ei" #bits ".v v8, (%1), v16\n\t"		\
+		     "vsoxseg" #nf_val "ei" #bits ".v v8, (%2), v16\n\t" V_POP	\
+		     :								\
+		     : "r"(VEC_LEN), "r"(misaligned_load_addr),			\
+		       "r"(misaligned_store_addr), "r"(index_vec)		\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  element_size, VEC_LEN * nf)) {			\
+		ksft_test_result_fail("indexed_ordered_segment " #bits "_" #nf_val " fail\n"); \
+		free(src_vec);							\
+		free(dst_vec);							\
+		free(index_vec);						\
+		return;								\
+	}									\
+	ksft_test_result_pass("indexed_ordered_segment " #bits "_" #nf_val " pass\n"); \
+	free(src_vec);								\
+	free(dst_vec);								\
+	free(index_vec);							\
+}
+
+/*
+ * Macro to define whole register load/store test functions
+ */
+#define DEFINE_WHOLE_REG_TEST(bits, type)					\
+void whole_reg_##bits(int VLEN)							\
+{										\
+	type *src = (type *)calloc(8 * VLEN + OFFSET, sizeof(type));		\
+	type *dst = (type *)calloc(8 * VLEN + OFFSET, sizeof(type));		\
+	if (!src || !dst) {							\
+		ksft_test_result_fail("whole_reg " #bits " memory alloc fail\n"); \
+		free(src);							\
+		free(dst);							\
+		return;								\
+	}									\
+	for (int i = 0; i < VLEN; i++)						\
+		src[i] = i;							\
+	type *misaligned_load_addr = (type *)((uint8_t *)src + OFFSET);		\
+	type *misaligned_store_addr = (type *)((uint8_t *)dst + OFFSET);	\
+	asm volatile(V_PUSH "vl1re" #bits ".v v1, (%0)\n\t"			\
+		     "vs1r.v v1, (%1)\n\t" V_POP				\
+		     :								\
+		     : "r"(misaligned_load_addr), "r"(misaligned_store_addr)	\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  sizeof(type), VLEN / 8 / 2)) {			\
+		ksft_test_result_fail("whole_reg " #bits " vl1re fail\n");	\
+		free(src);							\
+		free(dst);							\
+		return;								\
+	}									\
+	asm volatile(V_PUSH "vl2re" #bits ".v v2, (%0)\n\t"			\
+		     "vs2r.v v2, (%1)\n\t" V_POP				\
+		     :								\
+		     : "r"(misaligned_load_addr), "r"(misaligned_store_addr)	\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  sizeof(type), VLEN / 8)) {				\
+		ksft_test_result_fail("whole_reg " #bits " vl2re fail\n");	\
+		free(src);							\
+		free(dst);							\
+		return;								\
+	}									\
+	asm volatile(V_PUSH "vl4re" #bits ".v v4, (%0)\n\t"			\
+		     "vs4r.v v4, (%1)\n\t" V_POP				\
+		     :								\
+		     : "r"(misaligned_load_addr), "r"(misaligned_store_addr)	\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  sizeof(type), VLEN / 4)) {				\
+		ksft_test_result_fail("whole_reg " #bits " vl4re fail\n");	\
+		free(src);							\
+		free(dst);							\
+		return;								\
+	}									\
+	asm volatile(V_PUSH "vl8re" #bits ".v v8, (%0)\n\t"			\
+		     "vs8r.v v8, (%1)\n\t" V_POP				\
+		     :								\
+		     : "r"(misaligned_load_addr), "r"(misaligned_store_addr)	\
+		     : "memory");						\
+	if (!check_result(misaligned_load_addr, misaligned_store_addr,		\
+			  sizeof(type), VLEN / 2)) {				\
+		ksft_test_result_fail("whole_reg " #bits " vl8re fail\n");	\
+		free(src);							\
+		free(dst);							\
+		return;								\
+	}									\
+	ksft_test_result_pass("whole_reg " #bits " pass\n");			\
+	free(src);								\
+	free(dst);								\
+}
+
+#endif /* _V_MISALIGNED_H */

-- 
2.43.7

