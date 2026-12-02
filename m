Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194972;
	b=eCodmzl1s4+QriaCI9IQZPg4SDBCQcI0Jr/CBQC5tNkr9gE984KRmQ/IEMBYxWkD+LQh
	 pdaSAO3kywg53ITlNnJfKj72SXYey6O2VK5dZNhsb4iNPlCOIH1go7ezGRzg08byx6u16
	 sueyDiS0zPwwZL3NM4DGs3nhGdllXUkCKE88j1VLlr9Y4QdY6G9aM0lqOqk4tw+CtvFg0
	 GDvmrjOWspmIieTt3QHgNfcBVIw1bfbFq4/cHG9JvzXSYN0ZmFg4+3VE7/LS/ZvgE38Rr
	 FggmvOcNMOZB77nR0nnAGYiIT29JWZGTwwkuY4SK6//dLllrXwVMK91jmqqL2sdPGFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6Kg0sScZWdTSrajvaOaMgiiOjNAen5aMe8kPkmTe5SU=;
	b=lCZuDYp9sGURyYXQU5SpBLiDFk0JTXvwXeSehfQiPd998fsP625YSyNTxKjBqbxg7P57
	 Q2vaj1TbLWOr1bzFh2gwMKzDl9C8I8cbqer3K7LQ0to/UIh5uvVit3mowp7Br2ADtWzFC
	 8jCyxWXiM2m2eB1ddW1qri1fxDtaLP1LRQhDdFNivJoY6MrLlfki+Ptr35hYR4RQxrfmW
	 JiNBk0IYW/LA/FdL5jXQPOotZQEXSksC8+h8F/UVd0j//WJDs4N+jsdqXeciBloqVLaPb
	 rL0J5T8AOd2MViFfFVeM50mbPShVnZKIp0dMp1zw+b4EQwXxl6N8VQODGVBHRFPpfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NVr1zxQx;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0BB606A32A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0BB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NVr1zxQx
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386d1859e1cso6540903eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194971; x=1796799771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Kg0sScZWdTSrajvaOaMgiiOjNAen5aMe8kPkmTe5SU=;
        b=NVr1zxQxSCbKDZShBdAB9McsEgKBFY7ptNAlMRjuJAdrqgaJWuc7lRy4ANH/4yIx8n
         RnbvG567sxm6w0JtMykh+Fkz9Q9bw123lc4ENI6Thiv2RJYrK32yNae8AAPaYSIydDVk
         stfzH+rBbr4wUWY0dPSpfOR126tnvncPSJ+NBzLqkACelbw5I4przQaLCrcsGuGsN/mq
         j6SffKN+yqPMxsudLjR3uSzrEczSaGokXtjpsueRGTn4I/uklzCm1Pv2uFaFEKHsbHqv
         eN+PPqdM7IyHyrwd3hW71B5PtHx/g4q8vJyJmWZUiIDHZspvo6fmmGQAFTbZJmniYThB
         oaWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194971; x=1796799771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Kg0sScZWdTSrajvaOaMgiiOjNAen5aMe8kPkmTe5SU=;
        b=1LVnXgziMdUwH6UMQTeq2VQ4cB3/uCZtRT0CaVguJnWgZutYpvK0zaNeS+sQI/d8Ej
         R/r+Xsf0hpjCIZn2G9tcnqb7QUWdMrf4QUtCsZmOxz6zw4lm2QsS1RcMSL8P/Q4tWC/F
         n3OaMxtHI6MuEj3r3HrETp1Lj7+fi3l6fkuW+rUCDv0QfM5cHiG2+sYHNDtMXrNABeQs
         cR86GFQzHQs3ofnG1h12cXEeR+MFjBLpyukYRvsDtlP8OBZ4XO74uj5RZldeif7u2mze
         Lx/Ngzm+S9fwk+Wo00255ltEGVtStkRV24xIrkfET02dx1zH4M/EHXWda6Qk+0GGb6cG
         4QXA==
X-Forwarded-Encrypted: i=1; AL+hErFSqA8+uFQ/bvJ0YrNuebI5f3N0X1vr9qWRyKBGx03Qrt0TWb0yvoqzacb+YsqOZWoVikVGnQ8+w/+7I7AJoWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p0/dGq97UE4gX1EYB7KAR1hF2OmmYqZ+gsgdeN+SgrbrQ/DEV
	wSo9jD1r8Q6TJ7ykmjd8PNimGXT/vdWJTCEn7vgtJAWElKZstRfBYsOP/VSYW7jvREI=
X-Gm-Gg: AZFdTZf5DQwYviad2PFtQFVs+xetkQcXBv3a7ZPNS6fMGoc8j7coulC9DeF2bTVwkHM
	tUNBLbTUe4o4tDmrXbv8pRqyPJfJyOnj0Xgma5b2C8NcQ6ESDb41YvySjjt5agdcLx6/e4zSplR
	imfKH4xkWXw+I4tHxcO5d1aJyYVbg/3geVGKYWb78kZAK4BsJT3O1HjgIvyVxOETca2EVo/aTlf
	dMKdvjBBs1F8JVaquHVio5kMAasVR8qGFHv4L67/E7ZkDvxPz5YD6JJfb+aeMcRnCssPbYeX52O
	BJ3Jcm24lnXqbuZawynz4TFWFuuXYilJwq4x+Ec6TQK5y91lrpyVIz+ntINsUMJVQUmyX8Xw4LM
	LcF1hBU07maOJsm6TeJ/9ujnR/+IUEJSPgqRLeou/Wr/eMWJRhiGNIZvXuCz2mVNu75wW4dBOym
	Y9zrk4th4oNOpBPLvYQuFh43MxWIRGD1r5gSX+Ji05bfhYC4QSESmjwdwHpO1+3sUtXDOiTbrZB
	F0x2AHqdoLj8UjPDyr5A81E+/X+UDlwJcwnmjBbjpwOQSvOzXT5eLtcybMFzcAerQU2AHdzYgiS
	OgLIH4zchx7XC2qFhhLHKjiQbuf2ex89FAyLgUgxfX2mCDeU+4RpEs8volEdoZxXy+oHjTHfXjp
	j1ApTNYdRUQ9yt0CCfoTuzwkIYPs=
X-Received: by 2002:a05:7300:e908:b0:386:f332:951a with SMTP id 5a478bee46e88-386f33296e3mr15469239eec.13.1796194970663;
        Tue, 01 Dec 2026 23:02:50 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.02.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:02:50 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 06/10] perf: RISC-V: support callchains with SSE delivery
Date: Wed,  2 Dec 2026 15:00:10 +0800
Message-ID: <20261202070003.42491-18-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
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

PMU overflow delivery through SSE enters Linux with a synthetic supervisor
context on a dedicated event stack. The perf unwinder must use the context
interrupted by the overflow rather than treating the SSE handler frame as
the sampled frame.

Use the interrupted pt_regs published by the RISC-V SSE entry path.
Walk a kernel callchain only when the interrupted PC, SP and frame
pointer describe a frame on the current task stack below the saved
user registers. In exception entry or return code the frame pointer
can be transiently invalid, even if it lies on the task stack. Keep
only the interrupted PC in these windows and on unverified IRQ stacks.
Pass current to the walker for function graph return-address recovery.

DWARF callchains additionally copy a raw user stack. Provide an
SSE-aware riscv_perf_out_copy_user() following x86's copy_from_user_nmi().
Disable page faults so an unmapped source is handled by the exception
table instead of the normal fault handler, and return the uncopied
length so perf truncates the stack dump. The SSE entry saves and
restores the interrupted task's stack metadata across that nested trap.

Require a user mm before either form of user stack access: on systems
with pointer masking, untagging a user address already needs that mm.
For both frame-pointer unwinding and DWARF copying in SSE context,
reject an interrupted guest and require the active page-table root
to match current->mm. A matching root does not exclude stale TLB
translations during switch_mm(). Also check access_ok() before an SSE
raw stack copy.

Susheng Yang reported this failure with perf callchain workloads.

Link: https://lore.kernel.org/r/as79MHtNYd-VbUug@hu-himchau-blr.qualcomm.com/
Link: https://sashiko.dev/#/patchset/20261119120824.13969-13-zhangzhanpeng.jasper%40bytedance.com?part=7
Reported-by: Susheng Yang <yang.susheng@zte.com.cn>
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/include/asm/perf_event.h |  10 ++
 arch/riscv/include/asm/stacktrace.h |   9 ++
 arch/riscv/kernel/perf_callchain.c  | 142 +++++++++++++++++++++++++++-
 arch/riscv/kernel/stacktrace.c      |   6 +-
 4 files changed, 161 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/include/asm/perf_event.h b/arch/riscv/include/asm/perf_event.h
index bcc928fd3785..ddc404794751 100644
--- a/arch/riscv/include/asm/perf_event.h
+++ b/arch/riscv/include/asm/perf_event.h
@@ -18,6 +18,16 @@
 	(regs)->sp = current_stack_pointer; \
 	(regs)->status = SR_PP; \
 }
+
+#ifdef CONFIG_RISCV_SBI_SSE
+/*
+ * Raw user-stack sampling can run in the NMI-like SSE context. Route it
+ * through an implementation that does not fault on a non-resident page.
+ */
+unsigned long riscv_perf_out_copy_user(void *dst, const void *src,
+				       unsigned long n);
+#define arch_perf_out_copy_user riscv_perf_out_copy_user
+#endif
 #endif
 
 #endif /* _ASM_RISCV_PERF_EVENT_H */
diff --git a/arch/riscv/include/asm/stacktrace.h b/arch/riscv/include/asm/stacktrace.h
index b1495a7e06ce..ceb506f97b42 100644
--- a/arch/riscv/include/asm/stacktrace.h
+++ b/arch/riscv/include/asm/stacktrace.h
@@ -11,6 +11,15 @@ struct stackframe {
 	unsigned long ra;
 };
 
+extern asmlinkage void handle_exception(void);
+extern unsigned long ret_from_exception_end;
+
+static inline bool riscv_pc_in_exception_entry(unsigned long pc)
+{
+	return pc >= (unsigned long)handle_exception &&
+	       pc < (unsigned long)&ret_from_exception_end;
+}
+
 extern void notrace walk_stackframe(struct task_struct *task, struct pt_regs *regs,
 				    bool (*fn)(void *, unsigned long), void *arg);
 extern void dump_backtrace(struct pt_regs *regs, struct task_struct *task,
diff --git a/arch/riscv/kernel/perf_callchain.c b/arch/riscv/kernel/perf_callchain.c
index b465bc9eb870..30ec3a15e009 100644
--- a/arch/riscv/kernel/perf_callchain.c
+++ b/arch/riscv/kernel/perf_callchain.c
@@ -1,9 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright (C) 2019 Hangzhou C-SKY Microsystems co.,ltd. */
 
+#include <linux/kallsyms.h>
+#include <linux/mm.h>
 #include <linux/perf_event.h>
+#include <linux/sched/task_stack.h>
+#include <linux/thread_info.h>
 #include <linux/uaccess.h>
 
+#include <asm/csr.h>
+#include <asm/sse.h>
 #include <asm/stacktrace.h>
 
 static bool fill_callchain(void *entry, unsigned long pc)
@@ -11,6 +17,126 @@ static bool fill_callchain(void *entry, unsigned long pc)
 	return perf_callchain_store(entry, pc) == 0;
 }
 
+#ifdef CONFIG_RISCV_SBI_SSE
+static bool sse_addr_on_task_stack(unsigned long addr, unsigned long size)
+{
+	unsigned long end = addr + size;
+	unsigned long stack;
+
+	if (end < addr)
+		return false;
+
+	stack = (unsigned long)task_stack_page(current);
+	if (addr >= stack && end <= stack + THREAD_SIZE)
+		return true;
+
+	return false;
+}
+
+static bool sse_kernel_regs_safe(struct pt_regs *regs)
+{
+	unsigned long fp = frame_pointer(regs);
+	unsigned long pc = instruction_pointer(regs);
+	unsigned long sp = user_stack_pointer(regs);
+
+	if (!__kernel_text_address(pc) || riscv_pc_in_exception_entry(pc))
+		return false;
+	if (!sse_addr_on_task_stack(sp, sizeof(unsigned long)))
+		return false;
+	/* The saved user registers at the top of the stack are not frames. */
+	if (fp < sizeof(struct stackframe) || fp > (unsigned long)task_pt_regs(current))
+		return false;
+
+	return sse_addr_on_task_stack(fp - sizeof(struct stackframe),
+				      sizeof(struct stackframe));
+}
+
+static bool sse_callchain_is_guest(const struct riscv_sse_interrupted_context *context)
+{
+	return context && (context->hstatus & HSTATUS_SPV);
+}
+
+static bool sse_can_access_user_stack(const struct riscv_sse_interrupted_context *context,
+				      const struct mm_struct *mm)
+{
+	if (!context)
+		return true;
+	if (sse_callchain_is_guest(context))
+		return false;
+
+	/* The page-table root cannot detect stale TLB entries in switch_mm(). */
+	return (csr_read(CSR_SATP) & SATP_PPN) == virt_to_pfn(mm->pgd);
+}
+
+static bool sse_callchain_kernel(struct perf_callchain_entry_ctx *entry,
+				 struct pt_regs *regs)
+{
+	const struct riscv_sse_interrupted_context *context;
+	unsigned long pc;
+
+	context = riscv_sse_get_interrupted_context();
+	if (!context || context->regs != regs)
+		return false;
+
+	/* A guest stack cannot be walked using the host kernel address space. */
+	if (sse_callchain_is_guest(context))
+		return true;
+
+	if (user_mode(regs))
+		return true;
+
+	if (sse_kernel_regs_safe(regs)) {
+		walk_stackframe(current, regs, fill_callchain, entry);
+		return true;
+	}
+
+	/*
+	 * Keep the sample useful for sensitive entry paths and IRQ stacks. The
+	 * generic walker does not take explicit IRQ stack bounds, and its
+	 * THREAD_SIZE alignment assumption fails for non-vmapped IRQ stacks.
+	 * Conservatively avoid walking IRQ stacks in every configuration.
+	 */
+	pc = instruction_pointer(regs);
+	if (__kernel_text_address(pc))
+		perf_callchain_store(entry, pc);
+
+	return true;
+}
+
+unsigned long riscv_perf_out_copy_user(void *dst, const void *src,
+				       unsigned long n)
+{
+	const struct riscv_sse_interrupted_context *context;
+	struct mm_struct *mm = current->mm;
+	unsigned long ret;
+
+	/* With SUPM, untagging even an empty access can dereference current->mm. */
+	if (!n || !mm)
+		return n;
+
+	context = riscv_sse_get_interrupted_context();
+	if (!sse_can_access_user_stack(context, mm) ||
+	    (context && !access_ok(src, n)))
+		return n;
+
+	/*
+	 * Raw user-stack sampling can run in the NMI-like SSE context. Mirror
+	 * x86's copy_from_user_nmi(): the copy may take a page fault, but it
+	 * must not fault a non-resident page in. pagefault_disable() keeps the
+	 * RISC-V fault handler on the nofault exception-table fixup (no
+	 * handle_mm_fault(), no interrupt window), and the SSE entry saves and
+	 * restores the interrupted task's stack metadata across that nested
+	 * trap. A fault therefore returns the number of bytes not copied, and
+	 * perf truncates the user-stack dump accordingly.
+	 */
+	pagefault_disable();
+	ret = __copy_from_user_inatomic(dst, src, n);
+	pagefault_enable();
+
+	return ret;
+}
+#endif
+
 /*
  * This will be called when the target is in user mode
  * This function will only be called when we use
@@ -28,6 +154,15 @@ static bool fill_callchain(void *entry, unsigned long pc)
 void perf_callchain_user(struct perf_callchain_entry_ctx *entry,
 			 struct pt_regs *regs)
 {
+	struct mm_struct *mm = current->mm;
+
+	if (!mm)
+		return;
+#ifdef CONFIG_RISCV_SBI_SSE
+	if (!sse_can_access_user_stack(riscv_sse_get_interrupted_context(), mm))
+		return;
+#endif
+
 	if (perf_guest_state()) {
 		/* TODO: We don't support guest os callchain now */
 		return;
@@ -39,10 +174,15 @@ void perf_callchain_user(struct perf_callchain_entry_ctx *entry,
 void perf_callchain_kernel(struct perf_callchain_entry_ctx *entry,
 			   struct pt_regs *regs)
 {
+#ifdef CONFIG_RISCV_SBI_SSE
+	if (sse_callchain_kernel(entry, regs))
+		return;
+#endif
+
 	if (perf_guest_state()) {
 		/* TODO: We don't support guest os callchain now */
 		return;
 	}
 
-	walk_stackframe(NULL, regs, fill_callchain, entry);
+	walk_stackframe(current, regs, fill_callchain, entry);
 }
diff --git a/arch/riscv/kernel/stacktrace.c b/arch/riscv/kernel/stacktrace.c
index c7555447149b..b928d910549a 100644
--- a/arch/riscv/kernel/stacktrace.c
+++ b/arch/riscv/kernel/stacktrace.c
@@ -32,9 +32,6 @@
 	val;						\
 })
 
-extern asmlinkage void handle_exception(void);
-extern unsigned long ret_from_exception_end;
-
 static inline int fp_is_valid(unsigned long fp, unsigned long sp)
 {
 	unsigned long low, high;
@@ -89,8 +86,7 @@ void notrace walk_stackframe(struct task_struct *task, struct pt_regs *regs,
 			pc = READ_ONCE_TASK_STACK(task, frame->ra);
 			pc = ftrace_graph_ret_addr(task, &graph_idx, pc,
 						   &frame->ra);
-			if (pc >= (unsigned long)handle_exception &&
-			    pc < (unsigned long)&ret_from_exception_end) {
+			if (riscv_pc_in_exception_entry(pc)) {
 				if (unlikely(!fn(arg, pc)))
 					break;
 
-- 
2.50.1 (Apple Git-155)

