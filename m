Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960680;
	b=Il6U7TzugOIy5kZPAiXqFhhu/hSlT1ylS6t2npKvGSIUsekMUVNQgQqj+W9PyzkE9LGr
	 JmbNO4/AeE8a172J6JVAKYQtardV7Q/SxmU6rKeMdcF6IGCK2OLjQqE+CrLRQJtgdJH3M
	 zjEtbW/9dfUbK3tKByHibVPu8fzo0dFKg6WgrN22LvucMfHx7Kp5cqDn+K5IhZyh7I6Bq
	 aOZItOl+SvmFKz6ucclEKuTsL3BFdgjbNXbN0lMHthLv5EIe0mug71dfRypMhzwJn1CzZ
	 0VzDo4CaU2bVM87Q5jZIDYylfJEIwACnsgj3KiXgNoN3rE722C2PIjujctcCc576dPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
	b=Ig+jAyYu/RQfq+L+PYfl3jcJUuqF/MbY8Ul6vnz//SPgu4WW1k1rnD1rmfFzCTiyoj3Q
	 5EGwhaHStLL5e6yKcYdVnVH37TxOIMZ+V3SbDL6D4UWMbCAFDL70QA0q+P9bn+UaMypid
	 gywxRxMaDQwXTHMCUacyQsMDO247AAuJ52v5GpTJfDw1+krgfu9yLpmPKZN0qbhCBeIBr
	 YvHdP1LrVhk0lmAUYr4Eh3SHSB8rxPGa2zt6VRrksBOb1VfhqXY0Ckn2Zi+G1n09S/bfk
	 LFkdFch+gnxnhaRXFgkzvbaAW9aleDuhQ1mcLfJ3qfEsWUczR8cMDAEriT4T1B0jefw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED0B606A33D
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 17:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED0B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso593792f8f.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 09:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960679; x=1798565479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=UAYJ8CpdRU1Vs5lyOvzO+R/gniD39STf6T9uP2+xKi3pArRVeLhTRCNONu2XQ+59Gr
         BW2T0yCvKE5Cw/6TCgILKDWe0sEX31KQ61Q1GtVL16i+ATv3BvxDMat3sSTWZnh2BiBY
         gehn4PXzlzWc4A0ODbP2YQX7Li9w+t7ia3m+s6yIxL64oaC0wC0u5BaXkmTQXaAXZzOm
         iFgsLwZjVR3dZ0eQ/FCexIu/RWGZz3q7AQET5ZKdoJo6a86FgwmFUCnJiq3WRLCvfLOP
         ZNu74jpfsHJGhHLvbOPm/bRdk39rs286bCmsmxC4uihKiOh6YVMKI4jtQcj4fBInrh6K
         DXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960679; x=1798565479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=RqkvuEpBzCZbJEorHtoNTaGhvasVyYyCsEZB5tyEzf6Gr8A4y7PtLdOCMkHzSOA2V0
         SC3pkVgcJ9tRpWw6FTDvukxS88QQFlNIgauujVwu9tc5nQlzISgCaRSsPoCzoCg1Zd9W
         PSSysR/Nok6hwKMlWgeu7quJ9VREnBkR3q2BP3S8nsswLr86/x7iGcFuzce8QORGu2YR
         8E8lwr+X9snoSn1JLJVmxvj9P8pEyY75UZ5Gc/NvUlzF7+Xtuo8gT2yRJhxBzW+rRPgq
         K5xfsMSQGhs6qaEzwhuX64vb1ZB9W+5tKRuVB5SignCoUr/yct5ujsgEAqSt6W083JlZ
         bCTg==
X-Forwarded-Encrypted: i=1; AL+hErE7drg9WtM5obZQs9N33hRCsBpbFyRAV/RxcceXBPWDW5vcyBK2Kd1avrcVcmtBr7U8LMRDHxS7TCoMPtUAoUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+eRkLCWcC6jhoA5XsW/LNmzyY2fvKKI6JR05pbRuIRK3KaNS8
	r8sk2oHdPLg8W6pbVNkfTzv1sn3T84WtIZnUtxCn26fCCw/YfaoTG7nu
X-Gm-Gg: AZFdTZfSkuCYbVWISzqoYLZ521F7obA67qGymgrZpYnrhDE+ddiehhAz8aQqNpPO9Lm
	V5wPlqqrP4yB6xfu4Nrc8ot6zuR+AeLWa0I0Q2p7gyp4Pt2rxc6Xo8Bi/oV9fZMR26LTkf7DRJO
	Qo1q55tMGoFHzdzCrMWQk/wMIFXUz+kdgo6z/HnhNOqey8/UHDyF7fZIacASwx+p9gdDWb5cHxM
	YsOlKX1wxSr7NeF0NYS3WuOKUEga/B34ZfPrvFdCVTwJ/RUxYUoVlgha1wZaIiKvIOx8GPHxJuy
	OZY2oTVrbseihZkZMwv2ch8nTayoxqvArSEm/5Nx6W0r5pZ0K/gcxBNf65veJvSnI1+D6jpz5M2
	/pAQEn6WZH5dv48rZRKxt5wkdL6icjNPywxBKm+RMwfJFVWgWKbTYXhjSBYN0CnC0itM8gs1Vum
	kHkrKjfZMYP+Eb7/bFKrQdY+v7o8RaEtGTxdrSMAKoeElPKdvgbxF15YWVJgOp/OFwlxbJyuttC
	1g7IFhzBeGpfN+e7yEZBEQMNn0HRk1YiCfOb0KTm0+PTLVEP6WvUR18GoNQTxHqworewziALg81
	0csnkDET6VT+GKxAOFDi6dZbcGgECk6dNo4jQOe5BfcM+1XogIcgQ8zB0bWlMEMlFlkxukl5e7n
	8D12wEn3R5HnfApB2dX+Ls6q0ApXKYzvPUXzFT3lQVuo6Ye00piOAbMdRbQ==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr52940205e9.16.1797960678720;
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 2/2] selftests/bpf: Test fexit together with fail_function
Date: Tue, 22 Dec 2026 19:30:18 +0200
Message-ID: <20261222173018.679096-3-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173018.679096-1-yehoshuapw@gmail.com>
References: <20261222173018.679096-1-yehoshuapw@gmail.com>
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

fail_function is a kprobe with a post_handler, so it is an IPMODIFY
ftrace_ops even when it injects nothing. With a fexit program on the same
function the trampoline has to reach regs->ip itself
(BPF_TRAMP_F_ORIG_STACK). Test the two addresses it can find there,
neither of which has an ENDBR:

 - resume: nothing is injected, so the function continues right after its
   __fentry__ call;
 - redirect: an error is injected, so the call goes to just_return_func.

Without the previous patch, on an IBT kernel (IBT-capable CPU,
CONFIG_X86_KERNEL_IBT=y) each subtest takes a #CP: by default the kernel
BUGs, with ibt=warn the test passes but the kernel warns. Elsewhere it
still exercises the ORIG_STACK return sequence.

The injected value is not checked: it does not survive the trampoline,
before or after the previous patch, which is a separate issue. What the
caller gets instead is arbitrary, so use a system call, whose return
value only goes back to user space. The error is injected through
fail-nth, which affects only the calling task. The test is serial because
fail_function is global and other tests attach to nanosleep. It is
limited to x86, the only architecture it was run on.

Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
 .../bpf/prog_tests/fexit_fail_function.c      | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
new file mode 100644
index 000000000000..84601cf4b51a
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
@@ -0,0 +1,59 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "fexit_sleep.lskel.h"
+
+#define FAIL_FUNC_INJECT "/sys/kernel/debug/fail_function/inject"
+
+/*
+ * fail_function is IPMODIFY even when it injects nothing. With fexit on the
+ * same function the trampoline has to reach regs->ip itself, which has no
+ * ENDBR. An injection makes the return value garbage, so use a syscall.
+ */
+static void test_fail_function(bool inject)
+{
+	struct fexit_sleep_lskel *skel;
+
+	skel = fexit_sleep_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	skel->bss->pid = getpid();
+
+	if (!ASSERT_OK(fexit_sleep_lskel__attach(skel), "attach"))
+		goto out;
+	if (write_sysctl(FAIL_FUNC_INJECT, SYS_NANOSLEEP_KPROBE_NAME))
+		goto out;
+	if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
+		goto disarm;
+
+	/* EFAULT, unless the call is redirected */
+	errno = 0;
+	syscall(__NR_nanosleep, NULL, NULL);
+	if (inject)
+		ASSERT_NEQ(errno, EFAULT, "redirected");
+	else
+		ASSERT_EQ(errno, EFAULT, "resumed");
+	ASSERT_EQ(skel->bss->fexit_cnt, 1, "fexit_cnt");
+
+disarm:
+	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
+out:
+	fexit_sleep_lskel__destroy(skel);
+}
+
+void serial_test_fexit_fail_function(void)
+{
+#ifndef __x86_64__
+	test__skip();
+	return;
+#endif
+	if (access(FAIL_FUNC_INJECT, W_OK)) {
+		test__skip();
+		return;
+	}
+
+	if (test__start_subtest("resume"))
+		test_fail_function(false);
+	if (test__start_subtest("redirect"))
+		test_fail_function(true);
+}
-- 
2.53.0

