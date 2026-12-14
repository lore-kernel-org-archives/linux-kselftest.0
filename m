Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267782;
	b=2SoPtjscyoyTXo+VhtMvbIm8vRExNxKES9xv2vy5/fwdIFUw+PJMCt49B+rORNTB4pnD
	 ZXg6odUU6ZU9IDdir5SGvbBUitIrkWQ5CX1V+N7TKMRMGlTkDApsmjijp3ratlZF78ZnC
	 3PoS/au9P+deTWqq2asyYzjdpVvkxyG8Pnyh9YCTL96YvVzDiUhg+3mmdrbbbYLWZisfx
	 UBj27CKe1LjhtzM2QISigOirKwrZl8l1M+ZtzR9mb4ZckowSBISwjhIDcW0SAIXmk8ctH
	 6dUG+Ed11e1IUJwcrkXhzMBhFQJEVyDmq4cawSS5dmXqeg6k7hokRoHPcJotSVDjIjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cHcKiskTNUk07tSRDvxVgEeC/qWMOBK0BJlQxPvlJL0=;
	b=KmBDKn8NQw2QLcApP5KQd0aQ++qDX04eyf78H4DWjSp9EbPH9bBotWbuAxrArijMwTmp
	 Ji/59pi/WYn94Vmi0bSX3mp4bJU96CyePTQxY/SiqXTcbOTRqBvH6h3hPBC76bxoZIXli
	 7DxozitFpm7IBKFBHzEl3clfyu6f8zB6U9SxvK7iB2thjRqCbFu83krTyLhEppsb0/mix
	 n/qxaZr+bLQw1zdHFdvXoQ+upVS4RDCdS/7FV8J0DKIZApNjN0y6RIDmwssht9JH0dA/5
	 qMzXRkHEPlIGNtRw7IQvfi4ZOXXQLm5J0ivBR5FviPrr5G9+iDuOFSleEUqVZMLWc8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQGkNKMG;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA52606A680
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 17:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA52606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQGkNKMG
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso6703295c88.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 09:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267781; x=1797872581; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHcKiskTNUk07tSRDvxVgEeC/qWMOBK0BJlQxPvlJL0=;
        b=OQGkNKMGV34VUt0Muefl1Vfqy8Ec9DiVsGOXqdC1SoFNaKRwd3Amiq/yOVlTMi/TAN
         AEE6oe764vNtMqLSFUwoTjmA62xvMiwJYEdyma/0d5xOTH5vEKBeQHLc1ho5N1OHq/yB
         lxR41WIOclx6uDIgVWlMDoYC/YN/Ts3VySh2G5UA2gKS/5bOf70rZa36b0PTLYahV1Gu
         iOY/IEBH70yVtpBS6VWN7uc//Qx3pTrB8gmL1hJIG3p9C+yVtlYxK/AfxFhh1x8/E8pp
         SkWLqGXa4OevspriOhzo/SFzL19HLXQHrNEJGzeLUKU2/v8fqg+DdKh0KOBtmxNs/r0M
         ROJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267781; x=1797872581;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHcKiskTNUk07tSRDvxVgEeC/qWMOBK0BJlQxPvlJL0=;
        b=N4nymyPO6zufeAEqx//ctYltaAYee8vola6u+kI9VnDz0iJLLApyGh8u1AdFbQuIYs
         iC2qrjLGqjufMiACUlhHT658VOmismtfXBz+3s51yNntdqoddUoOYqhhAvgHPmi4d2hS
         Z9JnYCEmKUTg9ZrCVMQHiJ9SZCYNwparj2itBAel5EIDnORsOD7STsJWrd/jo1ypgObj
         BJ+yuLGUkIwAw88ukxdia+CY/giF2b7XeXS7DIV+8uBdcVTy6rdRWMMWyxdf/Vo4AiCM
         3qZHixOR4UQLlHkOYAH7OjHhptc2neVfTRUfTLsJHqhj0PLehfeVYeOzfUYQU25zs6MD
         tigQ==
X-Forwarded-Encrypted: i=1; AL+hErFvikFzEk4f50aUrTu6tdEjgxqT4Pv9HD/eVmJMdNLHILtiCNDdzpXLFYXXDr7roIuTygW+fUttaj2wmmW56jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMIFHgEYwmr+dful1ICz+tSx62G8RR/jhTc6b3vD88uigJwV3J
	gG0beU+FFkIrjcV3yPNMOTlW/uLLfnj8nJkIE2SYhjwvOzjbA1xFdRKw
X-Gm-Gg: AZFdTZd+eza+HsbxhVNRsVve5GLYzeQyKyWh7xPDuBWwo9Lz3R6DoJQf3vUGXfguZzp
	WXRDpj4kl0d49Em3x8vFSEZwW9GVlrAM8M3rBuNWQvxbYhvo1QvCx7ZxBb1YcG2D7geVvkQYtRb
	l66jnctu0yNRJ1DeXRpYohgneIBh41SrpHSN9BfpoRPxzuXf2xfRP4WKIteBgrqDN1y065RgFtO
	IrQ6SqEIOgQGctEeoJh5fir9aXCIgfa2L6FDBuPjI9Wxwtq6nMUd6MzWtRh66/L6wBpRp4HeMAz
	QnBz0eS9LhF6JnrW+32LswsXkFHrzfOoNrbw+dENgJA7IbH+Js9xGpCAficjjaO6l2mThdUwZIG
	cZGDzMBvcb/tPFUPtlpdCUDQJUdfCR4NvdiRX+jlLTF/zn/I8mSPsisCLGmWAYo40d57lBGdgv4
	PLgbhgTEbNuayiIlsSJ4D9A7WvoPzy9ncDKfjR+58PBAil96P96ccTfL8sTaziWcrEhw1TlFp38
	aets0vFdAhoF7UvJj0vMOBOwQwE5UuZ+3FOufem2RbyZ0wtjvNVIYq/d7Ax3HNUMEDFN+6wUTri
	RSmxQvwCSnmugyQuIe/7r3E=
X-Received: by 2002:a05:7300:5410:b0:386:a1ae:6762 with SMTP id 5a478bee46e88-389f63fc98emr9621641eec.36.1797267781309;
        Mon, 14 Dec 2026 09:03:01 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm29795295eec.26.2026.12.14.09.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:00 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Deepak Gupta <debug@rivosinc.com>,
	Zong Li <zong.li@sifive.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] selftests/riscv: shadow stack must not leak on a failed clone3
Date: Mon, 14 Dec 2026 14:02:50 -0300
Message-ID: <20261214170250.341275-3-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170250.341275-1-ivanrwcm25@gmail.com>
References: <20261214170250.341275-1-ivanrwcm25@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same clone3 bad-pidfd check as the arm64 GCS selftest.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
---
Changes in v4:
- Resend with the riscv fix. No code change from v3.

v3: https://lore.kernel.org/linux-riscv/20261028154315.1272705-5-ivanrwcm25@gmail.com/

 tools/testing/selftests/riscv/cfi/Makefile    |   5 +-
 .../selftests/riscv/cfi/shstk-clone-pidfd.c   | 173 ++++++++++++++++++
 2 files changed, 177 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/riscv/cfi/shstk-clone-pidfd.c

diff --git a/tools/testing/selftests/riscv/cfi/Makefile b/tools/testing/selftests/riscv/cfi/Makefile
index 418b4b5325a5..dbecb1fd3b82 100644
--- a/tools/testing/selftests/riscv/cfi/Makefile
+++ b/tools/testing/selftests/riscv/cfi/Makefile
@@ -13,10 +13,13 @@ endif
 
 
 ifeq ($(shell $(CC) $(CFLAGS) -nostdlib -xc /dev/null -o /dev/null > /dev/null 2>&1; echo $$?),0)
-TEST_GEN_PROGS := cfitests
+TEST_GEN_PROGS := cfitests shstk-clone-pidfd
 
 $(OUTPUT)/cfitests: cfitests.c shadowstack.c
 	$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $^
+
+$(OUTPUT)/shstk-clone-pidfd: shstk-clone-pidfd.c
+	$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $^
 else
 
 $(shell echo "Toolchain doesn't support CFI, skipping CFI kselftest." >&2)
diff --git a/tools/testing/selftests/riscv/cfi/shstk-clone-pidfd.c b/tools/testing/selftests/riscv/cfi/shstk-clone-pidfd.c
new file mode 100644
index 000000000000..1f16d9c513e6
--- /dev/null
+++ b/tools/testing/selftests/riscv/cfi/shstk-clone-pidfd.c
@@ -0,0 +1,173 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * clone3(CLONE_VM|CLONE_PIDFD) with an unwritable pidfd pointer must
+ * not leak a shadow-stack VMA. copy_thread() maps one, then put_user()
+ * fails and copy_process() calls exit_thread(). Without HAVE_EXIT_THREAD
+ * that free is a no-op and the VMA stays in the parent's mm.
+ *
+ * After enabling the shadow stack, do not return from main(): libc
+ * frames above that point have no shadow-stack entries.
+ */
+#define _GNU_SOURCE
+
+#include <errno.h>
+#include <linux/prctl.h>
+#include <linux/sched.h>
+#include <sched.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "../../kselftest.h"
+#include "cfi_rv_test.h"
+
+#ifndef __NR_clone3
+#define __NR_clone3 435
+#endif
+
+#ifndef PR_GET_SHADOW_STACK_STATUS
+#define PR_GET_SHADOW_STACK_STATUS	74
+#endif
+#ifndef PR_SET_SHADOW_STACK_STATUS
+#define PR_SET_SHADOW_STACK_STATUS	75
+#endif
+#ifndef PR_SHADOW_STACK_ENABLE
+#define PR_SHADOW_STACK_ENABLE		(1UL << 0)
+#endif
+
+#define NCLONE			16
+#define STACK_SIZE		(64 * 1024)
+
+static int count_ss_vmas(void)
+{
+	FILE *f;
+	char line[256];
+	int vmas = 0;
+
+	f = fopen("/proc/self/smaps", "r");
+	if (!f)
+		ksft_exit_fail_msg("fopen /proc/self/smaps: %s\n",
+				   strerror(errno));
+
+	while (fgets(line, sizeof(line), f)) {
+		if (!strncmp(line, "VmFlags:", 8) && strstr(line, " ss"))
+			vmas++;
+	}
+	fclose(f);
+	return vmas;
+}
+
+/*
+ * Raw ecall: the child resumes on an empty shadow stack, so a libc
+ * return after clone3 would fault.
+ */
+static long clone_pidfd(void *stack, size_t stack_size, int *pidfd_ptr)
+{
+	struct clone_args args = {
+		.flags = CLONE_VM | CLONE_PIDFD,
+		.pidfd = (uint64_t)(uintptr_t)pidfd_ptr,
+		.exit_signal = SIGCHLD,
+		.stack = (uint64_t)(uintptr_t)stack,
+		.stack_size = stack_size,
+	};
+	register long num __asm__("a7") = __NR_clone3;
+	register long ret __asm__("a0") = (long)&args;
+	register long sz __asm__("a1") = sizeof(args);
+	int st;
+
+	asm volatile("ecall"
+		     : "+r"(ret)
+		     : "r"(num), "r"(sz)
+		     : "memory", "cc");
+	if (ret == 0) {
+		register long n __asm__("a7") = __NR_exit;
+		register long e __asm__("a0") = 0;
+
+		asm volatile("ecall" : : "r"(n), "r"(e) : "memory");
+		__builtin_unreachable();
+	}
+	if (ret < 0)
+		return ret;
+	if (waitpid((pid_t)ret, &st, 0) < 0)
+		return -errno;
+	if (!WIFEXITED(st) || WEXITSTATUS(st) != 0)
+		return 1;
+	return 0;
+}
+
+int main(void)
+{
+	void *stack;
+	void *bad_pidfd;
+	unsigned long ss_mode = 0;
+	long rc;
+	int pidfd = -1;
+	int vmas0, vmas1;
+	int i, n_efault = 0;
+
+	ksft_print_header();
+
+	stack = mmap(NULL, STACK_SIZE, PROT_READ | PROT_WRITE,
+		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_STACK, -1, 0);
+	if (stack == MAP_FAILED)
+		ksft_exit_fail_msg("mmap stack: %s\n", strerror(errno));
+
+	bad_pidfd = mmap(NULL, 4096, PROT_NONE,
+			 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (bad_pidfd == MAP_FAILED)
+		ksft_exit_fail_msg("mmap pidfd page: %s\n", strerror(errno));
+
+	rc = my_syscall5(__NR_prctl, PR_GET_SHADOW_STACK_STATUS, &ss_mode,
+			 0, 0, 0);
+	if (rc == -ENOSYS || rc == -EINVAL || rc == -EOPNOTSUPP)
+		ksft_exit_skip("shadow stack not available: %ld\n", rc);
+	if (rc)
+		ksft_exit_fail_msg("PR_GET_SHADOW_STACK_STATUS: %ld\n", rc);
+
+	if (!(ss_mode & PR_SHADOW_STACK_ENABLE)) {
+		rc = my_syscall5(__NR_prctl, PR_SET_SHADOW_STACK_STATUS,
+				 PR_SHADOW_STACK_ENABLE, 0, 0, 0);
+		if (rc == -EOPNOTSUPP || rc == -EINVAL || rc == -EBUSY)
+			ksft_exit_skip("cannot enable shadow stack: %ld\n",
+				       rc);
+		if (rc)
+			ksft_exit_fail_msg("PR_SET_SHADOW_STACK_STATUS: %ld\n",
+					   rc);
+	}
+
+	rc = clone_pidfd(stack, STACK_SIZE, &pidfd);
+	if (rc == -ENOSYS || rc == -EINVAL || rc == -EPERM)
+		ksft_exit_skip("clone3 valid pidfd unavailable: %s\n",
+			       strerror(-rc));
+
+	ksft_set_plan(3);
+
+	ksft_test_result(rc == 0 && pidfd >= 0,
+			 "clone3 valid pidfd (rc=%ld pidfd=%d)\n",
+			 rc, pidfd);
+	if (pidfd >= 0)
+		close(pidfd);
+
+	vmas0 = count_ss_vmas();
+
+	for (i = 0; i < NCLONE; i++) {
+		rc = clone_pidfd(stack, STACK_SIZE, bad_pidfd);
+		if (rc == -EFAULT)
+			n_efault++;
+	}
+	ksft_test_result(n_efault == NCLONE,
+			 "clone3 bad pidfd returns -EFAULT x%d\n", NCLONE);
+
+	vmas1 = count_ss_vmas();
+	ksft_test_result(vmas1 == vmas0,
+			 "no shadow-stack VMA leak (%d -> %d)\n",
+			 vmas0, vmas1);
+
+	ksft_finished();
+}
-- 
2.43.0

