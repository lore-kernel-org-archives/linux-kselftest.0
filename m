Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798677355;
	b=nPX8rBnHtoJ0H3JkeXnpvV5VP8lzsCvyK6jU8aaldUzgdePQIxBhwGpOpnKJxZmJl9W3
	 G3LSZbmb5E1mPY98YMNoGV1cYwyAjkkWxgFvNzbZvpghfcnqJgB/udDXmdnUpe421ewFH
	 /FfYTWdJ36r4bOthmB2rSGMCCdzC7ABdYDFkok2H3LsvrBu3jM7H3bbRrl75Cc3zN6znb
	 PsbALrTb8pxN7BbSaGtv05z0bLeGTPoTDVwIrgMidUMJQa7i2SZf+k9VOfPWS9tgTqXEQ
	 bRHBlBizwFamfBfqob4u5VNK94nxG8GGBCl8A6tpIn+oF+f1EqpdBR6Mz4vGvbu//dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677355;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qNFkNLIHZvWnaDvUqactMhji4hNAXvXUWmAx4SVAqe0=;
	b=Pjon1LwYSjOxLkyH1dS4iXdymCpeknBv5KY4xKrSICPSJiw9w0YnnUtPHXPqCWpileNR
	 HcIaZMl/T2wQ+rSRb1Tq19jRbO4eJ2+IPhOwZzB7VVMdfn+QS+nHPqoFH19d5ur1vcSqw
	 5UMMN/068ZWg2zHz45TII6lgO0KT/aIJCEYlhNk/ESdsIRvX7/xULRuS+kG29m2dM7iLp
	 aSGz96cByWkvzikPWNOcrFE7azHwj6e3Icf4gn8CqVfx0X7g4quab4+jm2WhSFt6cIEoM
	 ccgMxHl5i1fnZqhb3slENZA9xbMJNHrSmxqmEeHvTKmf6/GLVLiyNvyfTHaxPDGibWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBNdJNFs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3745E606A683;
	Thu, 31 Dec 2026 00:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBNdJNFs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798677355;
	b=3BA49b+O2+IDVxsXsmvKJLlb2QJrQH8B1pg0oKQBL76DqtqgLuCPLAQTnnYA3qqmT6gP
	 e4ofapBiL/2rupssVY7Llp/Le4hpskuDfe87JfMcZ8pB3YxvqOni/PG00xfbCLYmKWkoS
	 2+o1/DA2sX7mF7T+aD9/w3nmCIqVYL2x42w1FDHmeTdkgYzXEvMmRJtBUaxQXY8YUrrnF
	 wYE5Rirhip7s3nCRLm51e2qBH1Lz17EzmP6sdsItR3qBQWqCqh5b2uq89IxahCGDt8Fu+
	 8/7zR6JeDiLe2JTaUvislxBhi33twuiQMqepdWxbZafbtgjtXe6zRP4w+/7Cw6osf0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798677355;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qNFkNLIHZvWnaDvUqactMhji4hNAXvXUWmAx4SVAqe0=;
	b=q/T+FBzcHXvR8WTSggfGTcok+5EGpm9gty026GhEnJO0bbB4cze5X4+2xMKi8HmDKN0q
	 xi7zzn3mEV6HrO47ddGl/ssDK3dtrZo3UUx8lqyKGvfFOZHWIs/KefDQBHJE1rKkM3KLa
	 thjw1miixMVxfimh/oPu+SUfNEqBXNeeTogbDrP1nZOGtNpQcQuJxsNOINf8HnVmvX3gH
	 /6lrIeffiLIivmriu9QAErJghbeTdI8tiPYXMTtEnc8rM/qNZGeDFhhF8DoffoLfl2vZ2
	 /KQSj4820cdgDAIVTRfrwwL+2DNM8cxv/VlY9y/9H1V11Plp4usxZo8QC8+EpdHhrmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C2C81F000DD;
	Thu, 31 Dec 2026 00:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798677355;
	bh=qNFkNLIHZvWnaDvUqactMhji4hNAXvXUWmAx4SVAqe0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mBNdJNFsSxzO8DSaWqVmxRDeNq6ITjM/GEuJlD2EnTis1Sh0VNE2ByZWl/RWxBjUO
	 CCwDDljyWl4uCo0SVbWPX+cull4lEjuD9Ub2JkamugTFGwEYYjtpDrx6rykI5BV0M0
	 xbwaQxsTUOFBJHodi642MBoY4xZJd0HRH+/A3Xl5OMIfMNpWGTCFB2r9eBYRZCsNeq
	 j2fhyDsuzBPEx29r2Sb+XNbxZfyBtd0NuGl/O3cnq7WT0DpN1peK3HSq+G/38Qf5/o
	 QBRsGzAviwsNJDhsIDM02KjKymkwm01Z6jqSh5WdI5yCpMpN/F8DT6UPOp8QaG91Oo
	 VABQo+rq7+/TQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FC4D58CE7;
	Thu, 31 Dec 2026 00:35:53 +0000 (UTC)
From: Alexander Arnold via B4 Relay <devnull+alexanderjarnold.icloud.com@kernel.org>
Date: Thu, 31 Dec 2026 00:35:54 +0000
Subject: [PATCH RFC 2/3] x86/entry: implement SUD SYSRETQ trampoline
 dispatch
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
Message-Id: <20261231-sud-trampoline-v1-2-450f07bf57c2@icloud.com>
References: <20261231-sud-trampoline-v1-0-450f07bf57c2@icloud.com>
In-Reply-To: <20261231-sud-trampoline-v1-0-450f07bf57c2@icloud.com>
To: Gabriel Krisman Bertazi <krisman@suse.de>, 
 Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Borislav Petkov <bp@alien8.de>, Peter Zijlstra <peterz@infradead.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Kees Cook <kees@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Elizabeth Figura <zfigura@codeweavers.com>, 
 Paul Gofman <pgofman@codeweavers.com>, x86@kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-doc@vger.kernel.org, Alexander Arnold <alexanderjarnold@icloud.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798677352; l=7108;
 i=alexanderjarnold@icloud.com; h=from:subject:message-id;
 bh=4qcetVIItaK/JnrcxqwCJf3yGZLHXYZSvUY5pGX3NKw=;
 b=W+ESUEW5/TXEGw/PnPMVMzUwxBohFTzONHTwfHVD7CKuE1cLytd0l6WrLNRrLS7xAt59vCJyb
 96APgZstrPpDUMqoZRsaCzlpL2aHpt8toT1Y3z4xjkkMUuxAmzrng38
X-Developer-Key: i=alexanderjarnold@icloud.com; a=ed25519;
 pk=tzFBo81ORhridbhPGaRQw86eHYpxfRuXgYGoQB1JCKQ=
X-Endpoint-Received: by B4 Relay for alexanderjarnold@icloud.com/default
 with auth_id=2056
X-Original-From: Alexander Arnold <alexanderjarnold@icloud.com>
Reply-To: alexanderjarnold@icloud.com
Content-Transfer-Encoding: 7bit

From: Alexander Arnold <alexanderjarnold@icloud.com>

Implement arch_validate_sud_trampoline() and
arch_syscall_user_dispatch_trampoline() out-of-line in
arch/x86/entry/sud.c for x86-64 builds with
CONFIG_SYSCALL_USER_DISPATCH enabled.

When a blocked 64-bit native syscall traps under
PR_SYS_DISPATCH_TRAMPOLINE_ON:
1. Validate hardware SYSRETQ preconditions (regs->cs == __USER_CS,
   regs->ss == __USER_DS, !in_ia32_syscall(), !shstk_is_enabled(),
   !TIF_SINGLESTEP, !TIF_BLOCKSTEP, and TF/RF clear); otherwise fall
   back to standard SIGSYS delivery.  (Do not check in_x32_syscall(),
   which inspects orig_ax bit 30 and would falsely reject foreign
   syscall numbers with bit 30 set.)
2. Write the exact return RIP (syscall + 2) and RFLAGS into the
   per-thread struct syscall_user_dispatch_trampoline control block and
   clear *selector = SYSCALL_DISPATCH_FILTER_ALLOW (using untagged_addr()
   for Intel LAM compatibility), terminating with SIGSEGV on fault.
3. Clear regs->orig_ax via syscall_set_nr(current, regs, -1) after
   syscall_rollback() so a pending asynchronous signal delivered in
   syscall_exit_to_user_mode() cannot misinterpret the foreign syscall
   number in regs->ax as -ERESTARTSYS and rewind trampoline_rip by 2.
4. Set regs->ip = regs->cx = trampoline_rip and regs->r11 = saved_rflags
   so do_syscall_64() exits directly via hardware SYSRETQ with zero
   SIGSYS frame setup and zero FPU/AVX/AVX-512 state clearing. Leave
   sd->on_dispatch set so syscall_exit_work() consumes and clears it via
   syscall_user_dispatch_clear_on_dispatch(), suppressing spurious
   unpaired PTRACE_SYSCALL, audit, and tracepoint exit events.

arch_validate_sud_trampoline() inspects the target task's CET User
Shadow Stack feature bit (ARCH_SHSTK_SHSTK) and enforces strict non-NULL,
non-wrapping < TASK_SIZE_MAX bounds on rip, the 48-byte trampoline
control block, and the selector byte so neither prctl() nor cross-task
CRIU ptrace restore can accept LAM tag-only NULLs, guard-page straddling,
or non-canonical addresses.

Signed-off-by: Alexander Arnold <alexanderjarnold@icloud.com>
---
 arch/x86/entry/Makefile |   4 ++
 arch/x86/entry/sud.c    | 122 ++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 126 insertions(+)

diff --git a/arch/x86/entry/Makefile b/arch/x86/entry/Makefile
index 83b4762d6..239f55132 100644
--- a/arch/x86/entry/Makefile
+++ b/arch/x86/entry/Makefile
@@ -24,3 +24,7 @@ CFLAGS_REMOVE_entry_fred.o	+= -pg $(CC_FLAGS_FTRACE)
 obj-$(CONFIG_X86_FRED)		+= entry_64_fred.o entry_fred.o
 
 obj-$(CONFIG_IA32_EMULATION)	+= entry_64_compat.o syscall_32.o
+
+ifdef CONFIG_X86_64
+obj-$(CONFIG_SYSCALL_USER_DISPATCH)	+= sud.o
+endif
diff --git a/arch/x86/entry/sud.c b/arch/x86/entry/sud.c
new file mode 100644
index 000000000..0561d3ecb
--- /dev/null
+++ b/arch/x86/entry/sud.c
@@ -0,0 +1,122 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * x86-64 Syscall User Dispatch (SUD) zero-SIGSYS SYSRETQ trampoline support.
+ */
+#include <linux/compat.h>
+#include <linux/errno.h>
+#include <linux/prctl.h>
+#include <linux/ptrace.h>
+#include <linux/sched.h>
+#include <linux/sched/signal.h>
+#include <linux/syscall_user_dispatch.h>
+#include <linux/uaccess.h>
+
+#include <asm/page_types.h>
+#include <asm/prctl.h>
+#include <asm/processor-flags.h>
+#include <asm/ptrace.h>
+#include <asm/segment.h>
+#include <asm/shstk.h>
+#include <asm/syscall.h>
+#include <asm/thread_info.h>
+
+int arch_validate_sud_trampoline(struct task_struct *task,
+				 unsigned long rip,
+				 unsigned long untagged_tls,
+				 unsigned long untagged_sel)
+{
+	const unsigned long tls_len =
+		sizeof(struct syscall_user_dispatch_trampoline);
+
+	/*
+	 * CET User Shadow Stack requires kernel-maintained shadow stack
+	 * frames across asynchronous control-flow redirection; reject
+	 * trampoline registration when SHSTK is active so userspace stays
+	 * on standard SIGSYS delivery.
+	 */
+#ifdef CONFIG_X86_USER_SHADOW_STACK
+	if (task->thread.features & ARCH_SHSTK_SHSTK)
+		return -EOPNOTSUPP;
+#endif
+
+	/*
+	 * Enforce runtime canonical user bounds (4-level or LA57) and
+	 * exclude the NULL page and top guard page so hardware SYSRETQ
+	 * can never #GP in Ring 0.
+	 */
+	if (rip < PAGE_SIZE || rip >= TASK_SIZE_MAX || rip > __VIRTUAL_MASK)
+		return -EFAULT;
+	if (!access_ok((void __user *)rip, 1))
+		return -EFAULT;
+
+	/*
+	 * x86-64 __access_ok() optimizes size <= PAGE_SIZE to
+	 * (ptr <= USER_PTR_MAX) without checking (ptr + size).  Enforce
+	 * strict non-wrapping bounds below TASK_SIZE_MAX for both the
+	 * control block and selector byte so neither can land on or
+	 * straddle the top guard page (or non-canonical space under LAM).
+	 */
+	if (!untagged_tls || !untagged_sel ||
+	    untagged_tls + tls_len < untagged_tls ||
+	    untagged_tls + tls_len > TASK_SIZE_MAX ||
+	    untagged_sel >= TASK_SIZE_MAX)
+		return -EFAULT;
+
+	return 0;
+}
+
+bool arch_syscall_user_dispatch_trampoline(struct syscall_user_dispatch *sd,
+					   struct pt_regs *regs)
+{
+	struct syscall_user_dispatch_trampoline __user *tls =
+		untagged_addr(sd->trampoline_tls);
+	unsigned long saved_rip = instruction_pointer(regs);
+	unsigned long saved_rflags = regs->flags;
+
+	/*
+	 * Fall back to standard SIGSYS delivery for 32-bit/compat CS/SS,
+	 * CET User Shadow Stack enabled after registration, debugger
+	 * single/block-stepping, or when TF/RF flags require a real trap
+	 * and cannot exit via hardware SYSRETQ.
+	 */
+	if (unlikely(regs->cs != __USER_CS ||
+		     regs->ss != __USER_DS ||
+		     in_ia32_syscall() ||
+		     shstk_is_enabled() ||
+		     test_thread_flag(TIF_SINGLESTEP) ||
+		     test_thread_flag(TIF_BLOCKSTEP) ||
+		     (saved_rflags & (X86_EFLAGS_TF | X86_EFLAGS_RF))))
+		return false;
+
+	if (unlikely(put_user(saved_rip, &tls->saved_rip) ||
+		     put_user(saved_rflags, &tls->saved_rflags) ||
+		     put_user((char)SYSCALL_DISPATCH_FILTER_ALLOW,
+			      untagged_addr(sd->selector)))) {
+		force_exit_sig(SIGSEGV);
+		return true;
+	}
+
+	/*
+	 * Clear orig_ax after syscall_rollback() so a pending asynchronous
+	 * signal delivered during syscall_exit_to_user_mode() cannot treat
+	 * the rolled-back foreign syscall number in regs->ax as a
+	 * restartable Linux errno (-ERESTARTSYS) and rewind trampoline_rip
+	 * by 2 bytes.
+	 */
+	syscall_set_nr(current, regs, -1);
+
+	/*
+	 * Match regs->cx == regs->ip and regs->r11 == regs->flags so
+	 * do_syscall_64() exits directly to sd->trampoline_rip via hardware
+	 * SYSRETQ without signal frame construction or FPU/AVX clearing.
+	 *
+	 * Leave sd->on_dispatch set so syscall_exit_work() consumes and
+	 * clears it via syscall_user_dispatch_clear_on_dispatch(),
+	 * preventing unpaired PTRACE_SYSCALL, audit, or tracepoint exit
+	 * events for a syscall that skipped syscall_trace_enter().
+	 */
+	instruction_pointer_set(regs, sd->trampoline_rip);
+	regs->cx = sd->trampoline_rip;
+	regs->r11 = saved_rflags;
+	return true;
+}

-- 
2.56.1


