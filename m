Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060052;
	b=wbhXEMWh+raL32YklhYIo2BxUaN0r9ZhWYBu7BJefEA9l1CzF2hiJ/N9wwtuQgjKXynE
	 iUciiIbnXUhjC+ljWSxgtbRLTraNbaBaMZaxiP1Thr4vReq2lFtNIudEqRVPRjB4As3jv
	 uAuOKAm9PifhYsLgva0/P3dEVdwKfVxfdWcxwkWZzQKl6Ny1l2c5g8INvA9hR4Q1U7Mj1
	 A21th+W944xQG6L2F8i8K2EtHUAa0jmiEVhKhWVHUvPNSsAVRQ9fYTNWniLD5UlyRNajr
	 DKghPEzRkXo4fYe73h/q+aCSMNPSksssYV/zP3jnEGoU7eojeH9+/UX0kuuAaTabqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
	b=YLf77OgqqUM+K/Vb68zRdUcm9GHQUJNp1cD5gMBCZOcwf4PlmNIByzGpxy7nxbozFeGh
	 ir8qAvvOiWDTaRnpBkWWe+RNPsV+WlKgmxhM5xibAsMQjsvHXBJji3Hn/YxYgW14hCw/s
	 g04EPNhBgPtQ8DJlS6RRMdmdBgvW6zjWrOm08xhu+PXifIw7e9sr2rNUIWg9Gg2+4vaV0
	 wCzDTSOT21KJPQEiQWlmJBl0FwgryVIqCNxWOW3pbbRdQXL8nViXjgWpa4sn6P0Zxed9g
	 Dd2IaXaq4ulJUhbCBTRATcfCIA91+qbzlqmUvhP5aAF6z52qOXnfb2uHoJ6ICOSkntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mO4psmX/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A56A606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 21:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A56A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mO4psmX/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so14380765e9.2
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 13:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060050; x=1798664850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
        b=mO4psmX/g/gEUShDXTp/fvJbzncN7kM4JflRejtVzr/i8sam4eVaOzfYvUZg+gfUj1
         GNexv40IO+TeJhW+PxXCzMXBbeILb5Uc6MGX1NdMC44ledaVng00/F8zbf1APnKPoPrB
         gRX3qEh+cRT2xJyERqifJkyq9jGwa3L8aVgkAiVINgjGpOKqEL5FVkeqkVSzgb0rUsCx
         gdDGM6Vg3+0K3xT//eAT8k3TPCdyjVNr5h5cxHF/eM3WMoT410YVChkk2BWCBFjrjnXO
         lNpbZ6Xe4/zFjxjK1La+5pb5aigh0A7kjl+tKQfim8LW5wGDYyTOsUwbEP+n10HzTDIY
         Auow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060050; x=1798664850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
        b=qxBT08ZuXXvtALiXT9pIksEmmnzzQs0p3b6cwR/oIXSni4RQTmNAAs5GpCw8/UnuXY
         SSxQR6zHu7MifEv9iLj1RY8d0It8UTiiwGEf5ouoQ3cfAwiUXLssVOo+bYyQ4tb3VOER
         xixnxR8wlxU8cAZAJKnGZ+2bp9AlJJXq+VkJGTWXIC/hf8XDhizquo1AHTTCHkBNwQh+
         2575BdhegBmkam9gq7kwgOg56KRw4cPnVklg1ssx3voW2K+AaLpbMXzfEQddlfZ78SIl
         4QgOYwsnER0ce4ag6lruCI1U6CY0RI09MMT7RNhYV60nuFgvIJc5NjVNYf2XPWUguH0D
         iN+w==
X-Forwarded-Encrypted: i=1; AL+hErHkMkwrflp4GcK6NZpsr1SxlaD6/Jl6NZTlw1uxzJnLwVyO7tJiNRXfWV0fzBD+t+I5YJcs0yLYJcsjMk8mOJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6FGW7d13lTNObqjMm/8EcA6h06Stx7mW9pM6s1rtaA8zcs/a1
	1/Z9OZNAqwDz1E0qXAaeY5JZze0pthKJY0f7cVyTiYS7z1F5liX2Ftg4
X-Gm-Gg: AZFdTZcugXfKt/3z1jNKeQ9XP9jIYMwSPuHBQv4BA4OGetURYTfgBNStlKbckujyBYo
	dzM93fZQ3QL+p3AgPbDMFq8OqgGE0xn4Mp9FsWVyN9dycVCwpNLxs2d3wn06GSshILC9iSuVPmo
	7PYALa1JwLu6u4ZNBUMKauTFm2xn168nkv0LYmumG5xOpuN7TQ809IYMx7nBbvX1tnNbBKPb0ZB
	Of/qOkC1XhgHahBjABI3kPhSRMLAVGrve9XojmYqrbcA0b+gORqGYI0bdC3Sgto86CWWnyuoqy2
	t7LNzXRMMSosHb2tqnHeexoRHGtS1lFJ/f/BtldscGur+jhvrXkeeBXpzJhG2cx0vl68DYUJEBN
	nH+lL8zWp9iMUefhabt1PxlqvBsMCCjPgaTxX23lJ3i4pK/MBd0o2eRWSsflNDDCuzi2Yz67CWs
	SWPGyrKwsxg0sywHdN/I2TFW+Z0SDKnQbM+m9xJ4+4omS3Zya6rVHi37TuVp5Kvdg2BDV6QvTvS
	tNxbfPZo+o+fjKHm3vQMNyRdOkOvtVN/BXo1cLRC6OzZ1AYNqXmtvggWralv+NS352/iQmCJOTs
	w9NlRI9rd5uCRSwSP+ey+QKKXMopuK+7bCE100tmiOI5Cx1X+Ha7WvcTVs5Xgo1QkDbZB/TcGuV
	tJPv0qQ/4RYBavI+IW3GnMFgva8ayhMgkuefKZl+ipRESljPhYfMXOoZf
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr132011595e9.6.1798060050504;
        Wed, 23 Dec 2026 13:07:30 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1579529f8f.5.2026.12.23.13.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:07:30 -0800 (PST)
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
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test fexit together with fail_function
Date: Wed, 23 Dec 2026 23:06:52 +0200
Message-ID: <20261223210652.17483-3-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223210652.17483-1-yehoshuapw@gmail.com>
References: <20261223210652.17483-1-yehoshuapw@gmail.com>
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
fail-nth, which affects only the calling task. Any fault type can consume
it, so it is written right before the system call, through a descriptor
opened in advance, and reset right after. The injection logs a
FAULT_INJECTION stack dump, which is expected.

Arming fail_function fails with EAGAIN while something else holds the
trampoline lock, so retry that a limited number of times.

The test is serial because fail_function is global and other tests attach
to nanosleep. It is limited to x86, the only architecture it was run on.
Going by the code, the redirect subtest would not pass on arm64,
loongarch, riscv or s390.

Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
 .../bpf/prog_tests/fexit_fail_function.c      | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
new file mode 100644
index 000000000000..7db8c298a9c0
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "fexit_sleep.lskel.h"
+
+#define FAIL_FUNC_INJECT "/sys/kernel/debug/fail_function/inject"
+
+static int arm_fail_function(void)
+{
+	int fd, i, ret;
+
+	fd = open(FAIL_FUNC_INJECT, O_WRONLY);
+	if (!ASSERT_OK_FD(fd, "open inject"))
+		return -1;
+	/* EAGAIN: the trampoline lock is busy */
+	for (i = 0; i < 100; i++) {
+		ret = write(fd, SYS_NANOSLEEP_KPROBE_NAME,
+			    strlen(SYS_NANOSLEEP_KPROBE_NAME));
+		if (ret >= 0 || errno != EAGAIN)
+			break;
+	}
+	ASSERT_GT(ret, 0, "arm fail_function");
+	close(fd);
+	return ret > 0 ? 0 : -1;
+}
+
+/*
+ * fail_function is IPMODIFY even when it injects nothing. With fexit on the
+ * same function the trampoline has to reach regs->ip itself, which has no
+ * ENDBR. An injection makes the return value garbage, so use a syscall.
+ */
+static void test_fail_function(bool inject)
+{
+	struct fexit_sleep_lskel *skel;
+	int fd, err;
+
+	fd = open("/proc/thread-self/fail-nth", O_WRONLY);
+	if (!ASSERT_OK_FD(fd, "open fail-nth"))
+		return;
+	skel = fexit_sleep_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto out;
+	skel->bss->pid = getpid();
+
+	if (!ASSERT_OK(fexit_sleep_lskel__attach(skel), "attach"))
+		goto out;
+	if (arm_fail_function())
+		goto out;
+
+	/* Any fault type can consume fail-nth: no other syscalls while armed */
+	errno = 0;
+	if (!inject || write(fd, "1", 1) == 1)
+		syscall(__NR_nanosleep, NULL, NULL);
+	err = errno;
+	ASSERT_EQ(write(fd, "0", 1), 1, "reset fail-nth");
+
+	/* EFAULT, unless the call is redirected */
+	if (inject)
+		ASSERT_NEQ(err, EFAULT, "redirected");
+	else
+		ASSERT_EQ(err, EFAULT, "resumed");
+	ASSERT_EQ(skel->bss->fexit_cnt, 1, "fexit_cnt");
+
+	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
+out:
+	fexit_sleep_lskel__destroy(skel);
+	close(fd);
+}
+
+void serial_test_fexit_fail_function(void)
+{
+#ifndef __x86_64__
+	test__skip();
+	return;
+#endif
+	if (access(FAIL_FUNC_INJECT, W_OK)) {
+		printf("%s:SKIP:cannot write %s\n", __func__, FAIL_FUNC_INJECT);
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

